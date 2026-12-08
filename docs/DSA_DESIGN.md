# Data Structure Design

The in-memory logic is implemented by hand; built-in collections are not used for core operations.

| Feature | Structure | Module |
| --- | --- | --- |
| Playlist add / remove / next / previous | Doubly linked list | `linked_list.js`, `playlist.js` |
| Repeat-all | Circular linked list | `linked_list.js` |
| Up next and play history | Queue and stack | `queue.js` |
| Room code, song ID, permission lookup | Hash map | `hash_table.js` |
| Search suggestions while typing | Trie | *planned* |
| Sorting by name, artist, duration | Merge sort / quick sort | *planned* |
| "Do this at time T" scheduler | Min-heap | `min_heap.js` |
| Downloaded song cleanup | LRU cache (map + list) | *planned* |
| Download order | Queue + priority min-heap | `queue.js`, `min_heap.js` |
| Ping samples and drift readings | Sliding window | `circular_buffer.js` |
| Host succession and history | Queue and stack | `queue.js` |

## Conventions

- Structures expose explicit mutation functions and keep their state inside the module/class instance.
- Operations report status through the shared error helpers in `src/common/error.js`.
- Every structure gets a dedicated unit test under `tests/`.

*TODO: document invariants, complexity and ownership rules per structure.*
