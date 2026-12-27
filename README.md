# tmux-mool-gruvbox

Personal Gruvbox Dark Powerline Double theme by mool, extracted from
[hasmaneuroda/tmux-themepack](https://github.com/hasmaneuroda/tmux-themepack),
a fork of [jimeh/tmux-themepack](https://github.com/jimeh/tmux-themepack).

Target: tmux 3.5a. A Powerline-compatible font (e.g. AtkynsonMono Nerd Font)
is recommended. Only tmux and a POSIX shell are needed; TPM is optional.

## Install with TPM

Once this repository has been published as
`hasmaneuroda/tmux-mool-gruvbox`, replace the old theme plugin and selector in
`~/.tmux.conf`:

```tmux
set -g @plugin 'hasmaneuroda/tmux-mool-gruvbox'
```

Remove the old `@plugin 'hasmaneuroda/tmux-themepack'` and `@themepack` lines.
Keep the usual TPM initialization at the end of the configuration, followed
by any personal style overrides. Reload on the correct server:

```sh
tmux -L main source-file ~/.tmux.conf
```

Press `Ctrl+b`, then `I` (uppercase I) to install, and reload again if needed.
After inspecting the result, the old theme directory may be moved out of
the TPM plugin directory. Other plugins are unaffected.

## Without TPM

Clone or unpack this repository, then add a source command to your tmux
configuration:

```tmux
source-file ~/.tmux/themes/tmux-mool-gruvbox/mool-gruvbox.conf
```

Adjust the path to the actual clone location. The .tmux entry point is only
for TPM; manually sourcing the .conf file works without it.

## Design

- Left: session, user, window:pane, orange PREFIX indicator when active.
- Centre: windows with the active window highlighted.
- Right: date, time (including seconds), hostname.
- Colours are defined once at the top of `mool-gruvbox.conf`.
- `USER` is read from the tmux environment instead of spawning whoami
  on status redraw. If empty, set it for the running server:
  `tmux -L main set-environment -g USER "$USER"`.
- Status bar visibility and non-theme behaviour belong to your own
  `~/.tmux.conf`. Personal pane-border overrides can remain after TPM.
- The TPM entry point uses the socket in `TMUX` when present. No server
  name is hard-coded into the plugin.

There are no other themes, generators, build tools, Go tests or external
status-bar jobs.

## Isolated smoke test

Run this from the unpacked repository directory. It does not touch the main
server. Choose an unused socket name if `mool-theme-test` already exists.

```sh
tmux -L mool-theme-test -f /dev/null new-session -d -s test
tmux -L mool-theme-test source-file "$PWD/mool-gruvbox.conf"
tmux -L mool-theme-test show-options -g status-left
tmux -L mool-theme-test attach -t test
```

Check the layout, colour rendering and the prefix indicator by pressing
Ctrl+b, then Esc. Detach with Ctrl+b d, then remove the test server:

```sh
tmux -L mool-theme-test kill-server
```

## License

The WTFPL v2 notice from the upstream archive's README is retained verbatim
in LICENSE, including Jim Myhrberg's copyright notice.
