# Herdr keymap

Canonical prefix workflow shared by TUI `herdr` and desktop `herdr-app`.

- TUI config: `herdr/config.toml`
- Desktop config: `herdr-app/keys.json` + `mods/tmux-prefix/` (prefix mode)
- Prefix: `ctrl+a`
- Herdr app's `keys.json` spells modifier chords with hyphens, so this prefix is `ctrl-a` in that file.

## Shared bindings

| Key | Action | TUI `herdr` | Desktop `herdr-app` |
|---|---|---|---|
| `prefix` | Enter prefix mode | `prefix = "ctrl+a"` | `global` and `terminal` `ctrl-a` open `tmux-prefix` |
| `prefix+a` | Send literal prefix | `ctrl+a` twice | `mod` `ctrl-a` sends literal `ctrl+a` with `terminal.send_key` |
| `prefix+c` | New tab | `new_tab` | `tab.new` |
| `prefix+shift+n` | New workspace / space | `new_workspace` default | `space.new` |
| `prefix+shift+w` | Rename workspace / space | `rename_workspace` default | `space.rename` |
| `prefix+shift+d` | Close workspace / space (confirm) | `close_workspace` default | Confirm y/n, then `space.close` |
| `prefix+shift+g` | New worktree | `new_worktree` default | Shipped `worktree` dialog for the current space |
| `prefix+comma` | Rename tab | `rename_tab` | `tab.rename` |
| `prefix+p` / `prefix+n` | Previous / next tab | `previous_tab` / `next_tab` | `tab.prev` / `tab.next` |
| `prefix+1..9` | Select tab | `switch_tab` default | `tab.select` |
| `prefix+shift+x` | Close tab (confirm) | `close_tab` default | Confirm y/n, then `tab.close` |
| `prefix+|` | Split right | `split_vertical` | `pane.split:right` |
| `prefix+-` | Split down | `split_horizontal` | `pane.split:down` |
| `prefix+w` / `prefix+g` | Go to picker | `goto` | `mod.open:picker` |
| `prefix+o` | Workspace picker | `workspace_picker` | `mod.open:picker` (combined picker) |
| `prefix+j/k/i/l` | Focus left/down/up/right | `focus_pane_*` | `pane.go`; prefix mode ends immediately |
| `prefix+shift+h/j/k/l` | Resize left/down/up/right | `resize_pane_*` | `pane.resize`; prefix mode ends immediately |
| `prefix+m` | Zoom pane | `zoom` | `pane.zoom` |
| `prefix+tab` / `prefix+shift+tab` | Cycle panes | `cycle_pane_next` / `cycle_pane_previous` defaults | `pane.focus` in tab order; prefix mode ends immediately |
| `prefix+e` | Edit / select scrollback | `edit_scrollback` default | Keyboard selection mode: `j/k/i/l`, arrows, PgUp/PgDn, Home/End; y/Enter copies, Esc cancels |
| `prefix+b` | Toggle sidebar | `toggle_sidebar` default | `layout.toggle:sidebar` |
| `prefix+x` | Close pane (confirm) | `close_pane` default | Confirm y/n, then `pane.close` |
| `prefix+shift+p` | Rename pane | `rename_pane` default | `pane.rename` |
| `prefix+d` | Detach / hide window | `detach` | `app.hide` (terminals keep running) |
| `prefix+?` | Search keybindings | `help` default | Search prefix actions and desktop app bindings |
| `prefix+s` | Settings | `settings` default | `app.settings` |
| `prefix+r` | Reload config | `reload_config` | No-op: desktop configs reload live |

## Deliberate differences

- `prefix+r`: TUI reloads `config.toml`; desktop app reloads `keys.json` live and has no reload command. It ends prefix mode.
- The desktop prefix catcher is visually hidden and closes after one action. Navigation and resize require `ctrl+a` again for another step.
- Searchable help displays prefix chords as `prefix+key`; searches for `Ctrl+A` still find them.
- `prefix+o`: TUI has a separate workspace picker; desktop picker lists tabs and spaces together.
- Direct navigate-mode `j/k/i/l` (TUI `navigate_pane_*`) is not bound on desktop. Plain letters cannot be global bindings without stealing terminal typing; use `prefix+j/k/i/l` instead.
- Desktop keeps native macOS/app keys that do not duplicate the multiplexer workflow: `cmd-q/h/m`, `cmd-c/v/a/f`, terminal editing keys, app zoom, settings, palette/help, layout/agent navigation.
- The sidebar toggle moved from `cmd-b` to `prefix+b`.
- Multiplexer defaults that duplicated TUI actions (`cmd-t/w/d`, `cmd-shift-w/d`, `cmd-shift-enter`, `cmd-alt-arrows`, `cmd-1..9`, `ctrl-1..9`, `ctrl-tab`, tab/space cycling, `f2`) are removed from desktop `keys.json`.

## Mod source

`mods/tmux-prefix/` is adapted from [herdrdev/tmux-prefix](https://herdr.dev/mods/herdrdev/tmux-prefix/) for this keymap. It uses Herdr commands to send a literal prefix and control panes; it does not fetch URLs or read files outside the mod.
