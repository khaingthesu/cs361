(* Reverse using pattern matching *)

fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];

reverse[1,2,3];

(* Factorial using pattern matching *)

fun fact(0) = 1
  | fact(n) = n*fact(n-1);

fact(5);

(* Reverse without equality restriction *)

(* Corrected recursive call from slide 40 *)

fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];

reverse1[1.2,2.3,3.4];
