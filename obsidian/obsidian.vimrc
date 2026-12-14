" Obsidian vimrc, loaded by the "Vimrc Support" community plugin.
" Mirrors nvim/lua/config/keymaps.lua + LazyVim defaults where Obsidian allows.
" Only mappings, `exmap`, and `set clipboard` work here: no Lua, functions, or
" autocmds. List command IDs with `:obcommand` and check the dev console
" (Cmd+Opt+I). Reload the plugin or restart Obsidian after editing.
"
" Leader is ',' to match nvim. CM-vim has no mapleader, so it's written out.

set clipboard=unnamed

" ---- Custom maps (from nvim/lua/config/keymaps.lua) ----
nmap Y y$
vmap < <gv
vmap > >gv
nmap J H
nmap K L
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

nmap ,vs :vsplit<CR>
nmap ,hs :hsplit<CR>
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
nmap <S-h> :tabprev<CR>
nmap <S-l> :tabnext<CR>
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
exmap surround_wiki   surround [[ ]]
exmap surround_bold   surround ** **
exmap surround_italic surround _ _
exmap surround_code   surround ` `
vmap s[ :surround_wiki<CR>
vmap sb :surround_bold<CR>
vmap si :surround_italic<CR>
vmap s` :surround_code<CR>
