# esphome

A Nix flake that provides [ESPHome](https://github.com/esphome/esphome), the firmware builder for ESP32 and ESP8266 devices.

## Outputs

- `packages.<system>.default` and `packages.<system>.esphome` provide the pinned ESPHome executable.
- `overlays.default` replaces ESPHome in a consumer's nixpkgs package set.
- `checks.<system>` builds ESPHome and its device-builder consumer, plus the formatting check.

Run ESPHome directly:

```console
nix run .#esphome -- version
```

Apply the overlay when constructing a package set:

```nix
pkgs = import nixpkgs {
  inherit system;
  overlays = [ esphome.overlays.default ];
};
```

See [LICENSE.md](LICENSE.md) and [NOTICE.md](NOTICE.md) for licensing and artifact terms.
