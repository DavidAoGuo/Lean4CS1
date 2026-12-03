/- @@@
# E17 课堂笔记：集合即谓词（Dog 的例子）

课上跟着写的练习。核心思想：集合就是一个 `α → Prop` 的函数，
`x ∈ s` 就是 `s x`，所以集合论的证明全部归约为谓词逻辑的证明。
@@@ -/

namespace MyE17Notes

/- @@@
## 先定义一个有 5 只狗的类型
@@@ -/

inductive Dog : Type where
| A
| B
| C
| D
| E

-- open 之后可以直接写 A 而不用写 Dog.A
open Dog

/- @@@
## 两个集合（写成谓词）

`Friendly` 和 `White` 都是 `Dog → Prop`，也就是 `Set Dog`。
把一只狗 apply 进去，得到一个命题。
@@@ -/

-- 友好的狗：A 和 E
def Friendly : Dog → Prop :=
  fun (d : Dog) => d = A ∨ d = E

-- 白色的狗：A 和 C（省略返回类型，Lean 自己推出是 Prop）
def White (d : Dog) := d = A ∨ d = C

/- @@@
## 证明：A 是友好的

`Friendly A` 展开就是 `A = A ∨ A = E`。
证一个"或"，只要证其中一支：选左边 `A = A`，用 `rfl`。
@@@ -/

theorem AIsFriendly : Friendly A :=
  Or.inl
    -- 也可以写成 (Eq.refl A)
    rfl

/- @@@
## 证明：B 不是友好的

`¬ (Friendly B)` 意思是"假设 Friendly B 成立会导致矛盾"。
`Friendly B` 是 `B = A ∨ B = E`，两支都不可能，
所以对 `h` 做 match，每一支都用 `nomatch` 驳回。
@@@ -/

theorem BNotFriendly : ¬ (Friendly B) :=
  fun (h : Friendly B) =>
    match h with
    | Or.inl bEqA => nomatch bEqA
    | Or.inr bEqE => nomatch bEqE

/- @@@
## 交集：既友好又白

`Friendly ∩ White` 展开成 `Friendly d ∧ White d` —— ∩ 就是 ∧。
@@@ -/

def friendlyAndWhite (d : Dog) := Friendly d ∧ White d

theorem AIsWhite : White A :=
  -- White A 是 A = A ∨ A = C，选左支
  Or.inl rfl

-- 要证一个"与"，两边都要给证明，用 And.intro 拼起来
example : Friendly A ∧ White A :=
  And.intro AIsFriendly AIsWhite

-- 同一件事，用匿名构造子写法
example : friendlyAndWhite A := ⟨AIsFriendly, AIsWhite⟩

end MyE17Notes
