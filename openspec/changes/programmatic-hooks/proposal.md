# Programmatic deep-link hooks (launch + enable)

## Problem

External tools (mod hosts, agent launchers) cannot ask TriOS to launch Starsector
or enable an installed mod. Today the only `starsector-mod://` verb is `install`,
and launch exists only as an in-app button.

## Proposal

Add two additive deep-link verbs that reuse the existing scheme, argv reception,
and single-instance forwarding:

- `starsector-mod://launch` — start the game via TriOS’s launch path with a
  temporary Skip Launcher override for that call (does not persist
  `enableDirectLaunch`), plus custom exe / current `enabled_mods.json`.
- `starsector-mod://enable?id=<mod_info.id>` — enable an installed mod through
  `changeActiveModVariant` (same rules as the Mods UI).

No new protocol, no plugin API, no StarBridge-specific branding.

## Scope

- Parser + handler dispatch + thin launch helper extract.
- Unit tests for parsing.
- Out of scope: disable, profile switch, headless TriOS, auto-enable on install.
