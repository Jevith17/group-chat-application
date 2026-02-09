# Group Chat Application

A simple multi-client chat application built in C using TCP sockets and POSIX threads. The server accepts multiple client connections and broadcasts messages between connected clients.

## Features

- **Multi-client support**: Server can handle multiple simultaneous client connections
- **Message broadcasting**: Messages from one client are forwarded to all other connected clients
- **Threading**: Uses POSIX threads to handle concurrent client connections
- **IPv4 TCP networking**: Built on reliable TCP/IP communication protocol

## Architecture

### Server (`src/server/main.c`)
- Listens on localhost port 2000 for incoming client connections
- Accepts multiple client connections in a loop
- Creates a separate thread for each connected client to handle incoming messages
- Broadcasts received messages to all other connected clients
- Closes connections gracefully when clients disconnect

### Client (`src/client/main.c`)
- Connects to the server on localhost port 2000
- Runs two concurrent operations:
  - **Send thread**: Reads user input from console and sends to server
  - **Listen thread**: Receives and displays messages from other clients
- Formats messages as `username: message` before sending
- Types `exit` to disconnect from the server

### Utilities (`src/common/socketutil.c`)
- Helper functions for socket creation and IPv4 address setup
- `createTCPIpv4Socket()`: Creates a TCP IPv4 socket
- `createIPv4Address()`: Creates an IPv4 socket address structure

## Building

```bash
make all
```

This compiles both the client and server binaries into the `bin/` directory.

### Other Make Targets

```bash
make clean          # Remove build artifacts and binaries
make run-server     # Build and run the server
make run-client     # Build and run the client
```

## Usage

### Running the Server

```bash
./bin/server
```

The server will start listening on port 2000.

### Running Clients

In separate terminal windows, run:

```bash
./bin/client
```

When prompted:
1. Enter your username
2. Type messages to chat with other clients
3. Type `exit` to disconnect

### Example Session

**Terminal 1 (Server):**
```
./bin/server
socket was bound successfully
Alice: Hello everyone!
Bob: Hi Alice!
Alice: How are you?
```

**Terminal 2 (Client - Alice):**
```
./bin/client
connection was successful
please enter your name?
Alice
type and we will send(type exit)...
Hello everyone!
Response was Bob: Hi Alice!
How are you?
Response was Bob: I'm doing great!
exit
```

**Terminal 3 (Client - Bob):**
```
./bin/client
connection was successful
please enter your name?
Bob
type and we will send(type exit)...
Response was Alice: Hello everyone!
Hi Alice!
Response was Alice: How are you?
I'm doing great!
exit
```

## Technical Details

- **Language**: C
- **Threading**: POSIX threads (pthread)
- **Network Protocol**: TCP/IPv4
- **Port**: 2000 (configurable in source code)
- **Compilation Flags**: `-Wall -Wextra -pthread`

## Dependencies

- GCC compiler
- POSIX thread library (pthread)
- Standard C library

## Project Structure

```
group-chat-application/
├── Makefile                 # Build configuration
├── README.md               # This file
├── bin/                    # Compiled binaries
│   ├── client
│   └── server
├── build/                  # Object files (generated)
├── include/
│   └── socketutil.h        # Socket utility header
└── src/
    ├── client/
    │   └── main.c          # Client implementation
    ├── common/
    │   └── socketutil.c    # Socket utility functions
    └── server/
        └── main.c          # Server implementation
```

## Limitations

- Messages are limited to 1024 bytes
- Maximum of 10 simultaneous client connections (configurable)
- No message persistence or history
- No authentication or encryption
- Server runs indefinitely until manually stopped

## Future Improvements

- Implement message history and file logging
- Add user authentication
- Support custom server port and IP address
- Implement TLS/SSL encryption
- Add private messaging between users
- Create GUI client
- Implement command system (`/help`, `/users`, etc.)
