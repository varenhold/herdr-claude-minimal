# herdr-claude-minimal

A pared-down layout for the [Herdr](https://herdr.dev) desktop app, for people
who mostly run Claude Code in it.

- **Sidebar:** only Spaces, Agents and a card with your Claude Code 5-hour and
  weekly usage. No header, search, settings or add-machine buttons.
- **Tab bar:** Herdr's own, with round window buttons like the Terminals layout.
- **Bottom bar:** the focused Claude Code session's model, effort, context and
  estimated cost.
- **Shortcuts (optional):** open a Claude Code tab or a shell tab with one key.

The usage card, the context bar and the two Claude Code plugins behind them are
[Henri Beck's herdr-plugins](https://github.com/HenriBeck/herdr-plugins). The
installer downloads them from that repo.

## Install

You need the Herdr desktop app (started at least once), Claude Code, `git` and
`jq`. Made on Linux with Herdr 0.1.21; not tested on macOS or Windows.

```sh
./install.sh                              # layout, mods and Claude Code plugins
./install.sh --keys --claude-dir ~/code   # the same, plus the shortcuts
```

Restart open Claude Code sessions or run `/reload-plugins` in them, then switch
to the layout with `ctrl-shift-l` or:

```sh
herdr-app do layout.switch '{"name":"claude-minimal"}'
```

The installer keeps any mod or layout you already have under the same name. If
you already have `claude-usage` or `claude-context`, your version is used.

## Shortcuts

Only set with `--keys`, which first backs up your `keys.json`.

| Keys | Opens | Takes the place of |
|---|---|---|
| `ctrl-t`, `ctrl-n` | A tab running `claude` in `--claude-dir` (default `~`) | Terminal programs no longer get these keys: `ctrl-t` is Claude Code's task list, `ctrl-n` is next history entry in most shells |
| `ctrl-shift-t` | A shell tab in `~` | A new tab in the current folder |
| `ctrl-shift-n` | A shell tab in `~` | A new space (still in the palette, `ctrl-shift-p`) |

The buttons this layout hides still have Herdr's default shortcuts:

| Hidden button | Keys |
|---|---|
| Search | `ctrl-shift-k` |
| Toggle sidebar | `ctrl-shift-b` |
| Settings | `ctrl-,` |
| Add machine | `ctrl-shift-p`, then type "machine" |

The dot that announces Herdr updates sits on the Settings button, so you won't
see it here.

## Uninstall

```sh
herdr-app do layout.switch '{"name":"main"}'
rm ~/.config/herdr-app/layouts/claude-minimal.json
rm -r ~/.config/herdr-app/mods/tabs-usage
# Only if nothing else of yours uses them:
rm -r ~/.config/herdr-app/mods/claude-usage ~/.config/herdr-app/mods/claude-context
claude plugin uninstall herdr-claude-usage@herdr-plugins
claude plugin uninstall herdr-claude-context@herdr-plugins
```

For the shortcuts, copy `keys.json.backup-<time>` back over
`~/.config/herdr-app/keys.json`.

## License

[Apache 2.0](LICENSE). The layout and tab bar are modified from files shipped
with Herdr; see [NOTICE](NOTICE).
