//! This File contains everything you need to properly connect to both the event socket, as well
//! as the request socket (without freezing the system). There may also be some extra goodies I
//! add as time goes on.
//!
//! Author: Deidreia
//! Version: 6-4-26

use std::env;
use std::io::{Error, ErrorKind, Read, Write};
use std::net::Shutdown;
use std::os::unix::net::UnixStream;

/*
fn main() {
    match get_event_socket() {
        Ok(_) => (),
        Err(e) => eprintln!("{e}"),
    };

    match get_active_pid() {
        Ok(pid) => println!("{pid}"),
        Err(e) => eprintln!("{e}"),
    }
}
*/


/// Get the hyprland instance signature
///
/// Returns:
/// A result containing the signature, or an error message
fn get_his() -> Result<String, Error> {
    match env::var("HYPRLAND_INSTANCE_SIGNATURE") {
        Ok(signature) => return Ok(signature),
        Err(e) => {
            return Err(Error::new(
                ErrorKind::NotFound,
                format!("Hyprland Instance Signature not found \n{}", e),
            ));
        }
    }
}



/// This function gets the event socket.
///
/// Returns:
/// A result holding an UnixStream connected to the event socket, or an error
pub fn get_event_socket() -> Result<UnixStream, Error> {
    // Setup path
    let his = get_his()?;
    let mut event_socket_path = String::from("/run/user/1000/hypr/");
    event_socket_path.push_str(his.as_str());
    event_socket_path.push_str("/.socket2.sock");

    // Setup event socket
    let event_socket = UnixStream::connect(event_socket_path)?;

    // Return the event socket if nothing went wrong
    Ok(event_socket)
}



/// Use the request socket, and then shut it down to avoid freezing the OS for 5 seconds
///
/// Return:
/// A result containing either a string that comes from the output of the request socket,
/// or an error
pub fn use_request_socket(command: String) -> Result<String, Error> {
    // Setup path to socket, or return an error
    let his = get_his()?;
    let mut request_socket_path = String::from("/run/user/1000/hypr/");
    request_socket_path.push_str(his.as_str());
    request_socket_path.push_str("/.socket.sock");

    // Setup request socket, or return an error
    let mut request_socket = UnixStream::connect(request_socket_path)?;

    // Send data to the socket in byte form, or return an error
    request_socket.write_all(command.as_bytes())?;

    // Get a response, or return an error
    let mut response = String::new();
    request_socket.read_to_string(&mut response)?;

    // Automatically disconnect the socket after the request, or return an error
    request_socket.shutdown(Shutdown::Both)?;

    //println!("Response socket shut down");

    return Ok(response);
}


/// This function gets the pid of the active window
///
/// Return:
/// A result containing either the pid of the active window, or an error.
pub fn get_active_pid() -> Result<String, Error> {
    // Get active window via request socket, or return an error
    let window = use_request_socket("activewindow".to_string())?;

    let mut pid_location = match window.find("pid") {
        // Return the index of word "pid" then add 5.
        // +5 because value = the location of "pid"; +5 gets us to the first number of the pid.
        Some(value) => value + 5,
        None => return Err(Error::new(ErrorKind::NotFound, "PID not found")),
    };

    let mut pid = String::new();

    // Loop through and append data until we find the end of the pid
    while window.chars().nth(pid_location).unwrap() != '\n' {
        pid.push(window.chars().nth(pid_location).unwrap());
        pid_location += 1;
    }

    return Ok(pid);
}
