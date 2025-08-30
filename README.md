# dogsite
Static documentation generator.

## Toolchain

Rokit and Lune are used to run the scripts in the repository.

```
rokit install
lune run scripts/[script name here]
```

Optionally, watchexec is used for running certain scripts automatically.

```
cargo install watchexec-cli
lune run scripts/watchexec
```