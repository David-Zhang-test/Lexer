(*define tokens*)

type token =
  (*keywords*)
  | K_INT
  | K_VOID
  | K_IF
  | K_ELSE
  | K_WHILE
  | K_BREAK
  | K_CONTINUE
  | K_RETURN

  | IDENTIFIER of string
  | NUMBER of int
  (*operations*)
  | OP_PLUS
  | OP_MINUS
  | OP_MUL
  | OP_DIV
  | OP_MOD
  | OP_ASSIGN
  | OP_EQ
  | OP_NE
  | OP_LT
  | OP_GT
  | OP_LE
  | OP_GE
  | OP_NOT
  | OP_AND
  | OP_OR

  (*separators*)
  | PAREN_L
  | PAREN_R
  | BRACE_L
  | BRACE_R
  | SEMICOLON
  | COMMA

  | EOF




(* to output*)
let token_type token =
  match token with
  | K_INT -> "'int'"
  | K_VOID -> "'void'"
  | K_IF -> "'if'"
  | K_ELSE -> "'else'"
  | K_WHILE -> "'while'"
  | K_BREAK -> "'break'"
  | K_CONTINUE -> "'continue'"
  | K_RETURN -> "'return'"
  | IDENTIFIER _ -> "Ident"
  | NUMBER _ -> "IntConst"
  | OP_PLUS -> "'+'"
  | OP_MINUS -> "'-'"
  | OP_MUL -> "'*'"
  | OP_DIV -> "'/'"
  | OP_MOD -> "'%'"
  | OP_ASSIGN -> "'='"
  | OP_EQ -> "'=='"
  | OP_NE -> "'!='"
  | OP_LT -> "'<'"
  | OP_GT -> "'>'"
  | OP_LE -> "'<='"
  | OP_GE -> "'>='"
  | OP_NOT -> "'!'"
  | OP_AND -> "'&&'"
  | OP_OR -> "'||'"
  | PAREN_L -> "'('"
  | PAREN_R -> "')'"
  | BRACE_L -> "'{'"
  | BRACE_R -> "'}'"
  | SEMICOLON -> "';'"
  | COMMA -> "','"
  | EOF -> "'EOF'"

(* 提取 Token 的原始文本内容 *)
let token_content token =
  match token with
  | K_INT -> "int"
  | K_VOID -> "void"
  | K_IF -> "if"
  | K_ELSE -> "else"
  | K_WHILE -> "while"
  | K_BREAK -> "break"
  | K_CONTINUE -> "continue"
  | K_RETURN -> "return"
  | IDENTIFIER s -> s
  | NUMBER n -> string_of_int n
  | OP_PLUS -> "+"
  | OP_MINUS -> "-"
  | OP_MUL -> "*"
  | OP_DIV -> "/"
  | OP_MOD -> "%"
  | OP_ASSIGN -> "="
  | OP_EQ -> "=="
  | OP_NE -> "!="
  | OP_LT -> "<"
  | OP_GT -> ">"
  | OP_LE -> "<="
  | OP_GE -> ">="
  | OP_NOT -> "!"
  | OP_AND -> "&&"
  | OP_OR -> "||"
  | PAREN_L -> "("
  | PAREN_R -> ")"
  | BRACE_L -> "{"
  | BRACE_R -> "}"
  | SEMICOLON -> ";"
  | COMMA -> ","
  | EOF -> ""



