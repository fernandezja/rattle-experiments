# rattle-experiments

Code Kata with #rattle language (practices, explorations, experiments, tests or just playing with code). Small samples or code katas, experiments for learning the Rattle programming language. 


[![Rattle native tests](https://github.com/fernandezja/rattle-experiments/actions/workflows/ci-rattle-tests.yml/badge.svg?branch=main)](https://github.com/fernandezja/rattle-experiments/actions/workflows/ci-rattle-tests.yml)

[![Rust compatibility tests](https://github.com/fernandezja/rattle-experiments/actions/workflows/ci-rust-compatibility-tests.yml/badge.svg?branch=main)](https://github.com/fernandezja/rattle-experiments/actions/workflows/ci-rust-compatibility-tests.yml)



## Requirements

- Docker Desktop on Windows, or Docker Engine on Linux/macOS
- A running Docker daemon
- The `ghcr.io/nwnuyhs/rattle:slim` image

The slim image runs examples without proof checking. The image is community-maintained and is not an official Anthropic distribution.

Pull the image once:

```sh
docker pull ghcr.io/nwnuyhs/rattle:slim
```

## Run on Windows with PowerShell

From the repository root, pass the relative example folder to the PowerShell runner:

```powershell
.\Invoke-RattleSlim.ps1 ".\01-hello-starwars-force-greeting\src"
```

The script detects the only `.rs` file in that folder, or a `.rt` file if no `.rs` file is present. If the folder has multiple source files, provide the filename as the second argument:

```powershell
.\Invoke-RattleSlim.ps1 ".\01-hello-starwars-force-greeting\src" "main.rs"
```

If PowerShell blocks the local script because of the execution policy, run it for the current process with:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Then rerun the command. Docker Desktop must be running and configured for Linux containers.

## Run on Linux or macOS

From the repository root, mount the example directory into the container and run its source file. This command uses POSIX shell syntax and works in Bash or Zsh:

```sh
project_dir="01-hello-starwars-force-greeting/src"
source_file="main.rs"

docker run --rm --network none \
  --volume "$PWD/$project_dir:/src" \
  --workdir /src \
  ghcr.io/nwnuyhs/rattle:slim \
  rattle-run "$source_file"
```

To make this reusable, create `run-rattle.sh` in the repository root:

```sh
#!/usr/bin/env sh
set -eu

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $0 <relative-example-folder> [source-file]" >&2
  exit 2
fi

repo_root=$(pwd)
project_dir="$repo_root/$1"

if [ ! -d "$project_dir" ]; then
  echo "Project folder not found: $project_dir" >&2
  exit 1
fi

source_file=${2:-}
if [ -z "$source_file" ]; then
  set -- "$project_dir"/*.rs
  if [ -f "$1" ]; then
    source_file=$(basename "$1")
  else
    set -- "$project_dir"/*.rt
    if [ -f "$1" ]; then
      source_file=$(basename "$1")
    else
      echo "No .rs or .rt source file found in $project_dir" >&2
      exit 1
    fi
  fi
fi

if [ ! -f "$project_dir/$source_file" ]; then
  echo "Source file not found: $project_dir/$source_file" >&2
  exit 1
fi

image=ghcr.io/nwnuyhs/rattle:slim
echo "Running $source_file with $image..."
echo "Starting container. Please wait..."
docker run --rm --network none \
  --volume "$project_dir:/src" \
  --workdir /src \
  "$image" \
  rattle-run "$source_file"
```

Make it executable once:

```sh
chmod +x run-rattle.sh
```

Then run an example:

```sh
./run-rattle.sh "01-hello-starwars-force-greeting/src"
```

Or specify its source file:

```sh
./run-rattle.sh "01-hello-starwars-force-greeting/src" "main.rs"
```

## Run unit tests on Windows

From the repository root, run:

```powershell
.\Test-RustDialect.ps1
```

The script starts the `rust:1-bookworm` Docker image, mounts the example folder read-only, compiles `src/main.rs` and its `src/tests.rs` module with `rustc --test`, and runs the tests. It returns the test process exit code. Docker downloads the image if necessary.

The example uses Rattle's Rust-compatible dialect, so Rust can check these unit tests conveniently. The Rattle slim image runs the example but does not provide the official Bazel `rattle_test` workflow. Rust test results do not validate the Rattle compiler or establish formal proofs.

## Continuous integration

GitHub Actions runs native Rattle tests on pushes, pull requests, and manual dispatches using the upstream Bazel `rattle_test` rule. It uses the prebuilt compiler from the community-maintained slim image and the matching upstream source revision; it does not bootstrap the compiler. A separate workflow runs the Rust compatibility tests. Add each new example to the relevant workflow's matrix, including its Bazel package and test target for native tests. The current example uses `proved = False`, so these tests do not establish formal proofs.

## What the runner does

The runners mount only the selected example directory at `/src`, start the slim image, and pass the selected source file to `rattle-run`. The container is removed when the command finishes. Docker may need to download the image on the first run.

## Troubleshooting

- **Cannot connect to Docker:** start Docker Desktop or the Docker daemon, then retry.
- **Image not found locally:** run `docker pull ghcr.io/nwnuyhs/rattle:slim`.
- **Source file not found:** check the folder and filename, including capitalization on Linux/macOS.
- **PowerShell script is blocked:** use the process-scoped execution policy command above, or invoke the script from a trusted local checkout according to your organization's policy.

## Scope and limitations

The slim image is for running examples without formal proof checking. This repository is a learning sandbox, not a production toolchain. Check the Rattle project documentation for the current language support, platform requirements, and verification workflow.


## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
