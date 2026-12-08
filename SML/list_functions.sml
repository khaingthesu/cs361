(* Concatenation *)

fun concat(x,y) =
    if x=[] then y
    else hd(x)::concat(tl(x),y);

concat([1,2],[3]);
concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);
concat([],[]);

(* Length *)

fun length(L) =
    if L=nil then 0
    else 1+length(tl(L));

length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];

(* Double all elements *)

fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));

doubleall[1,3,5,7];

(* Reverse a list *)

fun reverse(L) =
    if L=nil then nil
    else reverse(tl(L)) @ [hd(L)];

reverse[1,2,3];
reverse nil;

(* Equality operators *)

(1,2) = (2,3);
[1,2] = [1,2,3];
[1,2] <> [1,2,3];
