" Author: Johan Larsson <johan@jolars.co>
" Description: A language server, formatter, and linter for R

call ale#Set('r_arity_executable', 'arity')

function! ale_linters#r#arity#GetProjectRoot(buffer) abort
    let l:config = ale#path#FindNearestFile(a:buffer, 'arity.toml')

    return !empty(l:config) ? fnamemodify(l:config, ':h') : ''
endfunction

call ale#linter#Define('r', {
\   'name': 'arity',
\   'lsp': 'stdio',
\   'executable': {b -> ale#Var(b, 'r_arity_executable')},
\   'command': '%e lsp',
\   'project_root': function('ale_linters#r#arity#GetProjectRoot'),
\})
