T-0089 step 0: app memory tooling proof on the NEW pins (f35ec4eb, rules_dart 0.38.0 / rules_flutter 0.42.0).
One cold launch on mc-T-0089-perf (created and deleted by the tool), on battery, untimed: NOT a result.
The app is a debug build (JIT, the VM service on, asserts on): its memory overstates what a release app uses.
Profile and release need a device (Q-014).

Purpose: prove the app the new rules build (assets now come through the pubspec) installs, launches and walks the
journey. It does:
- the router appeared 0.93 s after launch;
- all 8 steps reached their locations: /characters, /characters/100000, /search?q=man, /settings, /catalogue,
  /discovery-explore, /discovery-home, /discovery-trending; 8 pops back to /;
- the screenshots show the fixture images and the Inter font rendering
  (launch1-step02-details.png, launch1-step05-catalogue.png, launch1-step06-flow-discovery-explore.png).

checkpoint | app phys_footprint | Dart heap used
launch     | 145.1 MiB          | 72.2 MiB
journey    | 203.1 MiB          | 105.4 MiB
idle       | 203.5 MiB          | 105.4 MiB
peak       | 215.2 MiB          |
The Simulator's own processes (the launchd_sim tree, without the app): 5,835 MiB (5.70 GiB) over 283 processes.
simctl list before and after: in this directory and ../simctl-list-{before,after}-step0.txt; no mc-T-0089 device afterwards.
