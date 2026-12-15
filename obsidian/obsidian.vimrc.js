// Loaded by obsidian.vimrc via `jsfile`. Requires Vimrc Support's
// "Support JS commands" setting.
//
// LazyVim-style j/k: with no count, move by wrapped (display) line like gj/gk;
// with a count (5j), move by real lines so relative line numbers line up.
// Operator-pending (dj, yk) keeps the built-in linewise j/k.
function setupSmartLines() {
  const Vim = window.CodeMirrorAdapter && window.CodeMirrorAdapter.Vim;
  if (!Vim) return;

  // CM-vim calls motions as methods of its motion table, so `this` is that
  // table and the built-in moveByLines / moveByDisplayLines are reachable.
  Vim.defineMotion("smartLines", function (cm, head, args, vim, inputState) {
    const motions = this;
    // The built-ins keep the cursor column across vertical moves only if the
    // previous motion was one of them, so report the one we last delegated to.
    if (vim.lastMotion === motions.smartLines) vim.lastMotion = vim.smartLinesLast;
    const counted = args.repeatIsExplicit === true;
    const inner = counted ? motions.moveByLines : motions.moveByDisplayLines;
    vim.smartLinesLast = inner;
    const innerArgs = Object.assign({}, args, { repeat: counted ? args.repeat : 1 });
    return inner.call(motions, cm, head, innerArgs, vim, inputState);
  });

  // explicitRepeat makes CM-vim set repeatIsExplicit when a count was typed.
  for (const context of ["normal", "visual"]) {
    Vim.mapCommand("j", "motion", "smartLines", { forward: true, explicitRepeat: true }, { context });
    Vim.mapCommand("k", "motion", "smartLines", { forward: false, explicitRepeat: true }, { context });
  }
}
