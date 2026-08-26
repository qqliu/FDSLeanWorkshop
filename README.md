# Lean Demo Examples

This folder contains three small Lean programs. Each program defines a theorem,
asks Lean to check its proof, and prints information about the result.

| File | What it demonstrates |
| --- | --- |
| `RunLeanDemo.lean` | Calculates `twice 21` and proves that the answer is `42`. |
| `RunLeanDemoAxiom.lean` | Proves the law of excluded middle using classical logic and shows which axioms the proof uses. |
| `RunLeanDemoGeneral.lean` | Proves that `n + n = 2 * n` for every natural number `n`. |

## 1. Install Lean

Lean is installed through a tool called `elan`. On macOS or Linux, run:

```sh
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
```

For Windows and other installation options, follow the
[official Lean installation guide](https://lean-lang.org/install/).

After installation, close and reopen your terminal. You can check that Lean is
available by running:

```sh
lake --version
```

This project selects the correct Lean version automatically. You do not need to
install any extra Lean packages.

## 2. Open this folder in a terminal

Change to the folder that contains this README. For example:

```sh
cd path/to/FDSQEDBenchExample
```

Run all commands below from this folder.

## 3. Run the demos

Run the basic calculation and proof:

```sh
lake env lean RunLeanDemo.lean
```

Expected output:

```text
42
twice_twenty_one : twice 21 = 42
'twice_twenty_one' does not depend on any axioms
```

Run the classical-logic example:

```sh
lake env lean RunLeanDemoAxiom.lean
```

Expected output:

```text
excluded_middle_example (P : Prop) : P ∨ ¬P
'excluded_middle_example' depends on axioms: [propext, choice, Quot.sound]
```

The listed axiom dependencies are expected; they do not mean the demo failed.

Run the proof that works for every natural number:

```sh
lake env lean RunLeanDemoGeneral.lean
```

Expected output:

```text
add_self_eq_two_mul (n : Nat) : n + n = 2 * n
'add_self_eq_two_mul' does not depend on any axioms
```

If Lean prints the expected output without an error, it accepted the proof.

## What the output means

- `#eval` asks Lean to calculate a value.
- `#check` shows the exact statement Lean checked.
- `#print axioms` shows whether the proof depends on any axioms.

The first run may take a few minutes because `elan` must download the Lean
version listed in `lean-toolchain`. Later runs use the downloaded copy.

## Troubleshooting

If your terminal says `lake: command not found`, close and reopen the terminal,
then try again. On macOS or Linux, you can also load `elan` into the current
terminal with:

```sh
source "$HOME/.elan/env"
```

Make sure you run the demo commands from the folder containing `lean-toolchain`.
