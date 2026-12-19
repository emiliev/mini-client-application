# T-0098 review item 1: UIDeviceFamily of the three iOS apps (families = MC_IOS_FAMILIES = ["iphone"])

HEAD 8860c3f9 plus the working tree; `tool/bazelw build --config=sim //app/mini_client:mini_client_ios //app/sandbox/universe_sandbox:universe_sandbox_ios //spike/hello:hello_ios`:
```
INFO: Build completed successfully, 1418 total actions
```

| Target | UIDeviceFamily | CFBundleShortVersionString |
|---|---|---|
| `//app/mini_client:mini_client_ios` | `[1]` | 0.1.0 |
| `//app/sandbox/universe_sandbox:universe_sandbox_ios` | `[1]` | 0.1.0 |
| `//spike/hello:hello_ios` | `[1]` | 1.0 |

Before this change (T-0098 handoff, `8860c3f9`): `//app/mini_client:mini_client_ios` had `[1,2]` (rules_flutter 1.0.0's default).
