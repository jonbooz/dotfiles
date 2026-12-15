" Obsidian vimrc, loaded by the "Vimrc Support" community plugin.
" Mirrors nvim/lua/config/keymaps.lua + LazyVim defaults where Obsidian allows.
" Only mappings, `exmap`, and `set clipboard` work here: no Lua, functions, or
" autocmds. List command IDs with `:obcommand` and check the dev console
" (Cmd+Opt+I). Reload the plugin or restart Obsidian after editing.
"
" Leader is ',' to match nvim. CM-vim has no mapleader, so it's written out.
" CM-vim runs a built-in one-key command before waiting for a longer user
" mapping, so the built-in ',' (repeat f/t backward) must be removed or every
" ',xx' map fires ',' immediately. Same as nvim, where ',' is the leader.
unmap ,

set clipboard=unnamed

" ---- Custom maps (from nvim/lua/config/keymaps.lua) ----
nmap Y y$
vmap < <gv
vmap > >gv
" j/k like LazyVim: no count moves by wrapped line (gj/gk), a count (5j)
" moves real lines to match relative numbers. Defined in .obsidian.vimrc.js
" (needs Vimrc Support's "Support JS commands" setting).
jsfile .obsidian.vimrc.js {setupSmartLines()}
" noremap so J/K reach the built-in H/L, not the tab maps below
nnoremap J H
nnoremap K L
nmap ,V V`]
vmap ,c "*y
imap <C-u> <Esc>mzgUiw`za
" <C-e> (end of line in insert) is already a CodeMirror default on macOS

" ---- Windowing (LazyVim-style + ,vs / ,hs) ----
exmap vsplit  obcommand workspace:split-vertical
exmap hsplit  obcommand workspace:split-horizontal
exmap wclose  obcommand workspace:close
exmap wonly   obcommand workspace:close-others
exmap focusL  obcommand editor:focus-left
exmap focusR  obcommand editor:focus-right
exmap focusU  obcommand editor:focus-top
exmap focusD  obcommand editor:focus-bottom
exmap tabnext obcommand workspace:next-tab
exmap tabprev obcommand workspace:previous-tab

" :q / :wq close the tab (Obsidian autosaves; :w is built in)
exmap q  obcommand workspace:close
exmap wq obcommand workspace:close

nmap ,vs :vsplit<CR>
nmap ,hs :hsplit<CR>
nmap ,| :vsplit<CR>
nmap ,- :hsplit<CR>
nmap ,wd :wclose<CR>
nmap <C-w>v :vsplit<CR>
nmap <C-w>s :hsplit<CR>
nmap <C-w>q :wclose<CR>
nmap <C-w>o :wonly<CR>
nmap <C-h> :focusL<CR>
nmap <C-l> :focusR<CR>
nmap <C-k> :focusU<CR>
nmap <C-j> :focusD<CR>
nmap <C-w>h :focusL<CR>
nmap <C-w>l :focusR<CR>
nmap <C-w>k :focusU<CR>
nmap <C-w>j :focusD<CR>
" LazyVim buffer cycling -> Obsidian tabs
nmap H :tabprev<CR>
nmap L :tabnext<CR>
nmap ,bd :wclose<CR>

" ---- Navigation / notes ----
exmap follow   obcommand editor:follow-link
exmap back     obcommand app:go-back
exmap fwd      obcommand app:go-forward
exmap switcher obcommand switcher:open
exmap search   obcommand global-search:open
exmap reveal   obcommand file-explorer:reveal-active-file
nmap gd :follow<CR>
nmap ,p :switcher<CR>
nmap ,/ :search<CR>
nmap ,l :reveal<CR>
" Uncomment to make <C-o>/<C-i> jump between notes instead of within a file
" nmap <C-o> :back<CR>
" nmap <C-i> :fwd<CR>

" ---- Jump to Link plugin (flash-style hints; LazyVim's 's') ----
" If these error with "command not found", run :obcommand and check the dev
" console for the plugin's actual IDs.
exmap jumpanywhere obcommand mrj-jump-to-link:activate-jump-to-anywhere
exmap jumplink     obcommand mrj-jump-to-link:activate-jump-to-link
nmap s :jumpanywhere<CR>
nmap ,jl :jumplink<CR>

" ---- Folding / comments ----
exmap togglefold obcommand editor:toggle-fold
exmap foldall    obcommand editor:fold-all
exmap unfoldall  obcommand editor:unfold-all
exmap comment    obcommand editor:toggle-comments
nmap za :togglefold<CR>
nmap zM :foldall<CR>
nmap zR :unfoldall<CR>
nmap gcc :comment<CR>
vmap gc :comment<CR>

" ---- Surround (visual selection, or word under cursor) ----
" Under ',' because visual 's' is built in and there's no vunmap.
exmap surround_wiki   surround [[ ]]
exmap surround_bold   surround ** **
exmap surround_italic surround _ _
exmap surround_code   surround ` `
vmap ,s[ :surround_wiki<CR>
vmap ,sb :surround_bold<CR>
vmap ,si :surround_italic<CR>
vmap ,s` :surround_code<CR>
