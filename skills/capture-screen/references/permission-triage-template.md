# macOS Permission Troubleshooting Template (Screen Recording / Microphone)

## Troubleshooting Goals
- The target app cannot be found in System Settings
- Permission is denied even though the setting appears to be turned on
- When triggered through a terminal or script entry point, the user does not know whom to grant permission to

## Standard Troubleshooting Order (must be followed in sequence)

1. Confirm the trigger point
   - Identify exactly which permission was denied (Screen Recording / Microphone).
2. Confirm the TCC entity
   - It is not the script file name.
   - First confirm whether the "process that triggered the request" and the "final app bundle" are the same.
   - Watch the candidate identity list in the script output (invoker/runtime) and verify each entry.
3. Confirm the settings pane
   - Jump directly to the corresponding privacy pane
   - Allow that process/app
   - Restart the process and re-verify

## Generic Action Template

```bash
# Screen Recording
open "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture"

# Microphone
open "x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone"
```

## What to Do When the App Is Not in the List

- First confirm the request comes from a real .app bundle (signing, packaging)
- If the current entry point is a CLI/script, first grant permission to the host process (Terminal/iTerm/swift/python)
- In the settings pane, click `+` and manually add the target `.app`
- After making changes, quit and restart the app, then test again

## Acceptance Criteria (User Side)

- The user can see one clear "who to grant permission to" item
- The error message includes "what to do next when the target cannot be found"
- The user does not have to guess repeatedly what to click in Settings
