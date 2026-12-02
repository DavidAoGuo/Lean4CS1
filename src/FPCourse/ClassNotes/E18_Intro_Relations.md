Imagine a world with four people in it.
Represent it as a data type with four
values in Lean, each Person named by a
constructor with no arguments.
```lean
inductive Person where
| Lu
| Tom
| Mary
| Joe
open Person
```

In this world a person can have an
id number. We will represent an id
number as a Nat. The abbrev keyword
states that IdNum is literally Nat.
We could use def instead of abbrev,
but then IdNum would be a different
type, like a wrapper "around" a Nat.
Using abbrev means we can use all of
the machinery Lean defines for Nat
just as well for IdNum.
```lean
abbrev IdNum :=  Nat
```

Finally, we'll define a binary relation,
that is, a set of Person/IdNum pairs. We
(typically) represent a relation in Lean
as a predicate of two arguments, first a
Person in this case and second an IdNum.
Applying a predicate to arguments yields
a proposition (a type in Prop) about them.
If we do this as an inductive definition
then we have an easy way to define which
pairs have proofs, using constructors to
name them. In the example that follows we
stipulate that Joe has two id numbers, 1
and 4; Mary has id 2; Tom has 3; with Lu
having no id at all.
```lean
inductive HasId : Person → IdNum → Prop where
| J1 : HasId Joe 1    -- J1 proves HasId Joe 1
| J4 : HasId Joe 4    -- etc.
| M2 : HasId Mary 2
| T3 : HasId Tom 3
open HasId
```

With that we can prove some nice propositions.
Let's prove Joe has id 1, then Joe doesn't have
id 3.
```lean
example : HasId Joe 1 := J1   -- that was easy

example : ¬(HasId Joe 3) :=   -- proof by negation
  fun h =>                    -- assume h: HasId Joe 3
    nomatch h                 -- that's impossible
```

Now let's talk about properties of relations.
Here the HasId relation is likely not what a
real software designer would want: typically
a person has at most one id. A relation that
for each input has at most one output is said
to b single valued. We specify this property
by saying that a relation has the property if
when any input has "two" ouputs, say x and y,
the two are actually equal.

In the higher-order logic of Lean, we formalize
such a property in general with a definition that
is generic over any input and output types.
```lean
--A binary relation, r, on α and β is single valued if
-- for any input a and outputs b and c
-- then if r relates a to b and to c
-- then b and c are the same output after all.
def singleValued {α β : Type u} (r : α → β → Prop) : Prop :=
  ∀ (a : α) (b c : β),
  r a b → r a c →
    b = c

-- Note: α and β are implicit parameters but r is explicit
-- Applying singleValued to any r gives the stated proposition about it

-- reduce with the directive to reduce types shows us that's true
#reduce (types:=true) (singleValued HasId)
-- Yay! ∀ (a : Person) (b c : IdNum), HasId a b → HasId a c → b = c
```

Joe has two id numbers, so clearly HasId is not single valued.
The proof is by negation. First we assume, h, HasId is single
valued. What h then means is that if a is any person and b and
c are two outputs, then they must be equal. It's a function that
says h applied to (1) Joe, (2) a proof that Joe has id 1, (3) a
proof that Joe has id 4, then we'll get a proof that 1 = 4. That
is impossible, so the negation of the assumption is proved.
```lean
example : ¬ singleValued HasId :=
  fun h : singleValued HasId =>
    let ifTwoOutputsThenEqual := h Joe 1 4
    let oneIsFour := ifTwoOutputsThenEqual J1 J4
    nomatch oneIsFour

example : ¬ singleValued HasId := by
  intro (h : singleValued HasId)                    -- fun h => _
  obtain ifTwoOutputsThenEqual := h Joe 1 4         -- let
  obtain oneIsFour := ifTwoOutputsThenEqual J1 J4   -- let
  nomatch oneIsFour                                 -- 1 = 4 ?!?!#
```


<div class="issue-box">📝 <a href="https://github.com/kevinsullivan/Lean4CS1/issues/new">Report an issue</a> with this section</div>

