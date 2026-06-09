//! This file is to set up a loop so that I may look at what happens when using the IPC
//! It is made to view every thing that gets created on screen, be they windows, layers, etc.

use std::io::{ BufRead, BufReader };

// My Crates
use comms;


fn main() {
    let event_socket = comms::get_event_socket().expect("Couldn't get socket");

    // Get an event reader or return an error
    let mut event_reader = BufReader::new(&event_socket);
    let mut event = String::new();

    // We will run until manually killed
    loop {
        event_reader.read_line(&mut event).expect("Unable to read");
        println!("{event}");
        event.clear();
    }
}
