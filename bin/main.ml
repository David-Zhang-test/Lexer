let main () =
  let stream = Lexer.create_stream () in
  let token_index = ref 0 in

  let rec loop () =
    let token = Lexer.lex stream in
    
    match token with
    | Token.EOF -> ()
    | _ -> 
        (* 格式化输出 Token  *)
        let token_type_str = Token.token_type token in
        let token_content_str = Token.token_content token in
        
        Printf.printf "%d:%s:\"%s\"\n" 
          !token_index 
          token_type_str 
          token_content_str;

        token_index := !token_index + 1;
        loop ()
  in
  loop ()

let () = main ()