T-0089 app memory, tooling proof 1 (origin/main f9c92c37, 3 cold launches on mc-T-0089-perf, shared machine): NOT a result.
The app is a debug build (JIT, the VM service on, asserts on): its memory overstates what a release app uses.
Profile and release cannot run on the simulator (../profile-on-simulator-refused.txt); they need a device (Q-014).

checkpoint | app phys_footprint, median of 3 | Dart heap used, median
launch     | 140.5 MiB (139 to 142)          | 73 MiB
journey    | 196.8 MiB (192 to 201)          | 94 MiB
idle       | 197.3 MiB (193 to 202)          | 94 MiB
peak       | 220.8 MiB                       |
The Simulator's own processes (the device's launchd_sim tree, without the app): about 5.65 GiB (5,768 to 5,793 MiB) over 281 to 283 processes.
Source: appmem.json in this directory (the summary block holds the medians in bytes).
