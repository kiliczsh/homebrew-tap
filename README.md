# homebrew-tap

Personal Homebrew tap by [kiliczsh](https://github.com/kiliczsh).

## Install

```sh
brew tap kiliczsh/tap
brew install kiliczsh/tap/<formula-name>
```

## Adding a formula

Add a new `.rb` file under `Formula/` and validate it with
`brew audit --strict --new <formula-name>`.

## Testing

```sh
brew install --build-from-source Formula/<formula-name>.rb
brew test Formula/<formula-name>.rb
brew audit --strict Formula/<formula-name>.rb
```
