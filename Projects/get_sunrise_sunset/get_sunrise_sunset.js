/**
 * This file's purpose is to find the sunset/sunrise time so that we can start/end hyprsunset
 * at the appropriate times, instead of at a static specified time.
 *
 * TODO first, do a check to see if it's the same day as what's in the hyprsunset file
 */

// https://github.com/sindresorhus/public-ip
const { publicIp, publicIpv4, publicIpv6 } = require("public-ip");
// https://github.com/geoip-lite/node-geoip (STEP 2 IS IMPORTANT)
const geoip = require("geoip-lite");
const fs = require("fs");


async function main() {
    //let zip_code = process.argv[2];
    //console.log(zip_code);

    // Get the latitude and longitude
    let coords = await get_coordinates();

    // Build URL
    let sun_info = await get_sun(coords);

    // Update hyprsunset file
    update_hyprsunset(sun_info);
}




// This function gets your coordinates from an IP address
async function get_coordinates() {
    let ip = await get_ip();
    //console.log(ip);

    let geo = geoip.lookup(ip);

    //console.log(geo);

    return geo;
}


// This function gets your ip address
async function get_ip() {
    var address;

    await publicIpv4().then(ip => {
        address = ip;
    });

    return address;
}




// This function finds the sunrise and sun set times, based on your longitude, and latitude
async function get_sun(coords) {
    //console.log(coords);
    let lat = coords.ll[0];
    let long = coords.ll[1];
    let time_zone = coords.timezone;

    let base_url = `https://api.sunrise-sunset.org/json?`;
    // Add latitude, longitude, and time zone
    let url = base_url + `lat=${lat}&lng=${long}&tzid=${time_zone}`
    //console.log(url);

    const response = await fetch(url);

    if (response.ok) {
        let data = await response.json();
        //console.log(data);

        return data;
    }

    else {
        console.error("An error has occurred");
    }
}


// This funtion updates the contents of hyprsunset
function update_hyprsunset(sun_info) {
    console.log(sun_info);

    let file = "/home/dannyf/.config/hypr/hyprsunset.conf";

    fs.readFile(file, "utf8", (err, data) => {
        if (err) {
            console.error("Error:\n", err);
        }

        else {
            get_lines(data);
        }

    });
}


// This function seperates a file into each of it's lines, and returns the file as an array
function get_lines(data, sun_info) {
    let num_lines = 0;

    // Get the number of lines
    for (const char of data) {
        console.log(char);
        if (char === "\n") {
            num_lines++;
        }
    }

    // Create array to store lines
    let lines = [num_lines];

    // Add data to lines array
    for (const char of data) {
        console.log(char);
        if (char === "\n") {
            
        }
    }
}


// Launch the program
main();
