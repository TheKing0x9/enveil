# enveil

`enveil` is a small Janet CLI tool that helps you manage and launch applications with predefined `.env` files.

It stores environment files in a central directory and supports:

1. Listing available env files
2. Editing an env file with your preferred editor
3. Loading one or more env files, then launching an application

## Requirements

- [Janet](https://janet-lang.org/)
- [`spork`](https://janet-lang.org/spork/index.html) (Spork utility library)
- [janet-dotenv](https://github.com/theking0x9/janet-dotenv) 

## Installation

From source:

```bash
janet-pm build
```

This builds the `enveil` executable declared in `project.janet` and places it in `_build/develop/enveil`.

## Configuration

`enveil` reads env files from:

- `$ENVEIL_HOME` if set
- otherwise `$XDG_CONFIG_HOME/env/`
- otherwise `~/.config/env/`

If the directory does not exist, `enveil` creates it on first run.

## Usage

```bash
enveil [--list | --edit <name> | --load <names>...] [options]
```

Only one mode can be used at a time: `--list`, `--edit`, or `--load`.

### Modes

- `-l, --list`  
  List all `.env` files in the env directory.
- `-e, --edit <name>`  
  Open/create `<name>.env` (or `<name>` if it already ends with `.env`) using an editor.
- `--load <names>...`  
  Load one or more env files, then launch an application.

### Options

- `--editor <program>`  
  Editor used by `--edit`. Default: `xdg-open`
- `--launch <program>`  
  Program launched after `--load`. Default: `$SHELL`

### Known Limitations

1. The argument to the launch option is split on spaces, but does not support quoted parameters with spaces in them. Therefore, you cannot launch a program with arguments that contain spaces. For example, `--launch "my-program --option \"A value with spaces\""` will instead call `my-program` with arguments `--option`, `"A`, `value`, `with`, `spaces"` and not `--option`, `"A value with spaces"`. This can be migrated to a PEG based parser based on user interest.

## Examples

```bash
# list available env files
enveil --list

# edit ~/.config/env/dev.env (or ENVEIL_HOME/dev.env)
enveil --edit dev

# edit using a specific editor
enveil --edit production --editor nvim

# load one env file and start default shell
enveil --load dev

# load multiple env files and launch a program
enveil --load base staging --launch janet
```

## License

This project is released under the MIT License. See [LICENSE](./LICENSE).
