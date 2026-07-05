# Homebrew Tap for DhrLang

Official Homebrew tap for [DhrLang](https://github.com/dhruv-15-03/DhrLang) — a
programming language with Hindi-inspired keywords.

## Installation

```bash
brew tap dhruv-15-03/dhrlang
brew install dhrlang
```

## Usage

```bash
dhrlang your_program.dhr
```

## Example

```dhrlang
class Main {
    static kaam main() {
        num age = 25;
        sab name = "Rahul";
        printLine("Name: " + name);
        printLine("Age: " + age);
    }
}
```

## Updating the formula

The `Formula/dhrlang.rb` version and sha256 must be bumped whenever a new
`vX.Y.Z` tag is released in [dhruv-15-03/DhrLang](https://github.com/dhruv-15-03/DhrLang).

```bash
curl -L -o DhrLang.jar https://github.com/dhruv-15-03/DhrLang/releases/download/vX.Y.Z/DhrLang.jar
sha256sum DhrLang.jar
```

## Links

- [DhrLang Repository](https://github.com/dhruv-15-03/DhrLang)
- [Documentation](https://github.com/dhruv-15-03/DhrLang/blob/main/README.md)
- [Tutorials](https://github.com/dhruv-15-03/DhrLang/blob/main/TUTORIALS.md)
