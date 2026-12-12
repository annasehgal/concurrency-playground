(* gpt generated version *)
let task name =
  Printf.printf "Hello from %s\n%!" name

let () =
  let d1 = Domain.spawn (fun () -> task "domain 1") in
  let d2 = Domain.spawn (fun () -> task "domain 2") in

  task "main domain";

  Domain.join d1;
  Domain.join d2