" Smali (Dalvik bytecode) syntax
" No tree-sitter parser and no syntax file ship with Neovim.
if exists("b:current_syntax")
  finish
endif

syn case match
syn sync fromstart

syn match smaliComment "#.*$" contains=smaliTodo
syn keyword smaliTodo TODO FIXME XXX contained

syn match smaliDirective "^\s*\.\%(class\|super\|source\|implements\|annotation\|end\|field\|method\|registers\|locals\|param\|prologue\|epilogue\|line\|local\|restart\|catch\|catchall\|packed-switch\|sparse-switch\|array-data\|enum\)\>"

syn keyword smaliModifier public private protected static final synchronized native abstract volatile transient synthetic constructor declared-synchronized bridge varargs strictfp interface enum annotation

syn keyword smaliType void boolean byte char short int long float double
syn match smaliType "L\%(\w\|[\/$]\)\+;"

syn match smaliLabel "^\s*:\w\+"

syn match smaliRegister "\<[vp]\d\+\>"
syn match smaliNumber "-\=\<0x[0-9a-fA-F]\+\>"
syn match smaliNumber "-\=\<\d\+\>"
syn match smaliNumber "-\=\<0x[0-9a-fA-F]\+\>L\>"
syn match smaliNumber "-\=\<\d\+L\>"
syn match smaliString /"[^"\\]*\%(\\.[^"\\]*\)*"/
syn match smaliChar /'\%([^'\\]\|\\.\)'/

" Everything at the start of a statement that is not a directive or label is an opcode.
syn match smaliOpcode "^\s*\zs[a-z][a-z0-9/_-]*"

hi def link smaliComment Comment
hi def link smaliTodo Todo
hi def link smaliDirective PreProc
hi def link smaliModifier StorageClass
hi def link smaliType Type
hi def link smaliLabel Label
hi def link smaliRegister Identifier
hi def link smaliNumber Number
hi def link smaliString String
hi def link smaliChar Character
hi def link smaliOpcode Keyword

let b:current_syntax = "smali"
