# The first fix-round e2e run was interrupted

It was started in the background with a 90-minute limit. On a loaded machine it reached target 23 of 24, with no failure logged before that, and was then stopped by SIGTERM (the harness's time limit).
tool/e2e_ios.sh's cleanup stopped the runner, but the simulator mc-T-0093-engineer-61555 stayed (Shutdown). It was deleted by hand afterwards:

$ diff simctl-before-delete.txt simctl-after-delete.txt
29d28
<     mc-T-0093-engineer-61555 (2160B8FB-D71A-492D-8DDE-EE156F07F831) (Shutdown) 

mc-T-0093 devices left: 0
list after the delete vs the list before the e2e run: IDENTICAL

Last lines of the interrupted run:
==>   $ fvm flutter drive --driver=test_driver/integration_test.dart --target=integration_test/trivia_deeplink_test.dart -d 2160B8FB-D71A-492D-8DDE-EE156F07F831
==>   log: <home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839/documents/evidence/T-0093/fix1/e2e/e2e-trivia_deeplink_test.log
e2e_ios: received SIGTERM, cleaning up
==> Stopping runner (pid 25993) and its child processes
