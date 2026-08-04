" Author: Johan Larsson <johan@jolars.co>
" Description: Format R files with arity.

call ale#Set('r_arity_executable', 'arity')
call ale#Set('r_arity_options', '')

function! ale#fixers#arity#Fix(buffer) abort
    let l:executable = ale#Var(a:buffer, 'r_arity_executable')
    let l:options = ale#Var(a:buffer, 'r_arity_options')

    return {
    \   'command': ale#Escape(l:executable) . ' format'
    \       . ale#Pad(l:options),
    \}
endfunction
