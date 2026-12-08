(* Double *)

fun double(x) = 2*x;

double(222);

(* Maximum of three integers *)

fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);

max(3,2,2);
