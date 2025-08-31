# dogsite
Static documentation generator.

## Toolchain

### Lune

Lune is used to run Dogsite, and the developer scripts in the repository.
It is managed by Rokit.

```
rokit install
lune run scripts/[script name here]
```

### watchexec (optional)

Watchexec is used for running certain scripts automatically.
It is managed by Cargo.

It is optional because it is only responsible for running other scripts, which
can be done manually.

```
cargo install watchexec-cli
lune run scripts/watchexec
```

### kramdown (optional)

Kramdown is used as the default markdown processor.
It is managed by Ruby `gem`.

It is not required if you provide your own markdown parsing library in place of
kramdown as part of the site configuration.

```
gem install kramdown
lune run scripts/check_kramdown_is_working
```