(* Incorrect function argument type *)

fun double(x) = 2*x;

(* double(2.0); *)

(* Invalid tuple access *)

val t3 = (7,8.0,"nine");

(* #4(t3); *)

(* Mixed list element types *)

(* [1,[2]]; *)

(* Empty list exceptions *)

(* hd[]; *)
(* tl[]; *)

(* Invalid cons operation *)

(* [1]::[2,3]; *)

(* Real numbers are not equality types *)

(* 1.2 = 1.2; *)

(* Equality-based reverse cannot accept reals *)

fun reverse(L) =
    if L=nil then nil
    else reverse(tl(L)) @ [hd(L)];

(* reverse[1.2,2.3]; *)
