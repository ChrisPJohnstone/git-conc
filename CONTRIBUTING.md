# Contributing

- All commits to must follow the [Conventional Commits](https://www.conventionalcommits.org/) format
- Pull requests run checks before merging is possible
  - `make check` runs linting & testing
  - [golangci-lint-test](https://github.com/golangci/golangci-lint-action) Does linting & formatting of go files
- This project uses [Release Please](https://github.com/googleapis/release-please) to automate versioning and changelog generation

## Development

- If you have the [nix](https://nixos.org/) package manager installed & flakes enabled you can run the below to setup your environment
  ```sh
  nix develop
  ```
  - If you are not using nix please see [`flake.nix`](./flake.nix) to see what tools are required
- The [`Makefile`](./Makefile) handles most things to do with compilation, installation & cleanup
  ```sh
  make              # Compile binary locally
  make clean        # Remove local binary
  make install      # Install binary to go path
  make uninstall    # Remove binary from go path
  ```
- Run linter, tests or both
  ```sh
  make lint   # Runs linter
  make test   # Runs go tests
  make check  # Runs CI checks (linter & tests)
  ```
