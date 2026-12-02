(id) @variable
(comment) @comment

; Literals
[
  (null)
  (true)
  (false)
] @constant.builtin
(string) @string
(escape_sequence) @constant.character.escape
(number) @number

; Keywords
"for" @keyword.control
"in" @keyword.operator
"function" @keyword.function
[
  "if"
  "then"
  "else"
] @keyword.control
[
  (local)
  (tailstrict)
  "function"
  "assert"
  "error"
] @keyword
[
  "import"
  "importstr"
] @keyword.import

[
  (dollar)
  (self)
  (super)
] @variable.builtin
((id) @variable.builtin
 (#eq? @variable.builtin "std"))

; Operators
[
  (multiplicative)
  (additive)
  (bitshift)
  (comparison)
  (equality)
  (bitand)
  (bitxor)
  (bitor)
  (and)
  (or)
  (unaryop)
] @operator

; Punctuation
[
  "["
  "]"
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket

[
  "."
  ","
  ";"
  ":"
] @punctuation.delimiter

[
  "::"
  ":::"
] @punctuation.special

(field
  (fieldname) "+" @punctuation.special)

; Properties & Fields
(fieldname (id) @property)
(fieldname (string) @property)
(fieldaccess
  last: (id) @property)

; Functions & Parameters
(field
  function: (fieldname (id) @function))
(field
  function: (fieldname (string) @function))
(param
  identifier: (id) @variable.parameter)

(bind (id) @variable)
(bind function: (id) @function)

; Function calls
(functioncall
  (fieldaccess
    last: (id) @function.call))
(functioncall
  (fieldaccess_super
    (id) @function.call))
(functioncall
  (id) @function.call)
(named_argument
  (id) @variable.parameter)
