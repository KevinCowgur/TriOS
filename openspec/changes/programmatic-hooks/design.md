# Design: programmatic deep-link hooks

## Why deep links

`starsector-mod://` already reaches a running TriOS (or cold-starts one) on
Windows/Linux/macOS. Extending the host/verb keeps one IPC path for install and
automation.

## Launch

Call a dialog-free helper equivalent to “Launch anyway”:

1. Refuse if game already running or game folder unset.
2. Wait for settings/mods to settle (same wait as install).
3. `useCustomGameExePath` → `launchGameUsingLauncher`; else `launchGameVanilla`
   (temporary `forceDirectLaunch` for the call; does not persist the setting).

Does not re-apply the active mod profile; the on-disk enabled list is authoritative
at launch time (same as the Launch button).

## Enable

1. Wait for mod scan.
2. Look up mod by `mod_info` id; error toast if missing.
3. If already enabled in-game with an active variant → no-op.
4. Else `changeActiveModVariant(mod, findHighestVersion)`.

## Parser shape

`DeepLinkAction` gains `launch` and `enable`. `DeepLinkRequest.mainMod` becomes
nullable (install-only). `modId` is set for enable. Unknown hosts still parse as null.
