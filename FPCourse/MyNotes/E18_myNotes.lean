/- @@@
# E18 课堂笔记：关系（Relations）

关系就是多参数的谓词：`Set α` 是 `α → Prop`，
关系则是 `α → β → Prop`（二元关系）。
@@@ -/

namespace MyE18Notes

inductive Person where
| Lu
| Tom
| Mary
| Joe

/- @@@
## 用 inductive 直接把关系的每一对列出来

`Id : String → Nat → Prop` 是一个二元关系：
给一个名字和一个数字，返回"他们有这个对应关系"这个命题。

每个构造子就是关系里的一对。注意 Joe 有两个 id（1 和 4），
说明这个关系不是函数 —— 一个输入可以对多个输出。
@@@ -/

inductive Id : String → Nat → Prop where
| J1 : Id "Joe" 1
| J4 : Id "Joe" 4
| M2 : Id "Mary" 2
| T3 : Id "Tom" 3

-- 证明某一对确实在关系里：直接给出对应的构造子
example : Id "Joe" 1 := Id.J1
example : Id "Mary" 2 := Id.M2

end MyE18Notes
