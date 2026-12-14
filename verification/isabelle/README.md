# Isabelle/HOL proofs of the propositions in Appendix B

Machine-checked versions of the propositions in Appendix B of the thesis (Section B.13).

- **Session:** `PCProof_Thesis` (logic HOL), four theories: `Expr.thy`, `Prefilter.thy`, `Regions.thy`, `Settled.thy`.
- **Checked with:** Isabelle2026, on 14 December 2026. All four theories pass, with no `sorry`, no `oops` and no new
  axioms. The build took about 15 seconds (`build_output_2026-12-14.txt`).
- **Negative control:** `negative_control/` must fail, and it does (`negative_control_output_2026-12-14.txt`).

## Numbering

The theorem names and the comments of `Expr.thy`, `Regions.thy` and `Settled.thy` use the earlier numbering
Proposition 4.n, Theorem 4.1, Equation 4.n and Section 4.n, which is Proposition B.n, Theorem B.1, Equation B.n and
Section B.n of Appendix B (for example, `eq_4_10_unique` is about Equation B.10). `Prefilter.thy` uses the B numbers.

## How to run

Install Isabelle2026 from <https://isabelle.in.tum.de>.

Linux or macOS, in this folder:

```bash
bash check.sh                                  # runs: isabelle build -v -c -D .
isabelle build -v -c -D negative_control       # the negative control, which must fail
```

Windows, in PowerShell, in this folder (Isabelle2026 installed in `%USERPROFILE%\Isabelle2026`, or give its folder with
`-IsabelleHome`):

```powershell
.\check.ps1
.\check.ps1 -NegativeControl
```

The main build ends with `Finished PCProof_Thesis`. The options `-c` and `-v` clean the session first and list every
theory, so every proof is checked again. `quick_and_dirty` is off, so a build that contains a `sorry` fails.

The negative control holds three deliberately bad entries: Proposition B.4 without its disjointness assumption, a
`sorry`, and a prefilter in which a true disjunction forces its first member instead of its last open member, with a
claimed soundness proof (`NegPrefilter.thy`). The build rejects all three, which shows that a "Finished" result for the
main session means that every proof was really checked.

## What is proved

| Appendix B | Isabelle theorem | File |
|---|---|---|
| Proposition B.1: expression preservation | `expression_preservation` | Expr.thy |
| Proposition B.2: witness decoding | `witness_decoding`, `model_decodes_to_witness` | Expr.thy |
| Theorem B.1: conflict iff satisfiable | `conflict_iff_sat` | Expr.thy |
| Proposition B.3 (a): necessary-equality filter | `sound_pruning` | Expr.thy |
| Proposition B.3 (b): logical prefilter | `forced_sound`, `prefilter_sound`, `prefilter_no_overlap`, `sound_pruning_logical`, `sound_pruning_b` | Prefilter.thy |
| Figure B.5 (a): role = analyst and role = auditor | unnamed lemma at the end | Expr.thy |
| Figure B.5 (b): the prefilter reports p, ¬p ∨ x, ¬x | `figure_b5b_reported`, `figure_b5b_no_overlap` | Prefilter.thy |
| Figure B.5 (c): level ≤ 3 and level ≥ 7 are kept, yet disjoint | `figure_b5c_not_reported`, `figure_b5c_disjoint` | Prefilter.thy |
| Equation B.7: loser gains nothing; pair becomes disjoint; removed part lies inside the winner; no new overlap with a third rule | `loser_gains_nothing`, `narrowed_pair_disjoint`, `removed_part_inside_winner`, `no_new_overlap_with_third_rule` | Regions.thy |
| Proposition B.4: least removal | `least_removal`, `least_removal_greatest` | Regions.thy |
| Proposition B.5: violations never grow | `violations_never_grow` | Regions.thy |
| Proposition B.6 (a): a winner is never changed again | `winner_never_changes` | Settled.thy |
| Proposition B.6 (b): accepted regions satisfy Equation B.10 | `closed_form`, `run_accepted_closed_form` | Settled.thy |
| Proposition B.6 (b): Equation B.10 has exactly one solution | `eq_4_10_unique`, `accepted_regions_unique`, `accepted_outcomes_agree` | Settled.thy |
| Proposition B.6 (c): the same edits and the same outcome or refusal reason for every rule-list order | `run_order_independent`, `order_independence` | Settled.thy |
| A settled winner always exists, so line 15 of Algorithm 2 never refuses under a strict partial order | `settled_pair_exists`, `never_cyclic` | Settled.thy |
| Proposition B.7: forced retirement blocks checked repair | `forced_retirement_blocks_checked_repair` | Regions.thy |
| Three-rule example of Section B.10 (Figure B.8) | `three_rules_result`, `three_rules_any_order` | Settled.thy |

**The assumptions can be met.** Each locale is instantiated with a concrete example, so the theorems are not vacuous:
a request space with role, flag and age (Expr.thy); the three-rule example with Algorithm 2 (Settled.thy); and the
example of Figure B.5 (b), for which the prefilter really reports a contradiction (Prefilter.thy).

**The last-open-member condition is needed.** `first_member_rule_unsound` (Prefilter.thy) shows that if a true
disjunction forced its first member, the prefilter would report a contradiction for formulas that an assignment
satisfies.

## Proposition B.3 (b): the model and the program

`Prefilter.thy` reads the two conditions and the validity predicate as one propositional formula whose atoms are the
comparisons, with k-ary conjunction and disjunction as in Equation B.4. `forced req e t` is the closure under the rules
used in the proof in Section B.6, so the theorem holds for every order in which the rules are applied. The program is
the function `contradiction` in `3_Research_Code_and_Evidence/Validity_Aware_Screening_Experiment_2026-12-02/validity_screen.py`
of `Replication_Package_part4_stage2.zip`. Its steps match the rules as follows:

| Program (validity_screen.py) | Isabelle |
|---|---|
| lines 41-44: every required expression must be true | rule `root` |
| lines 15-18: an expression is identified by its full JSON text, so identical expressions share one value | equal terms are the same term |
| lines 28-29: a negation passes the opposite value | rule `neg` |
| lines 32-36: a true `and` or a false `or` passes its value to every member | rules `and_true`, `or_false` |
| lines 37-38 and 46-60: a false `and` or a true `or` is kept as a clause; when every other member has the opposite value, the last open member gets the required value | rules `and_last`, `or_last` (members compared as a set, as line 31 removes duplicates) |
| lines 49-50: a member's value is known when it is forced or when it is a Boolean constant | `known` |
| lines 22-23, 24-25 and 54-56: a constant required with the other value, an expression required with both values, a clause with no member left | the three cases of `contradiction` |
| lines 61-62: stop when nothing new is derived and report nothing | not reporting is always safe; termination is not needed for soundness |

`prefilter_sound`: if `contradiction req`, no assignment of truth values to the atoms satisfies every formula in `req`.
`sound_pruning_b`: for the two conditions and the validity predicate, no admissible request lies in both regions,
which is Proposition B.3 (b).

## What the model covers, and what it leaves out

- **Requests and conditions (Expr.thy).** A request gives every attribute a value from its domain. Proposition B.1 is
  proved for every such request, admissible or not. The coding of an attribute may be any injective map whose image is
  an integer interval (false/true as 0/1, enumerations as consecutive integers, integers unchanged). The date profile is
  not modelled.
- **Solver.** "SAT" is modelled as "the two regions overlap", which Theorem B.1 justifies. Timeouts and UNKNOWN answers
  are not modelled, as part (c) of Proposition B.6 assumes.
- **Edits (Regions.thy, Settled.thy).** An edit is the set difference of Equation B.7; a state is the region of every
  rule, and condition syntax is not modelled. `auth` is only assumed to agree with a strict partial order on sources.
  Parts (a) and (b) of B.6 are proved for every sequence of settled-winner steps, with any tie-break.
- **Algorithm 2.** `run` follows lines 2 to 21 in settled mode. The step checks of lines 18 to 20 and the final check of
  line 6 are abstract functions of the rule set, the edit history and the states. Line 1 (approval hash, requirement
  kinds, reachability) is not modelled.
- **Proposition B.5** is proved from the condition that every accepted step keeps each violation region inside the
  previous one; the requirement queries of Equations B.8 and B.9 are not modelled.
- **Proposition B.3 (b).** The program itself is not verified: the table above matches each of its steps to one rule by
  reading the code.
- **Not covered:** the Python implementation, the Z3 binding, the XACML and Rego importers (Section B.12, a written
  proof) and the source-order compiler. The thesis tests these by replay instead (Chapter 5).

## Files

| File | What it holds |
|---|---|
| `ROOT` | session `PCProof_Thesis` |
| `Expr.thy` | Propositions B.1, B.2 and B.3 (a), Theorem B.1 |
| `Prefilter.thy` | Proposition B.3 (b), Figure B.5 (b) and (c), the first-member control |
| `Regions.thy` | Equation B.7, Propositions B.4, B.5 and B.7 |
| `Settled.thy` | Proposition B.6 (a), (b), (c), settled-winner existence, the three-rule example |
| `check.sh`, `check.ps1` | build scripts for Linux or macOS and for Windows |
| `negative_control/` | must fail; shows that bad proofs are rejected |
| `build_output_2026-12-14.txt`, `negative_control_output_2026-12-14.txt` | logs of the runs of 14 December 2026; they record the absolute paths of the machine that produced them |
