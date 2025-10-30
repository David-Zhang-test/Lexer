type input_stream = {
  mutable buffer : string; 
  mutable position : int;
}

(*read input from stdin*)
let create_stream () = 
  let channel = stdin in
  let length = in_channel_length channel in
  let buffer = really_input_string channel (length) in
  { buffer; position = 0 }

let rec lex stream = 
  skip_whitespace_and_comments stream;
  
  match next stream with
  | None -> Token.EOF 
  | Some '(' -> Token.PAREN_L
  | Some ')' -> Token.PAREN_R
  | Some '{' -> Token.BRACE_L
  | Some '}' -> Token.BRACE_R
  | Some ';' -> Token.SEMICOLON
  | Some ',' -> Token.COMMA
  | Some '*' -> Token.OP_MUL
  | Some '%' -> Token.OP_MOD
  | Some '+' -> Token.OP_PLUS
  | Some '-' -> Token.OP_MINUS
  | Some '/' -> Token.OP_DIV

  (* =, == *)
  | Some '=' ->
      (match peek stream with
       | Some '=' -> pass stream; Token.OP_EQ
       | _ -> Token.OP_ASSIGN)

  (* !, != *)
  | Some '!' ->
      (match peek stream with
       | Some '=' -> pass stream; Token.OP_NE
       | _ -> Token.OP_NOT)

  (* <, <= *)
  | Some '<' ->
      (match peek stream with
       | Some '=' -> pass stream; Token.OP_LE
       | _ -> Token.OP_LT)
  
  (* >, >= *)
  | Some '>' ->
      (match peek stream with
       | Some '=' -> pass stream; Token.OP_GE
       | _ -> Token.OP_GT)
  
  (* &, && *)
  | Some '&' ->
      (match peek stream with
       | Some '&' -> pass stream; Token.OP_AND
       | _ -> failwith "Lexing Error: Single '&' is not valid") 
  
  (* |, || *)
  | Some '|' ->
      (match peek stream with
       | Some '|' -> pass stream; Token.OP_OR
       | _ -> failwith "Lexing Error: Single '|' is not valid") 

  | Some (('A'..'Z' | 'a'..'z' | '_') as first_char) ->
      read_identifier stream first_char

  | Some (('0'..'9') as first_digit) ->
      read_number stream first_digit

  | Some char -> 
      failwith (Printf.sprintf "Lexing Error: Unexpected character '%c'" char)


(*helper functions*)


(*peek next character*)
and peek stream = 
  if stream.position < String.length stream.buffer then
    Some stream.buffer.[stream.position]
  else
    None
(*read next character*)
and next stream = 
  match peek stream with
  | Some char -> 
      stream.position <- stream.position + 1;
      Some char
  | None -> None
(*pass peeked character if needed*)
and pass stream = 
  stream.position <- stream.position + 1;
  ()
(*peek the second character*)
and peekpeek stream =
  if stream.position + 1 < String.length stream.buffer then
    Some stream.buffer.[stream.position + 1]
  else
    None

(*identifier or keyword*)
and read_identifier stream start_char =
  let buffer = Buffer.create 128 in
  Buffer.add_char buffer start_char;

  let rec loop () =
    match peek stream with
    | Some ('A'..'Z' | 'a'..'z' | '0'..'9' | '_') ->
        next stream |> Option.iter (Buffer.add_char buffer);
        loop ()
    | _ -> ()
  in
  loop ();
  
  let ident_str = Buffer.contents buffer in
  match ident_str with
  | "int" -> Token.K_INT
  | "void" -> Token.K_VOID
  | "if" -> Token.K_IF
  | "else" -> Token.K_ELSE
  | "while" -> Token.K_WHILE
  | "break" -> Token.K_BREAK
  | "continue" -> Token.K_CONTINUE
  | "return" -> Token.K_RETURN
  | _ -> Token.IDENTIFIER ident_str

(*numbers*)
and read_number stream start_char =
  let buffer = Buffer.create 128 in
  Buffer.add_char buffer start_char;

  let rec loop () =
    match peek stream with
    | Some ('0'..'9') ->
        next stream |> Option.iter (Buffer.add_char buffer);
        loop ()
    | _ -> ()
  in
  loop ();
  
  let num_str = Buffer.contents buffer in
  let value = int_of_string num_str in
  Token.NUMBER value

and skip_whitespace_and_comments stream =
  let rec skip_loop () = 
    match peek stream with
    | Some (' ' | '\t' | '\n' | '\r') -> 
        pass stream; skip_loop ()
    | Some '/' when peekpeek stream = Some '/' ->
        skip_line_comment stream; skip_loop ()
    | Some '/' when peekpeek stream = Some '*' ->
        skip_block_comment stream; skip_loop ()
    | _ -> ()
  in
  skip_loop ()

and skip_line_comment stream =
  pass stream;
  pass stream;
  
  (*read to the end*)
  let rec loop () =
    match peek stream with
    | Some '\n' | None -> ()
    | _ -> pass stream; loop ()
  in
  loop ()

and skip_block_comment stream =
  pass stream;
  pass stream;
  
  (*read till */ *)
  let rec loop () =
    match next stream with
    | Some '*' ->
        (match peek stream with
         | Some '/' -> pass stream
         | _ -> loop ())
    | None -> failwith "Lexing Error: Unclosed block comment"
    | _ -> loop ()
  in
  loop ()

