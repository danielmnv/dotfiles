import { View, div } from "gpui-kit";
import { v_flex, h_flex, InputState, Input } from "gpui-base";
import { closeOverlay, focused, keys, nextCommand, openOverlay, panes, props, run, theme } from "herdr";

const BINDINGS = [
  ["c", "New tab", "tab.new"],
  [",", "Rename tab", "tab.rename"],
  ["p", "Previous tab", "tab.prev"],
  ["n", "Next tab", "tab.next"],
  ["N", "New space", "space.new"],
  ["W", "Rename space", "space.rename"],
  ["D", "Close space", "space.close", { confirmed: true }, true],
  ["G", "New worktree", "worktree.new"],
  ["|", "Split right", "pane.split", { direction: "right" }],
  ["-", "Split down", "pane.split", { direction: "down" }],
  ["w", "Go to picker", "mod.open", { name: "picker" }],
  ["g", "Go to picker", "mod.open", { name: "picker" }],
  ["o", "Workspace picker", "mod.open", { name: "picker" }],
  ["j", "Focus left", "pane.go", { direction: "left" }],
  ["k", "Focus down", "pane.go", { direction: "down" }],
  ["i", "Focus up", "pane.go", { direction: "up" }],
  ["l", "Focus right", "pane.go", { direction: "right" }],
  ["H", "Resize left", "pane.resize", { direction: "left" }],
  ["J", "Resize down", "pane.resize", { direction: "down" }],
  ["K", "Resize up", "pane.resize", { direction: "up" }],
  ["L", "Resize right", "pane.resize", { direction: "right" }],
  ["m", "Zoom pane", "pane.zoom"],
  ["Tab", "Next pane", "pane.cycle", { by: 1 }],
  ["Shift+Tab", "Previous pane", "pane.cycle", { by: -1 }],
  ["e", "Select scrollback", "scrollback.select"],
  ["b", "Toggle sidebar", "layout.toggle", { id: "sidebar" }],
  ["x", "Close pane", "pane.close", {}, true],
  ["X", "Close tab", "tab.close", { confirmed: true }, true],
  ["P", "Rename pane", "pane.rename"],
  ["d", "Hide Herdr", "app.hide"],
  ["r", "Config reloads live", null],
  ["?", "Search keybindings", "help.open"],
  ["s", "Settings", "app.settings"],
  ...Array.from({ length: 9 }, (_, i) => [String(i + 1), `Tab ${i + 1}`, "tab.select", { index: i + 1 }]),
];

const COPY_KEYS = [
  ["j / k / i / l", "Move selection"],
  ["Arrows", "Move selection"],
  ["PgUp / PgDn", "Move by page"],
  ["Home / End", "Move to line edge"],
  ["y / Enter", "Copy selection"],
  ["Esc", "Cancel selection"],
];

function cyclePane(by) {
  const current = focused();
  if (!current?.tab) return;
  const inTab = panes().filter((pane) => pane.tab === current.tab);
  if (inTab.length < 2) return;
  const index = inTab.findIndex((pane) => pane.pane === current.pane);
  run("pane.focus", { pane: inTab[(index + by + inTab.length) % inTab.length].pane });
}

function targetArgs(command, args, current) {
  if (command === "pane.close") return { ...args, pane: current?.pane };
  if (command === "tab.close" || command === "space.close") return { ...args, id: command === "tab.close" ? current?.tab : current?.space };
  return args;
}

function prefixChord(key) {
  if (/^[A-Z]$/.test(key)) return `prefix+shift+${key.toLowerCase()}`;
  if (key === "Shift+Tab") return "prefix+shift+tab";
  return `prefix+${key.toLowerCase()}`;
}

export default class TmuxPrefix extends View {
  init(_props, cx) {
    this.mode = props()?.mode ?? "prefix";
    this.handle = cx.focus_handle();
    this.handle.focus();
    if (this.mode === "help") {
      this.filter = "";
      this.input = InputState.new({ placeholder: "Search keys or actions…" });
      this.input.on("change", (_e, cx) => { this.filter = this.input.value(); cx.notify(); });
      this.input.focus();
      cx.timer.after(100, () => this.input.focus());
    }
    if (this.mode === "copy") run("terminal.select", { terminal: props().terminal, at: "cursor" });
    if (this.mode === "prefix") cx.spawn(async (cx) => {
      for (;;) {
        await nextCommand();
        this.sendPrefix(cx);
      }
    });
  }

  dismiss() {
    closeOverlay(props().overlay);
  }

  sendPrefix() {
    const terminal = focused()?.terminal;
    this.dismiss();
    if (terminal) run("terminal.send_key", { terminal, keys: "ctrl-a" });
  }

  copyKey(key) {
    const terminal = props().terminal;
    const direction = {
      j: "left", k: "down", i: "up", l: "right",
      left: "left", down: "down", up: "up", right: "right",
      pageup: "page_up", pagedown: "page_down", home: "home", end: "end",
    }[key];
    if (direction) return run("terminal.adjust_selection", { terminal, direction });
    if (key === "y" || key === "enter") {
      run("terminal.copy");
      return this.dismiss();
    }
    if (key === "escape") {
      run("terminal.clear_selection", { terminal });
      return this.dismiss();
    }
  }

  key(e, cx) {
    cx.stop_propagation();
    const m = e.modifiers;
    const plain = !m.control && !m.alt && !m.platform;
    const special = ["escape", "enter", "tab", "left", "right", "up", "down", "pageup", "pagedown", "home", "end"].includes(e.key);
    const key = plain ? (special ? e.key : e.key_char ?? (m.shift && e.key.length === 1 ? e.key.toUpperCase() : e.key)) : e.key;

    if (this.mode === "copy") return this.copyKey(key);
    if (this.mode === "confirm") {
      if (e.key === "escape" || (plain && key === "n")) return this.dismiss();
      if (plain && (key === "y" || e.key === "enter")) {
        const { command, args } = props();
        this.dismiss();
        run(command, args);
      }
      return;
    }
    if (e.key === "escape") return this.dismiss();
    if (m.control && e.key === "a") return this.sendPrefix();

    const stroke = plain && e.key === "tab" ? (m.shift ? "Shift+Tab" : "Tab") : key;
    const binding = plain && BINDINGS.find((item) => item[0] === stroke);
    if (!binding) return this.dismiss();
    const [, , command, args = {}, confirm = false] = binding;
    const current = focused();
    this.dismiss();
    if (confirm) {
      openOverlay({ mod: "tmux-prefix", kind: "dialog", width: 420, height: 150,
        props: { mode: "confirm", command, args: targetArgs(command, args, current) } });
    } else if (command === "help.open") {
      openOverlay({ mod: "tmux-prefix", kind: "dialog", width: 640, height: 520, props: { mode: "help" } });
    } else if (command === "scrollback.select") {
      if (current?.terminal) openOverlay({ mod: "tmux-prefix", kind: "popup", at: { x: 20, y: 60 }, width: 300, height: 190,
        props: { mode: "copy", terminal: current.terminal } });
    } else if (command === "pane.cycle") cyclePane(args.by);
    else if (command === "worktree.new") {
      if (current?.space) openOverlay({ mod: "worktree", kind: "dialog", width: 460, height: 280,
        props: { space: current.space, folder: current.cwd, action: "new" } });
    } else if (command) run(command, args);
  }

  helpRows() {
    const prefix = [
      { chord: "prefix+a", label: "Send literal Ctrl+A", action: "terminal.send_key", search: "Ctrl+A, Ctrl+A ctrl-a" },
      ...BINDINGS.map(([key, label, command]) => ({ chord: prefixChord(key), label, action: command ?? "", search: `Ctrl+A, ${key} ctrl-a` })),
    ];
    const seen = new Set();
    const app = keys().filter(({ section, keys: chord, action }) => {
      const id = `${chord}:${action}`;
      if (section === "mod:tmux-prefix" || seen.has(id)) return false;
      seen.add(id);
      return true;
    }).map(({ section, keys: chord, action }) => action === "mod.open:tmux-prefix" && chord === "ctrl-a"
      ? { chord: "prefix", label: "Enter prefix mode", action: section, search: "Ctrl+A ctrl-a" }
      : { chord, label: action.replace(/[._]/g, " "), action: section });
    const query = this.filter.trim().toLowerCase();
    return [...prefix, ...app].filter((row) => !query || `${row.chord} ${row.label} ${row.action} ${row.search ?? ""}`.toLowerCase().includes(query));
  }

  renderHelp() {
    const t = theme();
    const rows = this.helpRows();
    return v_flex().id("tmux-prefix-help").track_focus(this.handle).size_full().min_h(0)
      .on_key_down((e, cx) => { if (e.key === "escape") { cx.stop_propagation(); this.dismiss(); } })
      .p(18).gap(12).bg(t.popover).text_color(t.foreground).text_size(12)
      .child(h_flex().justify_between().child(div().font_semibold().text_size(15).child("Keybindings"))
        .child(div().text_color(t.muted).child("Esc close")))
      .child(Input.new(this.input).h(36).flex_none().px(10).rounded(8).border_1().border_color(t.accent).bg(t.background))
      .child(v_flex().flex_1().min_h(0).overflow_y_scrollbar().children(rows.map((row) =>
        h_flex().h(28).flex_none().items_center().gap(12)
          .child(div().w(140).text_color(t.accent).child(row.chord))
          .child(div().flex_1().child(row.label))
          .child(div().w(110).text_color(t.dim).child(row.action)))));
  }

  render() {
    if (this.mode === "prefix") return div().id("tmux-prefix-catcher").size_full().track_focus(this.handle)
      .on_key_down((e, cx) => this.key(e, cx));
    if (this.mode === "help") return this.renderHelp();

    const t = theme();
    const copy = this.mode === "copy";
    const rows = copy ? COPY_KEYS : [["y / Enter", "Confirm"], ["n / Esc", "Cancel"]];
    const subject = { "space.close": "space", "tab.close": "tab", "pane.close": "pane" }[props()?.command] ?? "item";
    return v_flex().id("tmux-prefix-dialog").track_focus(this.handle).size_full()
      .on_key_down((e, cx) => this.key(e, cx))
      .p(14).gap(10).bg(t.popover).text_color(t.foreground).text_size(12)
      .child(h_flex().justify_between().child(div().font_semibold().child(copy ? "Scrollback selection" : `Close ${subject}?`))
        .child(div().text_color(t.muted).child(copy ? "y copy · Esc cancel" : "y confirm · n cancel")))
      .child(v_flex().min_h(0).overflow_y_scrollbar().children(rows.map(([key, label]) =>
        h_flex().h(21).flex_none().items_center().gap(10)
          .child(div().w(copy ? 110 : 80).text_color(t.accent).child(key))
          .child(div().child(label)))));
  }
}
