# OmniWM migration handoff

- Updated: 2027-01-01 (revision 2 — supersedes the earlier 2027-01-01 handoff)
- Repository: `DarkoDoko/dotfiles`
- Handoff branch: `vibe/omniwm-handoff-c1ce8c`

## Read this first

Continue the AeroSpace-to-OmniWM migration from the current state below. Do not repeat completed steps.

The user likes OmniWM's out-of-the-box appearance and wants to keep its default UI rather than recreate the old AeroSpace + Sketchybar combination. The user is not attached to the old workspace layout and is open to OmniWM's Niri and Dwindle workflow strategies.

No OmniWM configuration has been added to these dotfiles yet. This handoff is currently the only repository change for the migration.

Since revision 1 of this handoff, the following are done and verified in `~/.config/omniwm/settings.luau`:

- The `Option+Arrow` conflict with macOS text editing is resolved (new bindings applied).
- Workspace display labels are set — the user's own labels, which also reordered the workspace purposes (see the authoritative table below).
- Float rules exist for Proton Pass and System Settings.
- The app-to-workspace grouping was remapped to the new label order and confirmed by the user.

## Current state (verified on the machine)

- macOS 27.3 (build 26C62); OmniWM 0.9.7 (`com.barut.OmniWM`), installed and running.
- AeroSpace has been quit and disabled from Start at Login.
- macOS `Displays have separate Spaces` is enabled.
- OmniWM config lives in `~/.config/omniwm/`: `settings.luau` (written by the Settings GUI — hand edits may be overwritten by later GUI saves) and `omniwm-config.d.luau` (type/schema reference). The user applies changes through the GUI.
- The Welcome preset and the original default bindings were not recorded before customization.

## Workspaces (current, user-defined — authoritative)

Numeric names drive the number-key shortcuts; `displayName` is only the UI label. Layout is Niri on all five. Workspaces `6`–`7` sit on the secondary display with default emoji labels and can be ignored initially.

| Workspace name | Display label | Purpose | Switch | Move focused window |
| --- | --- | --- | --- | --- |
| `1` | Coms | Mail and communication | `Option+1` | `Option+Shift+1` |
| `2` | Terminal | Terminals | `Option+2` | `Option+Shift+2` |
| `3` | Dev | Development tools | `Option+3` | `Option+Shift+3` |
| `4` | Browser | Web browsers | `Option+4` | `Option+Shift+4` |
| `5` | Media | Media and related apps | `Option+5` | `Option+Shift+5` |

Note: revision 1 of this handoff had `1`=Terminal, `2`=Browser, `4`=Comms. The user relabeled and reordered the workspaces themselves; the table above is authoritative. Internal workspace IDs are UUIDs (visible in `settings.luau`) — leave them alone.

## Keyboard bindings (conflict resolved)

The default `Option+Arrow` / `Option+Shift+Arrow` conflict with macOS text editing was resolved by rebinding OmniWM globally in **Settings → Shortcuts**. Applied and verified in `settings.luau`:

- Focus Left / Right / Up / Down: `Ctrl+Option+Arrow`
- Move Left / Right / Up / Down: `Ctrl+Cmd+Arrow`
- Workspace switching `Option+1`–`Option+5` and window moving `Option+Shift+1`–`Option+Shift+5` are unchanged.
- `Option+Arrow` word movement, `Option+Shift+Arrow` word selection, and `Cmd+Shift+Arrow` line selection are left to macOS.
- Pre-existing Niri defaults also bind `Ctrl+Option+1`–`9` to column focus (`focusColumn.0`–`8`) — these are Niri columns, not workspaces.

Still to verify by daily use: that the new chords don't clash with app-specific shortcuts.

## App grouping (confirmed by the user)

Bundle IDs come from the existing `aerospace/.config/aerospace/aerospace.toml`, mapped to the user's current workspace order:

- `1` Coms: Apple Mail (`com.apple.mail`), Proton Mail (`ch.protonmail.desktop`), Calendar (`com.apple.iCal`), Slack (`com.tinyspeck.slackmacgap`), Teams (`com.microsoft.teams2`).
- `2` Terminal: Ghostty (`com.mitchellh.ghostty`), iTerm2 (`com.googlecode.iterm2`), Supacode (`app.supabit.supacode`).
- `3` Dev: IntelliJ (`com.jetbrains.intellij`), Sublime Text (`com.sublimetext.4`), Fork (`com.DanPristupov.Fork`), Docker Desktop (`com.electron.dockerdesktop`), Claude for Desktop (`com.anthropic.claudefordesktop`).
- `4` Browser: Firefox (`org.mozilla.firefox`), Brave (`com.brave.Browser`).
- `5` Media: Music (`com.apple.Music`), Luki (`com.lukilabs.lukiapp`).

No workspace-assignment rules have been added yet — this is the next step.

Special cases — decided:

- Finder (`com.apple.finder`): unassigned, no rule. It opens on the current workspace and tiles; revisit only if that annoys the user.
- Proton Pass (`me.proton.pass.electron`): floating rule added and verified. A scratchpad was considered and deferred.
- System Settings (`com.apple.systempreferences`): floating rule added and verified.
- Picture in Picture: skipped for now — the user rarely uses PiP. If wanted later, create the rule from a focused PiP window, since PiP has no stable bundle ID.
- Apps without rules remain unassigned and open on the current workspace.

## Next actions

1. Add the first assignment rule: Ghostty → workspace `2`, via **Settings → App Rules → New Rule from Focused Window**, with **Apply to every new matching window** enabled.
2. Test: `Option+2` switching, new Ghostty windows landing on `2`, `Option+Shift+2` moving windows, `Option+Arrow` word movement, `Option+Shift+Arrow` word selection, `Cmd+Shift+Arrow` line selection.
3. Add the remaining assignment rules incrementally (grouping above), always with **Apply to every new matching window** — without it, later windows of an already-running app may open on the current workspace instead of the rule's workspace.
4. Move already-open windows manually with `Option+Shift+1`–`5`; editing a rule does not reorganize existing windows retroactively.
5. Soak test: multiple windows per app, app relaunches, reboot, sleep/wake, native fullscreen, Secure Input, secondary-display connection/disconnection.
6. Only after a successful soak test: enable OmniWM Start at Login and decide whether Sketchybar should be retired.

When adding rules via the GUI, note what gets written to `settings.luau` — in particular whether `assignToWorkspace` stores the workspace name or its UUID. This matters when the config is version-controlled later.

## Dotfiles work after validation

The repo uses GNU Stow. `.stowrc` contains `--target=~`, and each top-level directory mirrors `$HOME`.

When the configuration is stable:

- Add an `omniwm` Stow package containing `.config/omniwm/settings.luau` (and optionally `omniwm-config.d.luau`, `init.luau` or shell files).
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
