" nvim's built-in TypeScript grammar only recognises an arrow function when its
" parameter list nests parentheses one level deep (the Sep 2026 backtracking fix,
" vim#21400/#21423). A parameter typed as a function, e.g.
"   (value: boolean | ((v: boolean) => boolean)) => { ... }
" nests two levels; the body is then parsed as an object literal and a template
" string inside it runs to the end of the file. These copies allow two levels.
" Each [^()]* run can't cross a paren, so matching stays linear.
syntax match   typescriptArrowFuncDef          contained /(\_[^()]*\%((\_[^()]*\%((\_[^()]*)\_[^()]*\)*)\_[^()]*\)*)\_s*=>/
  \ contains=typescriptArrowFuncArg,typescriptArrowFunc,@typescriptCallSignature
  \ nextgroup=@typescriptExpression,typescriptBlock
  \ skipwhite skipempty

syntax region  typescriptArrowFuncDef          contained start=/(\_[^()]*\%((\_[^()]*\%((\_[^()]*)\_[^()]*\)*)\_[^()]*\)*):/ matchgroup=typescriptArrowFunc end=/=>/
  \ contains=typescriptArrowFuncArg,typescriptTypeAnnotation,@typescriptCallSignature
  \ nextgroup=@typescriptExpression,typescriptBlock
  \ skipwhite skipempty keepend

" `new`, `typeof`, `delete` and `void` don't say what follows them. At statement
" level anything may, but an object literal only allows property names, so in
"   { req: new Request(`${origin}/api`, {}) }
" `Request(` became a method declaration, its template string was never seen,
" and the closing backtick opened one that ran to the end of the file.
syntax keyword typescriptOperator delete new typeof void nextgroup=@typescriptValue skipwhite skipempty

" More generally: inside an object literal a value is only reached through a chain
" of "what may follow" rules, and many keywords (e.g. the global `Request`, `File`)
" end that chain. Whatever comes next falls back to the object literal, which knew
" only property names. Letting it also take call arguments and template strings
" means a template is still parsed (and closed) when such a chain breaks.
syntax region  typescriptObjectLiteral         matchgroup=typescriptBraces
  \ start=/{/ end=/}/
  \ contains=@typescriptComments,typescriptObjectLabel,typescriptStringProperty,typescriptComputedPropertyName,typescriptObjectAsyncKeyword,typescriptTernary,typescriptCastKeyword,typescriptFuncCallArg,typescriptTemplate
  \ fold contained
