theory Prefilter
  imports Expr
begin

text \<open>Machine-checked version of Proposition B.3(b) of the thesis (Appendix B, Section B.6):
  if the logical prefilter reports a contradiction for two conditions and the validity predicate,
  the pair has no overlap.

  Modelling choices:
  \<^item> The prefilter reads the two conditions and the validity predicate as one propositional
    formula. Every comparison is an opaque atom, and identical comparisons are the same atom.
  \<^item> Conjunction and disjunction are k-ary, as in Equation B.4 and in the normalized policies
    that the prefilter reads (function \<open>contradiction\<close> in \<open>validity_screen.py\<close>).
  \<^item> The derived truth values are the closure under the propagation rules of Section B.6.
    The result therefore holds for every order in which the rules are applied.\<close>

section \<open>Propositional formulas with opaque atoms\<close>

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

section \<open>The logical prefilter\<close>

text \<open>\<open>forced req e t\<close>: the prefilter derives that \<open>e\<close> has the truth value \<open>t\<close> whenever every
  formula in \<open>req\<close> holds. The rules are those of Section B.6:
  \<^item> every required formula is true;
  \<^item> a negation passes the opposite value to its argument;
  \<^item> a true conjunction makes every member true, and a false disjunction makes every member false;
  \<^item> a false conjunction or a true disjunction must still get the required value from one member:
    once every other member has the opposite value, the last open member gets the required value.
  A member has a known value when it is forced or when it is that Boolean constant.\<close>

inductive forced :: "'a pexpr list \<Rightarrow> 'a pexpr \<Rightarrow> bool \<Rightarrow> bool" for req :: "'a pexpr list" where
  root: "e \<in> set req \<Longrightarrow> forced req e True"
| neg: "forced req (PNot e) t \<Longrightarrow> forced req e (\<not> t)"
| and_true: "forced req (PAnd es) True \<Longrightarrow> e \<in> set es \<Longrightarrow> forced req e True"
| or_false: "forced req (POr es) False \<Longrightarrow> e \<in> set es \<Longrightarrow> forced req e False"
| and_last: "forced req (PAnd es) False \<Longrightarrow> e \<in> set es \<Longrightarrow>
    (\<forall>e'. e' \<in> set es \<and> e' \<noteq> e \<longrightarrow> forced req e' True \<or> e' = PConst True) \<Longrightarrow>
    forced req e False"
| or_last: "forced req (POr es) True \<Longrightarrow> e \<in> set es \<Longrightarrow>
    (\<forall>e'. e' \<in> set es \<and> e' \<noteq> e \<longrightarrow> forced req e' False \<or> e' = PConst False) \<Longrightarrow>
    forced req e True"

definition known :: "'a pexpr list \<Rightarrow> 'a pexpr \<Rightarrow> bool \<Rightarrow> bool" where
  "known req e t \<longleftrightarrow> forced req e t \<or> e = PConst t"

text \<open>The prefilter reports a contradiction in three cases: an expression is forced to both values,
  a Boolean constant is forced to the other value, or a false conjunction or true disjunction has
  no member left that can take the required value.\<close>

definition contradiction :: "'a pexpr list \<Rightarrow> bool" where
  "contradiction req \<longleftrightarrow>
     (\<exists>e. forced req e True \<and> forced req e False)
   \<or> (\<exists>b. forced req (PConst b) (\<not> b))
   \<or> (\<exists>es. forced req (PAnd es) False \<and> (\<forall>e \<in> set es. known req e True))
   \<or> (\<exists>es. forced req (POr es) True \<and> (\<forall>e \<in> set es. known req e False))"

section \<open>Soundness of the propagation\<close>

text \<open>Every value that the prefilter derives is shared by every assignment that satisfies all the
  required formulas.\<close>

lemma forced_sound:
  assumes "forced req e t" and sat: "\<forall>f \<in> set req. peval \<sigma> f"
  shows "peval \<sigma> e = t"
  using assms(1)
proof (induction rule: forced.induct)
  case (root e)
  then show ?case using sat by simp
next
  case (neg e t)
  then show ?case by auto
next
  case (and_true es e)
  then show ?case by simp
next
  case (or_false es e)
  then show ?case by auto
next
  case (and_last es e)
  have others: "peval \<sigma> e'" if "e' \<in> set es" "e' \<noteq> e" for e'
    using and_last.IH(2) that by fastforce
  have "\<not> (\<forall>y \<in> set es. peval \<sigma> y)" using and_last.IH(1) by simp
  then obtain y where "y \<in> set es" "\<not> peval \<sigma> y" by blast
  with others have "y = e" by blast
  with \<open>\<not> peval \<sigma> y\<close> show ?case by simp
next
  case (or_last es e)
  have others: "\<not> peval \<sigma> e'" if "e' \<in> set es" "e' \<noteq> e" for e'
    using or_last.IH(2) that by fastforce
  have "\<exists>y \<in> set es. peval \<sigma> y" using or_last.IH(1) by simp
  then obtain y where "y \<in> set es" "peval \<sigma> y" by blast
  with others have "y = e" by blast
  with \<open>peval \<sigma> y\<close> show ?case by simp
qed

theorem prefilter_sound:
  assumes "contradiction req"
  shows "\<not> (\<exists>\<sigma>. \<forall>f \<in> set req. peval \<sigma> f)"
proof
  assume "\<exists>\<sigma>. \<forall>f \<in> set req. peval \<sigma> f"
  then obtain \<sigma> where sat: "\<forall>f \<in> set req. peval \<sigma> f" by blast
  have fs: "peval \<sigma> e = t" if "forced req e t" for e t
    using forced_sound[OF that sat] .
  have kn: "peval \<sigma> e = t" if "known req e t" for e t
    using that fs by (auto simp: known_def)
  show False
    using assms unfolding contradiction_def
  proof (elim disjE exE conjE)
    fix e
    assume a: "forced req e True" and b: "forced req e False"
    show False using fs[OF a] fs[OF b] by simp
  next
    fix b
    assume a: "forced req (PConst b) (\<not> b)"
    show False using fs[OF a] by simp
  next
    fix es
    assume a: "forced req (PAnd es) False" and k: "\<forall>e \<in> set es. known req e True"
    have "\<forall>e \<in> set es. peval \<sigma> e" using k kn by fastforce
    then show False using fs[OF a] by simp
  next
    fix es
    assume a: "forced req (POr es) True" and k: "\<forall>e \<in> set es. known req e False"
    have "\<forall>e \<in> set es. \<not> peval \<sigma> e" using k kn by fastforce
    then show False using fs[OF a] by simp
  qed
qed

section \<open>Proposition B.3(b) for requests\<close>

text \<open>The atoms are comparisons of an attribute with a constant, and a request fixes the truth value
  of every atom.\<close>

definition atoms_at :: "('a \<Rightarrow> val) \<Rightarrow> ('a \<times> cmp_op \<times> val) \<Rightarrow> bool" where
  "atoms_at r = (\<lambda>(a, k, c). sem_cmp k (r a) c)"

theorem prefilter_no_overlap:
  assumes "contradiction [\<phi>1, \<phi>2, v]"
  shows "\<not> (\<exists>r. peval (atoms_at r) v \<and> peval (atoms_at r) \<phi>1 \<and> peval (atoms_at r) \<phi>2)"
  using prefilter_sound[OF assms] by auto

text \<open>The conditions of Expr (binary connectives) read as propositional formulas. A request
  satisfies a condition exactly when its atom values satisfy the formula.\<close>

primrec prop_of :: "'a expr \<Rightarrow> ('a \<times> cmp_op \<times> val) pexpr" where
  "prop_of Tru = PConst True"
| "prop_of Fls = PConst False"
| "prop_of (Cmp a k c) = PAtom (a, k, c)"
| "prop_of (Neg p) = PNot (prop_of p)"
| "prop_of (Conj p q) = PAnd [prop_of p, prop_of q]"
| "prop_of (Disj p q) = POr [prop_of p, prop_of q]"

lemma eval_prop_of: "eval \<phi> r = peval (atoms_at r) (prop_of \<phi>)"
  by (induction \<phi>) (simp_all add: atoms_at_def)

corollary sound_pruning_logical:
  assumes "contradiction [prop_of \<phi>1, prop_of \<phi>2, prop_of v]"
  shows "\<not> (\<exists>r. eval v r \<and> eval \<phi>1 r \<and> eval \<phi>2 r)"
  using prefilter_no_overlap[OF assms] by (simp add: eval_prop_of)

context request_space
begin

text \<open>Proposition B.3(b): the two regions share no request in the admissible request space.\<close>

corollary sound_pruning_b:
  assumes "contradiction [prop_of \<phi>1, prop_of \<phi>2, prop_of v]"
  shows "\<not> (\<exists>r. admissible r \<and> eval \<phi>1 r \<and> eval \<phi>2 r)"
  using sound_pruning_logical[OF assms] by (auto simp: admissible_def)

end

section \<open>The examples of Figure B.5\<close>

datatype fattr = Permission | Exception | Level

abbreviation ex_p :: "fattr expr" where "ex_p \<equiv> Cmp Permission Eq (VB True)"
abbreviation ex_x :: "fattr expr" where "ex_x \<equiv> Cmp Exception Eq (VB True)"

text \<open>(b) The first rule requires \<open>p\<close> (permission = true), the second rule requires \<open>\<not>x\<close>
  (exception = true is false), and the validity predicate requires \<open>\<not>p \<or> x\<close>. The prefilter
  reports a contradiction, so the hypothesis of Proposition B.3(b) can be met.\<close>

lemma figure_b5b_reported:
  "contradiction [prop_of ex_p, prop_of (Neg ex_x), prop_of (Disj (Neg ex_p) ex_x)]"
  (is "contradiction ?req")
proof -
  let ?P = "PAtom (Permission, Eq, VB True)" and ?X = "PAtom (Exception, Eq, VB True)"
  have p_true: "forced ?req ?P True" by (rule forced.root) simp
  have not_x: "forced ?req (PNot ?X) True" by (rule forced.root) simp
  have x_false: "forced ?req ?X False" using forced.neg[OF not_x] by simp
  have v: "forced ?req (POr [PNot ?P, ?X]) True" by (rule forced.root) simp
  have not_p: "forced ?req (PNot ?P) True"
    by (rule forced.or_last[OF v]) (use x_false in auto)
  have p_false: "forced ?req ?P False" using forced.neg[OF not_p] by simp
  show ?thesis using p_true p_false unfolding contradiction_def by blast
qed

lemma figure_b5b_no_overlap:
  "\<not> (\<exists>r. eval (Disj (Neg ex_p) ex_x) r \<and> eval ex_p r \<and> eval (Neg ex_x) r)"
  using sound_pruning_logical[OF figure_b5b_reported] .

text \<open>(c) \<open>level \<le> 3\<close> and \<open>level \<ge> 7\<close> are two different atoms. The prefilter derives only that
  both atoms are true and reports nothing, although no request satisfies both: the prefilter is
  sound but not complete, and such a pair goes to Z3.\<close>

abbreviation ex_l3 :: "fattr expr" where "ex_l3 \<equiv> Cmp Level Le (VI 3)"
abbreviation ex_l7 :: "fattr expr" where "ex_l7 \<equiv> Cmp Level Ge (VI 7)"

lemma figure_b5c_forced:
  assumes "forced [PAtom (Level, Le, VI 3), PAtom (Level, Ge, VI 7), PConst True] e t"
  shows "(e, t) \<in> {(PAtom (Level, Le, VI 3), True), (PAtom (Level, Ge, VI 7), True), (PConst True, True)}"
  using assms by (induction rule: forced.induct) auto

lemma figure_b5c_not_reported: "\<not> contradiction [prop_of ex_l3, prop_of ex_l7, prop_of Tru]"
proof -
  have "\<not> contradiction [PAtom (Level, Le, VI 3), PAtom (Level, Ge, VI 7), PConst True]"
    unfolding contradiction_def by (auto dest!: figure_b5c_forced)
  then show ?thesis by simp
qed

lemma figure_b5c_disjoint: "\<not> (\<exists>r. eval ex_l3 r \<and> eval ex_l7 r)"
proof
  assume "\<exists>r. eval ex_l3 r \<and> eval ex_l7 r"
  then obtain r where "eval ex_l3 r" "eval ex_l7 r" by blast
  then show False by (cases "r Level") auto
qed

section \<open>Control: the last-open-member condition is needed\<close>

text \<open>If a true disjunction forced its first member instead of its last open member, the prefilter
  would report a contradiction for formulas that an assignment satisfies, and would set aside pairs
  that can conflict.\<close>

inductive forced_first :: "'a pexpr list \<Rightarrow> 'a pexpr \<Rightarrow> bool \<Rightarrow> bool" for req :: "'a pexpr list" where
  root: "e \<in> set req \<Longrightarrow> forced_first req e True"
| neg: "forced_first req (PNot e) t \<Longrightarrow> forced_first req e (\<not> t)"
| or_first: "forced_first req (POr (e # es)) True \<Longrightarrow> forced_first req e True"

lemma first_member_rule_unsound:
  defines "req \<equiv> [POr [PAtom (0::nat), PAtom 1], PNot (PAtom 0)]"
  shows "forced_first req (PAtom 0) True \<and> forced_first req (PAtom 0) False
         \<and> (\<forall>f \<in> set req. peval (\<lambda>y. y = 1) f)"
proof -
  have d: "forced_first req (POr [PAtom 0, PAtom 1]) True"
    by (rule forced_first.root) (simp add: req_def)
  have a_true: "forced_first req (PAtom 0) True" using forced_first.or_first[OF d] .
  have n: "forced_first req (PNot (PAtom 0)) True"
    by (rule forced_first.root) (simp add: req_def)
  have a_false: "forced_first req (PAtom 0) False" using forced_first.neg[OF n] by simp
  have "\<forall>f \<in> set req. peval (\<lambda>y. y = (1::nat)) f" by (simp add: req_def)
  with a_true a_false show ?thesis by blast
qed

end
