(* Higher-order function *)

fun apply(f,L) =
    if L=[] then []
    else f(hd(L))::apply(f,tl(L));

(* Square function *)

fun square(x) = (x:int)*x;

apply(square,[2,3,4]);

(* Double function *)

fun double(x) = 2*x;

apply(double,[1,3,5,7]);

(* Built-in map function *)

map square [2,3,4];

map double [1,3,5,7];
