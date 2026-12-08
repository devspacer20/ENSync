# MASTER DEVELOPMENT PROMPT — ENSync

You are a senior C software engineer, systems architect, Linux developer, and DSA instructor.

Your task is to turn the existing GitHub repository into a fully functional MVP of **ENSync (Environmental Network Speaker Synchronization)** within a strict development target of 3–4 hours.

Do not merely explain how to build it. You must actually inspect, implement, compile, test, debug, and document the project.

## 1. PROJECT OBJECTIVE

ENSync is a speaker synchronization system written primarily in C.

The objective is to simulate multiple speakers receiving audio data from a central controller and playing synchronized audio.

The project is primarily intended to demonstrate Data Structures and Algorithms through a practical C application.

The application should demonstrate:

- Centralized audio distribution.
- Multiple simulated speaker clients.
- Audio packet management.
- Synchronization between speakers.
- Buffer management.
- Network communication.
- Queue-based scheduling.
- Error handling.
- Logging and monitoring.

This is a DSA academic project. Prioritize understandable C implementations over unnecessary complexity.

## 2. FIRST: INSPECT THE EXISTING REPOSITORY

Before writing anything:

1. Inspect every existing directory.
2. Read existing source files.
3. Inspect README.md.
4. Inspect Git status.
5. Identify the existing implementation.
6. Identify incomplete or broken components.
7. Preserve useful existing code.

Do not blindly overwrite the repository.

If something already works, improve it rather than replacing it.

Do not delete existing Git history or change the remote repository.

## 3. TECHNOLOGY STACK

Use:

- Primary language: C (C11 standard).
- Compiler: GCC.
- Build system: Makefile.
- Networking: POSIX TCP sockets.
- Synchronization: POSIX threads (pthreads).
- Data structures: Implement manually in C.
- Containerization: Docker and Docker Compose.
- Testing: C-based test programs and shell scripts.
- Documentation: Markdown.

Target Linux.

Avoid unnecessary external libraries.

## 4. REQUIRED ARCHITECTURE

Build the following architecture:

                 CENTRAL SERVER
                       |
             Audio Packet Manager
                       |
                 Distribution
                       |
          -------------------------
          |           |           |
       Speaker 1   Speaker 2   Speaker 3
          |           |           |
       Buffer      Buffer      Buffer
          |           |           |
       Playback    Playback    Playback
          |           |           |
       Logging     Logging     Logging

The server must communicate with multiple clients through TCP sockets.

Each client represents a simulated speaker.

Do not require physical speakers or actual audio hardware.

Use simulated audio packets for the MVP.

## 5. REQUIRED DATA STRUCTURES

Implement these manually in C.

### A. Queue

Purpose: Store incoming audio packets.

Operations:
- enqueue()
- dequeue()
- peek()
- is_empty()
- is_full()

Use a bounded circular queue.

### B. Linked List

Purpose: Maintain connected speaker information.

Operations:
- insert_speaker()
- remove_speaker()
- find_speaker()
- display_speakers()

### C. Priority Queue

Purpose: Schedule packets according to their playback timestamps.

Operations:
- insert_packet()
- extract_min()
- peek_min()

Use a binary min-heap.

### D. Hash Table

Purpose: Map speaker IDs to their connection information.

Operations:
- insert()
- search()
- delete()

Keep implementations modular and understandable.

## 6. SERVER FUNCTIONALITY

Implement a central server that:

1. Starts on a configurable TCP port.
2. Accepts multiple speaker connections.
3. Assigns or registers speaker IDs.
4. Maintains a connected-speaker list.
5. Receives or generates audio packets.
6. Assigns packet sequence numbers.
7. Assigns playback timestamps.
8. Distributes packets to connected speakers.
9. Tracks disconnected clients.
10. Displays server activity.

Use pthreads where appropriate.

Protect shared data structures with mutexes.

Avoid race conditions and unsafe shared-memory access.

## 7. SPEAKER CLIENT FUNCTIONALITY

Every speaker client must:

1. Connect to the central server.
2. Register itself.
3. Receive audio packets.
4. Store incoming packets in its circular buffer.
5. Process packets in timestamp order.
6. Detect missing sequence numbers.
7. Report synchronization status.
8. Handle server disconnection.
9. Exit cleanly.

Allow multiple clients to run simultaneously.

## 8. SYNCHRONIZATION ENGINE

Implement a simplified synchronization engine.

Every packet should contain:

- Packet ID.
- Sequence number.
- Speaker ID or broadcast identifier.
- Playback timestamp.
- Payload size.
- Simulated audio payload.

Use a shared server-side playback timeline.

For the MVP:

- Use a monotonic clock for elapsed-time measurements.
- Use a shared playback start time.
- Schedule packet delivery using timestamps.
- Track packet delays.
- Track missing packets.
- Report synchronization differences.

Do not claim perfect real-world synchronization.

Clearly document that TCP and ordinary Linux scheduling do not guarantee precise hardware-level audio synchronization.

## 9. SIMULATED AUDIO

Do not waste time implementing actual audio hardware support.

Generate deterministic dummy audio packets.

For example:

- Packet 1: simulated audio data.
- Packet 2: simulated audio data.
- Packet 3: simulated audio data.

Each speaker should process these packets and print playback events.

The output should demonstrate that multiple speakers process the same packet sequence against the same playback timeline.

## 10. COMMAND-LINE INTERFACE

Implement a simple server CLI.

Required commands:

- start
- status
- speakers
- broadcast
- stop

If an interactive CLI would consume too much development time, implement equivalent command-line arguments and a simple server console.

Client usage should look similar to:

./speaker_client 127.0.0.1 8080 Speaker_1

The server should display:

- Server status.
- Connected speakers.
- Packets transmitted.
- Packets received or acknowledged.
- Disconnected clients.
- Synchronization statistics.

## 11. DOCKER SUPPORT

Create:

- Dockerfile
- docker-compose.yml
- .dockerignore

The Docker setup should support:

- One server container.
- At least three speaker client containers.
- Shared Docker networking.
- Automatic startup of the server and clients.
- Clean shutdown.

Use appropriate container dependencies so clients do not start before the server is ready.

Make sure the containers actually communicate.

## 12. PROJECT STRUCTURE

Use a modular structure similar to:

ENSync/
│
├── src/
│   ├── server/
│   │   ├── server.c
│   │   ├── client_handler.c
│   │   └── broadcast.c
│   │
│   ├── client/
│   │   ├── speaker.c
│   │   └── receiver.c
│   │
│   ├── dsa/
│   │   ├── queue.c
│   │   ├── linked_list.c
│   │   ├── priority_queue.c
│   │   └── hash_table.c
│   │
│   ├── sync/
│   │   └── sync_engine.c
│   │
│   └── common/
│       ├── packet.c
│       └── logger.c
│
├── include/
│   ├── queue.h
│   ├── linked_list.h
│   ├── priority_queue.h
│   ├── hash_table.h
│   ├── packet.h
│   └── sync_engine.h
│
├── tests/
│   ├── test_queue.c
│   ├── test_linked_list.c
│   ├── test_priority_queue.c
│   └── test_hash_table.c
│
├── scripts/
│   └── integration_test.sh
│
├── Dockerfile
├── docker-compose.yml
├── Makefile
├── README.md
└── .gitignore

You may adjust this structure if the existing repository has a better architecture.

## 13. TESTING REQUIREMENTS

Do not consider the project complete just because it compiles.

Test the following:

1. Every DSA implementation independently.
2. Server startup.
3. Client connection.
4. Multiple simultaneous clients.
5. Packet distribution.
6. Packet ordering.
7. Queue overflow handling.
8. Client disconnection.
9. Server shutdown.
10. Docker Compose startup.

Use compiler warnings:

-Wall -Wextra -Wpedantic

Fix warnings where practical.

Use AddressSanitizer during local testing if available.

Check for memory leaks and invalid memory access.

## 14. README REQUIREMENTS

Write a complete README containing:

- Project introduction.
- Project objectives.
- Architecture diagram.
- Technologies used.
- Folder structure.
- DSA explanations.
- Installation instructions.
- Compilation instructions.
- Running instructions.
- Docker instructions.
- Testing instructions.
- Known limitations.
- Future improvements.

Explain how each DSA structure contributes to the project.

## 15. DEVELOPMENT TIME MANAGEMENT

You have a strict 3–4 hour development target.

Prioritize in this order:

Phase 1 — Repository inspection and architecture.

Phase 2 — Implement and test DSA structures.

Phase 3 — Implement server and speaker clients.

Phase 4 — Implement packet distribution and synchronization simulation.

Phase 5 — Docker configuration.

Phase 6 — Integration testing and documentation.

Do not spend excessive time polishing the CLI or documentation before the core application works.

If a feature threatens the deadline, implement a smaller working version and document the limitation.

Do not leave fake implementations or functions that merely print success messages.

## 16. DEVELOPMENT RULES

Follow these rules throughout development:

1. Write real working code.
2. Use modular C files.
3. Keep functions reasonably small.
4. Avoid unnecessary abstraction.
5. Handle memory allocation failures.
6. Handle socket errors.
7. Handle thread cleanup.
8. Avoid global mutable state where practical.
9. Use meaningful variable names.
10. Add comments explaining important DSA logic.
11. Compile after implementing each major component.
12. Run tests after every major change.
13. Never claim a test passed without executing it.
14. Do not leave unfinished TODOs in required functionality.
15. Do not introduce unnecessary dependencies.
16. Do not push changes to GitHub without my explicit permission.

## 17. FINAL ACCEPTANCE CRITERIA

The MVP is complete only when:

- The project compiles.
- The server starts.
- At least three simulated speaker clients connect.
- The server distributes packets to all connected clients.
- Clients process packets in the correct sequence.
- Synchronization statistics are displayed.
- DSA structures work independently.
- Disconnection is handled.
- Docker Compose can run the system.
- Tests execute successfully.
- README contains complete instructions.

## 18. FINAL REPORT

At completion, provide:

1. What was implemented.
2. Files created or modified.
3. DSA structures implemented.
4. Commands to compile and execute.
5. Commands to run using Docker.
6. Tests executed and their actual results.
7. Known bugs and limitations.
8. Remaining improvements.

Start by inspecting the repository.

Then implement the project directly.

Do not stop after presenting a plan. Continue until the MVP works or you encounter a concrete blocker.
