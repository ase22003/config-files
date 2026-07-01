" All system-wide defaults are set in $VIMRUNTIME/debian.vim and sourced by
" the call to :runtime you can find below.  If you wish to change any of those
" settings, you should do it in this file (/etc/vim/vimrc), since debian.vim
" will be overwritten everytime an upgrade of the vim packages is performed.
" It is recommended to make changes after sourcing debian.vim since it alters
" the value of the 'compatible' option.

runtime! debian.vim

" Vim will load $VIMRUNTIME/defaults.vim if the user does not have a vimrc.
" This happens after /etc/vim/vimrc(.local) are loaded, so it will override
" any settings in these files.
" If you don't want that to happen, uncomment the below line to prevent
" defaults.vim from being loaded.
" let g:skip_defaults_vim = 1

" Uncomment the next line to make Vim more Vi-compatible
" NOTE: debian.vim sets 'nocompatible'.  Setting 'compatible' changes numerous
" options, so any other options should be set AFTER setting 'compatible'.
"set compatible

" Vim5 and later versions support syntax highlighting. Uncommenting the next
" line enables syntax highlighting by default.
if has("syntax")
  syntax on
endif

" If using a dark background within the editing area and syntax highlighting
" turn on this option as well
set background=dark

" Uncomment the following to have Vim jump to the last position when
" reopening a file
au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Uncomment the following to have Vim load indentation rules and plugins
" according to the detected filetype.
"filetype plugin indent on

" The following are commented out as they cause vim to behave a lot
" differently from regular Vi. They are highly recommended though.
set showcmd		" Show (partial) command in status line.
set showmatch		" Show matching brackets.
set ignorecase		" Do case insensitive matching
set smartcase		" Do smart case matching
set incsearch		" Incremental search
set autowrite		" Automatically save before commands like :next and :make
"set hidden		" Hide buffers when they are abandoned
set mouse=a		" Enable mouse usage (all modes)

" Source a global configuration file if available
if filereadable("/etc/vim/vimrc.local")
  source /etc/vim/vimrc.local
endif

set number

colorscheme default
"colorscheme paper

set foldenable
set foldmethod=marker
"set foldmethod=syntax

set relativenumber

"set verbose=9

set scrolloff=100

inoremap kj <Esc>

"inoremap bb begin
"inoremap ee end

set backspace=indent,eol,start

" Use a block cursor in all modes
let &t_SI = "\e[2 q"  " Insert mode
let &t_SR = "\e[2 q"  " Replace mode
let &t_EI = "\e[2 q"  " Normal mode

set linebreak

set autoindent
set noexpandtab
set tabstop=4
set shiftwidth=4

set timeoutlen=3000

set list
"set listchars=tab:\|-,trail:~,extends:>,precedes:<
"set listchars=tab:▒░,trail:~,extends:>,precedes:<
"set listchars=tab:▶🭹,trail:~,extends:>,precedes:<
set listchars=tab:❭🭹,trail:~,extends:>,precedes:<
"set listchars=tab:\ \ ➢,trail:~,extends:>,precedes:<
"set listchars=tab:➛\ ,trail:~,extends:>,precedes:<
"set listchars=tab:├┈,trail:~,extends:>,precedes:<
"set listchars=tab:┆\ ,trail:~,extends:>,precedes:<
"set listchars=tab:+-,trail:~,extends:>,precedes:<
"set listchars=tab:┼┈,trail:~,extends:>,precedes:<

"=== LATEX ===
inoremap <C-j> \
inoremap <C-h> {}<Left>
"inoremap <C-h><Return> {<Return><Tab><Return>}<Left><Up><Right>
inoremap (     ()<Left>
inoremap <C-l> }
inoremap <C-k> \(\)<Left><Left>
inoremap öö \left(
inoremap ää \right)
inoremap -set \left\{\,\middle\|\,x\right\}<Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left><Left>

inoremap -times ×
inoremap -forall ∀
inoremap -frl ∀
inoremap -exists ∃
inoremap -exs ∃
inoremap -vdash ⊢
inoremap -vDash ⊨
inoremap -neg ¬
inoremap -wedge ∧
inoremap -vee ∨
inoremap -cup ∪
inoremap -cap ∩
inoremap -sum ∑
inoremap -prod ∏
inoremap -coprod ∐
inoremap -int ∫
inoremap -iint ∬
inoremap -bigodot ⨀
inoremap -bigcirc ○
inoremap -in ∈
inoremap -ni ∋
inoremap -notin ∉
inoremap -div ÷
inoremap -to →
inoremap -To ⇒
inoremap -iff ⇔
inoremap -neq ≠
inoremap -leq ≤
inoremap -geq ≥
inoremap -approx ≈
inoremap -circ ∘
inoremap -pi π
inoremap -Pi Π
inoremap -alpha α
inoremap -beta β
inoremap -Gamma Γ
inoremap -gamma γ
inoremap -Delta Δ
inoremap -delta δ
inoremap -Epsilon Ε
inoremap -varepsilon ε
inoremap -epsilon ϵ
inoremap -zeta ζ
inoremap -mu η
inoremap -Theta Θ
inoremap -theta θ
inoremap -vartheta ϑ
inoremap -iota ι
inoremap -kappa κ
inoremap -varkappa ϰ
inoremap -Lambda Λ
inoremap -lambda λ
inoremap -mu μ
inoremap -Xi Ξ
inoremap -xi ξ
inoremap -rho ρ
inoremap -Sigma Σ
inoremap -sigma σ
inoremap -varsigma ς
inoremap -tau τ
inoremap -upsilon υ
inoremap -koppa ϟ
inoremap -Koppa Ϟ
inoremap -eta η
inoremap -omicron ο
inoremap -chi χ
inoremap -Phi Φ
inoremap -phi φ
inoremap -Psi Ψ
inoremap -psi ψ
inoremap -Omega Ω
inoremap -omega ω

inoremap x7 {
inoremap x8 [
inoremap x9 ]
inoremap x0 }
inoremap x+ \

"===== Julia =====

"inoremap ee <Backspace>end<Return>
