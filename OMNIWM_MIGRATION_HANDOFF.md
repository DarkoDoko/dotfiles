# OmniWM migration handoff

- Updated: 2027-01-01
- Repository: `DarkoDoko/dotfiles`
- Handoff branch: `vibe/omniwm-handoff-c1ce8c`

## Read this first

Continue the AeroSpace-to-OmniWM migration from the current state below. Do not repeat installation or first-launch steps unless inspection shows they were not completed.

The user likes OmniWM's out-of-the-box appearance and wants to keep its default UI rather than recreate the old AeroSpace + Sketchybar combination. The user is not attached to the old workspace layout and is open to OmniWM's Niri and Dwindle workflow strategies.

No OmniWM configuration has been added to these dotfiles yet. This handoff is currently the only repository change for the migration.

## Current state reported by the user

- The Mac is on the latest macOS and OmniWM is installed and running.
- The existing dotfiles were committed to GitHub before migration work began.
- AeroSpace has been quit and disabled from Start at Login.
- macOS `Displays have separate Spaces` is enabled.
- OmniWM's default workspace bar, borders, animations, and general UI were described as "amazing" and "nice, sleek".
- The user wants five app-grouped workspaces with keyboard switching.
- A shortcut conflict has been noticed, but the user has not confirmed that a fix has been applied.
- Exact macOS version, OmniWM version, Welcome preset, and current customized bindings have not been recorded.

Do not assume that recommended but unconfirmed changes have already been made.

## Agreed direction

Use five numeric workspace names so the default number-key shortcuts work. Use display labels for the human-readable names.

| Workspace name | Display label | Purpose | Switch | Move focused window |
| --- | --- | --- | --- | --- |
| `1` | Terminal | Terminals | `Option+1` | `Option+Shift+1` |
| `2` | Browser | Web browsers | `Option+2` | `Option+Shift+2` |
| `3` | Dev | Development tools | `Option+3` | `Option+Shift+3` |
| `4` | Comms | Mail and communication | `Option+4` | `Option+Shift+4` |
| `5` | Media | Media and related apps | `Option+5` | `Option+Shift+5` |

Keep the functional workspace `name` numeric. The numeric name drives ordering and number-key targets; `displayName` is only the label shown in the UI. Internal workspace IDs are UUIDs and should be left alone when editing through Settings.

Start with Niri on all five workspaces. Niri provides scrolling columns; Dwindle provides automatic binary splits. Layout is selectable per workspace and is independent of app grouping. `Option+Shift+L` toggles the active workspace layout by default. Experiment with Dwindle only after the basic workspace flow works.

OmniWM's defaults include nine workspaces. Workspaces `6`–`9` can be ignored initially; default `6` and `7` are assigned to the secondary display.

## Proposed app grouping

These bundle IDs come from the existing `aerospace/.config/aerospace/aerospace.toml`.

- `1` Terminal: Ghostty (`com.mitchellh.ghostty`), iTerm2 (`com.googlecode.iterm2`), Supacode (`app.supabit.supacode`).
- `2` Browser: Firefox (`org.mozilla.firefox`), Brave (`com.brave.Browser`).
- `3` Dev: IntelliJ (`com.jetbrains.intellij`), Sublime Text (`com.sublimetext.4`), Fork (`com.DanPristupov.Fork`), Docker Desktop (`com.electron.dockerdesktop`), Claude for Desktop (`com.anthropic.claudefordesktop`).
- `4` Comms: Apple Mail (`com.apple.mail`), Proton Mail (`ch.protonmail.desktop`), Calendar (`com.apple.iCal`), Slack (`com.tinyspeck.slackmacgap`), Teams (`com.microsoft.teams2`).
- `5` Media: Music (`com.apple.Music`), Luki (`com.lukilabs.lukiapp`). Finder (`com.apple.finder`) is optional and can remain unassigned initially.

Special cases still needing a decision:

- System Settings (`com.apple.systempreferences`) and Picture in Picture should probably float.
- Proton Pass (`me.proton.pass.electron`) can be floating, unassigned, or assigned to a scratchpad.
- Apps without rules can remain unassigned so they open on the current workspace.

## Unresolved keyboard conflict

OmniWM's defaults conflict with macOS text editing:

- `Option+Arrow` is OmniWM focus navigation, but macOS normally uses it for word movement.
- `Option+Shift+Arrow` is OmniWM window movement, but macOS normally uses it for word selection.
- `Cmd+Shift+Arrow` line selection is not an OmniWM default and should remain available.

Recommended resolution: rebind OmniWM globally in **Settings → Shortcuts**, leaving text-editing chords to macOS.

- Focus Left / Right / Up / Down: try `Ctrl+Option+Arrow`.
- Move Left / Right / Up / Down: try `Ctrl+Cmd+Arrow`.
- If OmniWM reports a conflict, choose another free chord or clear the conflicting assignment.
- Keep `Option+1`–`Option+5` for workspace switching.

An alternative is **App Rules → Pass keys to app** for `Option+Arrow` and `Option+Shift+Arrow`, but that must be repeated per app and disables those OmniWM navigation chords in the affected app. The user has not chosen or confirmed either approach yet.

## Next actions

1. Inspect the current machine state and confirm which OmniWM bindings are actually active.
2. Resolve the Option+Arrow conflict with the user; do not silently choose a new modifier scheme.
3. In **Settings → Workspaces**, keep names `1`–`5`, add the five display labels, and leave the layout as Niri.
4. Add one app rule first: Ghostty to workspace `1`. Use **More → App Rules → New Rule from Focused Window** and enable **Apply to every new matching window**.
5. Test `Option+1`, `Option+Shift+1`, normal Option+Arrow text movement, Option+Shift+Arrow text selection, and Cmd+Shift+Arrow line selection.
6. Add the remaining app rules incrementally. Without **Apply to every new matching window**, later windows from an already-running app may open on the current workspace instead of the rule's workspace.
7. Move already-open windows manually with `Option+Shift+1` through `Option+Shift+5`, or explicitly apply rules; editing a rule does not necessarily reorganize every existing window.
8. Decide the Finder, Proton Pass, System Settings, and Picture in Picture behavior.
9. Test multiple windows per app, app relaunches, reboot, sleep/wake, native fullscreen, Secure Input, and secondary-display connection/disconnection.
10. Only after a successful soak test, enable OmniWM Start at Login and decide whether Sketchybar should be retired.

## Dotfiles work after validation

The repo uses GNU Stow. `.stowrc` contains `--target=~`, and each top-level directory mirrors `$HOME`.

When the configuration is stable:

- Add an `omniwm` Stow package containing `.config/omniwm/settings.luau` and optional `init.luau` or shell files.
- Add `cask "omniwm"` to `Brewfile`.
- Eventually remove `cask "nikitabobko/tap/aerospace"` and `tap "nikitabobko/tap"` if nothing else uses them.
- Update the README package list and bootstrap command that currently runs `open -a AeroSpace`.
- Keep Ghostty installed; it is used independently of OmniWM's built-in terminal.
- Keep Sketchybar until the user explicitly decides to retire it.

Existing AeroSpace-dependent files include:

- `aerospace/.config/aerospace/aerospace.toml`
- `sketchybar/.config/sketchybar/sketchybarrc`
- `sketchybar/.config/sketchybar/plugins/aerospace.sh`
- `sketchybar/.config/sketchybar/plugins/window_title.sh`
- `sketchybar/.config/sketchybar/plugins/mode.sh`
- `Brewfile`
- `README.md`

Do not delete the AeroSpace configuration until rollback is no longer needed.

## Rollback and safety

- Never run AeroSpace and OmniWM as resident window managers at the same time.
- To roll back, quit OmniWM, relaunch AeroSpace, and restore any Sketchybar configuration that was changed.
- AeroSpace Start at Login is currently disabled; re-enable it only if rolling back permanently.
- Keep the previous dotfiles revision available until OmniWM has passed a full workday, reboot, and display reconnect test.

## References

- [OmniWM quick start](https://omniwm.app/guides/quick-start/)
- [Configuration](https://omniwm.app/config/configuration/)
- [Settings reference](https://omniwm.app/config/settings-reference/)
- [App rules](https://omniwm.app/features/app-rules/)
- [Keyboard shortcuts](https://omniwm.app/guides/keyboard-shortcuts/)
- [Layout modes](https://omniwm.app/guides/layouts/)
