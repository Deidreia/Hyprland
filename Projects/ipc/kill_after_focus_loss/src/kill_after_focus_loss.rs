use std::env;
use std::io::Error;
use std::io::{BufRead, BufReader};
use std::net::Shutdown;
use std::process;

// My crates
use comms;

// TODO return a result to reduce matching/expect
fn main() {
    println!("Hello World!\n");

    let args: Vec<String> = env::args().collect();
    let kill_item = args[1].clone();

    println!("Item to kill is: {}", kill_item);

    // Listen for one of the windows you want to become active
    match listen_for_kill_item(kill_item) {
        Ok(()) => (),
        Err(e) => {
            eprint!("{e}");
            process::exit(0);
        }
    }
    println!("Goodbye World!");
}

/// This function listens until one of the items you want to kill comes into focus, and then
/// returns once it has been found
///
/// Params:
/// request_socket_path - The path to the socket responsible for making requests
/// event_socket_path - The path to the socket responsible for reading events
///
/// Returns:
/// A Result containing either an empty tuple indicating success, or an error
fn listen_for_kill_item(kill_item: String) -> Result<(), Error> {
    // Get event socket, or return an error
    let event_socket = comms::get_event_socket()?;

    // Read event data from the socket
    let mut event_reader = BufReader::new(&event_socket);
    let mut event = String::new();

    // Things needed to ensure we kill the wanted window
    let mut focused = false;
    let mut killed = false;
    let mut pid = String::new();

    // Read data from the event socket
    event_reader
        .read_line(&mut event)
        .expect("Unable to read from buffer");

    //  While we haven't killed an application yet
    while killed == false {
        println!("{event}");

        // Look to see if the current event points to the item to kill (that's not the terminal)
        if event.contains(&kill_item) && event.contains("activewindow") {
            focused = true;
            println!("Focused = true");
            pid = comms::get_active_pid()?;
        }

        // Kill the item if was in focus, and no longer is
        if focused == true
            && event.contains("activewindow>>")
            && !event.contains(kill_item.as_str())
        {
            let close_command = format!(
                "{}{}{}",
                "dispatch hl.dsp.window.close({ window = \"pid:", pid, "\" })"
            );
            comms::use_request_socket(close_command)?;

            killed = true;
            println!("killed = true");
        }

        // Clear the buffer so we don't append data to it, and it doesn't grow forever
        event.clear();

        // Move on to the next line
        event_reader
            .read_line(&mut event)
            .expect("Unable to read from buffer");
    }

    // Disconnect the event socket
    event_socket
        .shutdown(Shutdown::Both)
        .expect("Unable to disconnect from socket");

    return Ok(());
}
