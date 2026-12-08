(* Exponent function *)

fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);

(* Curried exponent function *)

(* Parentheses added to correct slide 43 *)

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

exp(2,3);

exp1 2 3;

(* Partially instantiated functions *)

val power3 = exp1 3;

val power10 = exp1 10;

power3 2;

power10 3;
