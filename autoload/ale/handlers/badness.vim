" Author: Johan Larsson <johan@jolars.co>
" Description: A language server, formatter, and linter for LaTeX and BibTeX

call ale#Set('tex_badness_executable', 'badness')

function! ale#handlers#badness#GetProjectRoot(buffer) abort
    let l:config = ale#path#FindNearestFile(a:buffer, 'badness.toml')

    return !empty(l:config) ? fnamemodify(l:config, ':h') : ''
endfunction

function! ale#handlers#badness#Define(filetype) abort
    call ale#linter#Define(a:filetype, {
    \   'name': 'badness',
    \   'lsp': 'stdio',
    \   'executable': {b -> ale#Var(b, 'tex_badness_executable')},
    \   'command': '%e lsp',
    \   'project_root': function('ale#handlers#badness#GetProjectRoot'),
    \})
endfunction
