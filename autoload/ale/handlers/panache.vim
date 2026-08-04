" Author: Johan Larsson <johan@jolars.co>
" Description: A language server, formatter, and linter for Markdown, Quarto,
"   and R Markdown

call ale#Set('markdown_panache_executable', 'panache')

function! ale#handlers#panache#GetProjectRoot(buffer) abort
    for l:name in ['.panache.toml', 'panache.toml']
        let l:config = ale#path#FindNearestFile(a:buffer, l:name)

        if !empty(l:config)
            return fnamemodify(l:config, ':h')
        endif
    endfor

    return ''
endfunction

function! ale#handlers#panache#Define(filetype) abort
    call ale#linter#Define(a:filetype, {
    \   'name': 'panache',
    \   'lsp': 'stdio',
    \   'executable': {b -> ale#Var(b, 'markdown_panache_executable')},
    \   'command': '%e lsp',
    \   'project_root': function('ale#handlers#panache#GetProjectRoot'),
    \})
endfunction
