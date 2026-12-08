(* List declarations *)

[1,2,3];
[true,false,true];
[[1,2,3],[4,5],[6]];

[];
nil;

(* Head *)

hd[1,2,3];
hd[[1,2],[3]];

(* Tail *)

tl[1,2,3];
tl[[1,2],[3]];

(* Function types *)

hd;
tl;

(* Cons operator *)

5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];

(* List equality *)

[1,2,3] = [1,2,3];
[1,2] = [2,1];
tl[1] = [];
[1,2,3] = 1::[2,3];

(* Built-in concatenation *)

[1,2] @ [3,4,5];
