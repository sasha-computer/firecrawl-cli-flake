# firecrawl-cli-flake

Nix flake for [Firecrawl CLI](https://github.com/firecrawl/cli).

## Usage

Run without installing:

```bash
nix run github:sasha-computer/firecrawl-cli-flake -- --version
```

Install into your profile:

```bash
nix profile install github:sasha-computer/firecrawl-cli-flake
```

Use the overlay:

```nix
{
  inputs.firecrawl-cli.url = "github:sasha-computer/firecrawl-cli-flake";

  outputs = { self, nixpkgs, firecrawl-cli, ... }:
    let
      pkgs = import nixpkgs {
        system = "aarch64-darwin";
        overlays = [ firecrawl-cli.overlays.default ];
      };
    in {
      # pkgs.firecrawl-cli is now available
    };
}
```

## Supported platforms

- macOS ARM64 / Intel
- Linux ARM64 / x86_64

Packages are built from the official GitHub release binaries.
