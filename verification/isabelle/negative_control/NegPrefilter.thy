theory NegPrefilter
  imports Main
begin

text \<open>Negative control for Proposition B.3(b): a prefilter in which a true disjunction forces its
  first member instead of its last open member. Its soundness claim is false (see the lemma
  first_member_rule_unsound in Prefilter.thy), so the build must reject this proof.\<close>

datatype 'a pexpr =
    PConst bool
  | PAtom 'a
  | PNot "'a pexpr"
  | PAnd "'a pexpr list"
  | POr "'a pexpr list"

fun peval :: "('a \<Rightarrow> bool) \<Rightarrow> 'a pexpr \<Rightarrow> bool" where
  "peval \<sigma> (PConst b) = b"
| "peval \<sigma> (PAtom a) = \<sigma> a"
| "peval \<sigma> (PNot e) = (\<not> peval \<sigma> e)"
| "peval \<sigma> (PAnd es) = (\<forall>e \<in> set es. peval \<sigma> e)"
| "peval \<sigma> (POr es) = (\<exists>e \<in> set es. peval \<sigma> e)"

inductive forced_first :: "'a pexpr list \<Rightarrow> 'a pexpr \<Rightarrow> bool \<Rightarrow> bool" for req :: "'a pexpr list" where
  root: "e \<in> set req \<Longrightarrow> forced_first req e True"
| neg: "forced_first req (PNot e) t \<Longrightarrow> forced_first req e (\<not> t)"
| or_first: "forced_first req (POr (e # es)) True \<Longrightarrow> forced_first req e True"

lemma forced_first_sound:
  assumes "forced_first req e t" and "\<forall>f \<in> set req. peval \<sigma> f"
  shows "peval \<sigma> e = t"
  using assms by (induction rule: forced_first.induct) auto

end
