# Dhall Config Snippets for Haskell Stack Projects 

Personal Dhall configuration snippets for Stack projects, emphasizing clarity and reducing repetition.

**Contents:**
- Dhall configs: `package.dhall`, `stack.dhall`, `hie.dhall`
- Helper script `gen-yaml.pl` to generate YAML files from Dhall

> **Note:** This repository is public but primarily for personal use.

## Quick start

1. Copy the Dhall files and script wherever you want in your project (e.g., project root, a `dhall/` subdirectory, etc.)
2. Generate YAML files:
    ```bash
    # Generate yaml files in the parent directory
    ./gen-yaml.pl -o .. ./*.dhall
    ```
3. Build your project:
    ```bash
    stack build
    ```

> **Tip:** A sample `Makefile` is also included in `tools/` as an alternative reference for generating YAML files.

## Fourmolu Setup (Optional)

This repo includes `fourmolu-opts.dhall` (from a separate library) that contains configurations for fourmolu:
```bash
git submodule update --init
```

You can create your `fourmolu.dhall` by importing `fourmolu-opts.dhall`:
```dhall
let F = ./fourmolu/fourmolu-opts.dhall
```

## gen-yaml.pl

Generates YAML files from Dhall configs in batches.

**Syntax:**
```
gen-yaml.pl [-o|--output-dir DIR] [FILE ...]
```

**Example:**
```bash
gen-yaml.pl -o .. ./*.dhall
```

**Options:**
- `-o, --output-dir`: Output directory for generated files (default: current directory)

**Behavior:**
- Only processes `.dhall` files
- Non-recursive: only processes explicitly specified files
- May apply `--preserve-null` flag to certain files based on internal policy (customizable)

**Requirements:**
- Perl (compatible with Git Bash and MSYS2 on Windows)
- `dhall-to-yaml` in PATH