# Realtime, Chat and Video — Local Simulation

## Current mode

No live WebSocket/video server is required for the current phase.

## Chat

Persist chat locally:
- conversations
- participants
- messages
- timestamps
- unread count
- attachment metadata

## Local chat simulation

For demo/testing:
- seed conversations
- allow sending messages
- optionally generate deterministic simulated replies
- persist all messages
- preserve history after restart

Do not use only an in-memory message list.

## Video

Implement a LocalVideoCallService interface.

Supported states:
- idle
- calling
- ringing
- connecting
- connected
- reconnecting
- ended
- failed

For the local phase, the video screen may use a deterministic mock video surface/state simulator.

The UI and state machine must be structured so a real video SDK can later implement the same interface.

## Realtime simulation

Use local timers/events only for demo behavior.

Persist important resulting state in SQLite.

## Testing

Tests must cover every call state without requiring network or a real second device.
