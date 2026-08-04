" Author: Johan Larsson <johan@jolars.co>
" Description: Format Markdown, Quarto, and R Markdown files with panache.

call ale#Set('markdown_panache_executable', 'panache')
call ale#Set('markdown_panache_options', '')

function! ale#fixers#panache#Fix(buffer) abort
    let l:executable = ale#Var(a:buffer, 'markdown_panache_executable')
    let l:options = ale#Var(a:buffer, 'markdown_panache_options')

    " Pass the buffer's name via --stdin-filename so panache can infer the
    " markdown flavor (.qmd, .Rmd, .md, ...) from the extension.
    return {
    \   'command': ale#Escape(l:executable) . ' format'
    \       . ale#Pad(l:options)
    \       . ' --stdin-filename %s',
    \}
endfunction
