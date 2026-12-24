# Claude Minimal

A quiet Herdr window for running Claude Code: a sidebar with only spaces, agents
and your usage limits, a tab bar with round window buttons, and a bottom bar
showing what the focused session runs on.

## What you see

- **Sidebar**, left, 268px, `chrome` background: Spaces and Agents share the
  height equally (each at least 90px), then a 132px usage card with two bars,
  the current 5-hour session and the current week, each with its reset time.
- **Tab bar**, 42px: tabs on the left; `+`, Files, Changes and three window
  buttons on the right. The window buttons are 24px round chips, 8px apart, on
  `hover`, with 14px `dim` icons.
- **Panes**, inside 8px of padding: 30px header on top, radius 10, 1px `border`
  outline that turns `accent` on the focused pane, 8px between splits.
- **Side panel**, right, 368px (280 to 900), hidden at first: Files or Changes.
- **Bottom bar**, 28px: Herdr's status on the left; in the right 360px the
  focused session's model, effort, context bar, percentage, tokens and cost.

Colors are theme names, so the layout follows the person's theme.

## How it behaves

- Agent statuses (working, blocked, done, idle) look as they do in the shipped
  `agents`, `tabs` and `pane` mods; this layout doesn't change them.
- Files and Changes open the side panel; clicking the active one hides it.
- Window buttons turn `selected` with a `foreground` icon on hover. The middle
  one shows a restore icon while the window is maximized. They appear only when
  `window().buttons` is true.
- The usage bars turn orange from 75% and red from 90%.
- The context bar is empty unless the focused pane runs Claude Code.

## Built from

- `layouts/claude-minimal.json`, a clone of `main` from Herdr 0.1.18: `root` row >
  `sidebar` (`sidebar-lists` > `spaces`, `agents`; `claude-usage`) and `work`
  (`tabs`, `work-body` > `main`, `panel`; `status-row` > `status`,
  `claude-context`). The sidebar's header and footer blocks are removed.
- `mods/tabs-usage`: the shipped `tabs` mod from 0.1.21 with different window
  buttons. Icons are the shipped `terminals-bar` ones, copied as `tm-win-*.svg`.
  Runs `window.minimize`, `window.maximize` and `window.close`.
- Shipped mods: `spaces`, `agents`, `pane`, `files`, `changes`,
  `workspace-status`, `new-menu`.
- Not in this folder, from https://github.com/HenriBeck/herdr-plugins at commit
  `69f0858`: the mods `claude-usage` and `claude-context` (used without props, as
  a bottom bar), and the Claude Code plugins `herdr-claude-usage` and
  `herdr-claude-context`. The plugins write `~/.cache/herdr-claude-usage.json`
  and `~/.cache/herdr-claude-context/<terminal>.json` after each turn; the mods
  read them.
- `keys.json` is a template, not ready to merge: replace `@HOME@` and
  `@CLAUDE_DIR@` with absolute paths, or run `./install.sh --keys`.

## Watch out

- Without Henri Beck's two mods, the usage card and context bar have nothing to
  draw. Without the two Claude Code plugins they have no data. Sessions that were
  already open need `/reload-plugins`.
- Change a copy of `tabs`, not `tabs` itself: Herdr restores shipped mods on start.
- The layout is a clone, so later changes to Herdr's `main` don't reach it.
- Removing the sidebar footer also removes the dot that announces app updates.
- `ctrl-t` and `ctrl-n` stop reaching terminal programs once bound. Ask first.
- Built on Linux; macOS and Windows are untested.

## Done when

- `herdr-app check` passes for `tabs-usage`, `claude-usage` and `claude-context`.
- `herdr-app status` shows `"layout": "claude-minimal"` and no errors.
- The sidebar starts with Spaces and ends with the usage card.
- After one Claude Code turn, the card and the bottom bar show numbers.
- The three window buttons are round, and the middle one changes when maximized.
