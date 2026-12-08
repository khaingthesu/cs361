(* Natural number datatype *)

datatype Nat = Zero | Suc of Nat;

(* Addition *)

fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);

plus (Suc(Zero)) (Suc(Zero));

(* Multiplication *)

fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

times (Suc(Zero)) (Suc(Zero));

(* Convert Nat to int *)

fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;

natint(Suc(Suc(Suc(Zero))));

(* Convert int to Nat *)

fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));

intnat(3);
