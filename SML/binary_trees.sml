(* Binary tree datatype *)

datatype 'a BinaryTree =
    btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

(* Left subtree *)

fun left_subtree btempty = btempty
  | left_subtree(bt(_,left,_)) = left;

(* Right subtree *)

fun right_subtree btempty = btempty
  | right_subtree(bt(_,_,right)) = right;

(* Exception *)

exception label_has_nil_argument;

(* Root label *)

fun label btempty = raise label_has_nil_argument
  | label(bt(value,_,_)) = value;

(* Lookup function *)

fun lookup(btempty,_) = false
  | lookup(bt(root:int,left,right),x:int) =
      if x=root then true
      else if x<=root then lookup(left,x)
      else lookup(right,x);

(* Inorder traversal *)

fun inorder(btempty) = []
  | inorder(bt(root:'a,left,right)) =
      inorder(left) @ (root::inorder(right));

(* Preorder traversal *)

fun preorder(btempty) = []
  | preorder(bt(root:'a,left,right)) =
      root::(preorder(left) @ preorder(right));

(* Postorder traversal *)

fun postorder(btempty) = []
  | postorder(bt(root:'a,left,right)) =
      (postorder(left) @ postorder(right))
      @ (root::[]);

(* Sample binary trees *)

val Tree =
    bt(2,btempty,
        bt(3,btempty,
            bt(7,
                bt(6,
                    bt(5,btempty,btempty),
                    btempty),
                bt(8,btempty,btempty))));

val Tree1 = bt(3,btempty,btempty);

val Tree2 =
    bt(5,bt(1,btempty,btempty),btempty);

val Tree3 =
    bt(7,
        bt(4,btempty,btempty),
        bt(12,btempty,btempty));

val Tree4 =
    bt("*",
        bt("/",
            bt("-",
                bt("7",btempty,btempty),
                bt("a",btempty,btempty)),
            bt("5",btempty,btempty)),
        bt("exp",
            bt("+",
                bt("a",btempty,btempty),
                bt("b",btempty,btempty)),
            bt("3",btempty,btempty)));

(* Expression tree *)

val Expression =
    bt("+",
        bt("*",
            bt("+",
                bt("2",btempty,btempty),
                bt("5",btempty,btempty)),
            bt("*",
                bt("3",btempty,btempty),
                bt("4",btempty,btempty))),
        bt("*",
            bt("1",btempty,btempty),
            bt("6",btempty,btempty)));

(* Examples from slides *)

lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,8);
lookup(Tree,9);
lookup(btempty,6);

inorder(Tree);
preorder(Tree);
postorder(Tree);

inorder(Expression);
preorder(Expression);
postorder(Expression);
