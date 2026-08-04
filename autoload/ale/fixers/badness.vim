" Author: Johan Larsson <johan@jolars.co>
" Description: Format LaTeX and BibTeX files with badness.

call ale#Set('tex_badness_executable', 'badness')
call ale#Set('tex_badness_options', '')

function! ale#fixers#badness#Fix(buffer) abort
    let l:executable = ale#Var(a:buffer, 'tex_badness_executable')
    let l:options = ale#Var(a:buffer, 'tex_badness_options')

    " Pass the buffer's name via --stdin-filepath so badness can dispatch the
    " language by extension (.bib -> BibTeX, anything else -> LaTeX).
    return {
    \   'command': ale#Escape(l:executable) . ' format'
    \       . ale#Pad(l:options)
    \       . ' --stdin-filepath %s',
    \}
endfunction
