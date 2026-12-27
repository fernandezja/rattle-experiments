# Force greeting

The demo prints the greeting for Yoda. Three tests check the exact wording, substitution of a different name, and preservation of spaces and hyphens. The demo and tests call the same function in `src/main.rs`. The test module lives in `src/tests.rs`.

## Windows quick start

Extract the archive at the root of rattle-experiments. Keep the existing Invoke-RattleSlim.ps1. Once you have migrated any local changes, retire the old hello-starwars-force-greeting.rs so there is only one implementation. Run from the repository root.

```powershell
.\Invoke-RattleSlim.ps1 ".\01-hello-starwars-force-greeting\src" "main.rs"
.\Test-RustDialect.ps1
```

The first command uses Rattle slim for the demo. The second uses Docker's Rust image and rustc --test for the Rust-compatible subset. It returns Docker's exit code. Expect three passing tests. A failure in the Rust runner is independent of the Rattle build.

## Native Rattle tests

The BUILD.bazel file targets the inner rattle/ workspace of [anthropics/rattle](https://github.com/anthropics/rattle/tree/main/rattle). It depends on that workspace's Bazel rules and standard library. Follow the upstream compiler bootstrap instructions on x86-64 Linux with AVX2, including under WSL 2 on a compatible PC. The slim image alone does not provide this workspace.

From the experiments repository root in Bash, point RATTLE_WORKSPACE at the prepared inner workspace. Copy the example into a new package, then run the test target. To refresh an existing copy, sync your changed files before rerunning Bazel.

```bash
export RATTLE_WORKSPACE="$HOME/rattle/rattle"
(
  set -eu
  dest="$RATTLE_WORKSPACE/examples/force_greeting"
  mkdir "$dest"
  cp -R 01-hello-starwars-force-greeting/{src,BUILD.bazel} "$dest/"
  cd "$RATTLE_WORKSPACE"
  bazel test //examples/force_greeting:force_greeting_test --test_output=all
)
```

For subsequent runs from the experiments root, after editing the sources:

```bash
cp 01-hello-starwars-force-greeting/src/*.rs "$RATTLE_WORKSPACE/examples/force_greeting/src/" &&
(cd "$RATTLE_WORKSPACE" && bazel test //examples/force_greeting:force_greeting_test --test_output=all)
```

Both targets use `proved = False` for this runtime exercise. This does not establish formal correctness. See the [official runner](https://github.com/anthropics/rattle/blob/main/rattle/tests/runner/README.md) and [stack example](https://github.com/anthropics/rattle/tree/main/rattle/tests/runner/stack).
