{
  description = "AtomVM ESP32 development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, nixpkgs-unstable, ... }:
    let
      # Configurable AtomVM tag/branch for documentation dependencies
      atomvmTag = "main"; # Change to "release-0.6" or other tag as needed

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      overlays = [
        (final: prev: {
          mbedtls_2 = prev.mbedtls_2.overrideAttrs (old: {
            doCheck = false;
          });
        })
      ];

      forEachSupportedSystem =
        f:
        nixpkgs.lib.genAttrs supportedSystems (
          system:
          f {
            pkgs = import nixpkgs-unstable {
              inherit system;
              config = {
                allowUnfree = true;
                permittedInsecurePackages = [ "mbedtls-2.28.10" ];
              };
              inherit overlays;
            };
            pkgs-stable = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };
          }
        );
    in
    {
      devShells = forEachSupportedSystem (
        { pkgs, pkgs-stable }:
        {
          default = pkgs.mkShell {
            packages =
              with pkgs;
              [
                # Core build tools
                autoconf
                automake
                curl
                git

                # Erlang/Elixir toolchain
                beamMinimal27Packages.erlang
                beamMinimal27Packages.elixir_1_18
                beamMinimal27Packages.rebar3

                # Gleam
                gleam
                nodejs_22
                bun
                tailwindcss_4

                # ESP-IDF dependencies
                wget
                flex
                bison
                ccache
                libffi
                openssl
                dfu-util
                libusb1
                pkg-config
                python3
                python3.pkgs.pip
                python3.pkgs.virtualenv
                gperf

                # AtomVM build dependencies
                gcc-arm-embedded
                mbedtls_2
                zlib
                ninja
                doxygen
                graphviz

                usbutils
                esptool
                screen
                minicom

                (pkgs.python3.withPackages (python-pkgs: with python-pkgs; [
                  sphinx
                  myst-parser
                  sphinx-rtd-theme
                  gitpython
                  breathe
                  pygments
                ]))
              ]
              ++ [
                pkgs-stable.cmake
              ];

            shellHook = ''
              # Create a local lib directory for symlinks
              mkdir -p .nix-shell-libs

              # Create symlinks for mbedtls with the expected soname
              ln -sf ${pkgs.mbedtls_2}/lib/libmbedtls.so.14 .nix-shell-libs/libmbedtls.so.10
              ln -sf ${pkgs.mbedtls_2}/lib/libmbedcrypto.so.7 .nix-shell-libs/libmbedcrypto.so.1
              ln -sf ${pkgs.mbedtls_2}/lib/libmbedx509.so.1 .nix-shell-libs/libmbedx509.so.1

              export LD_LIBRARY_PATH="$PWD/.nix-shell-libs:${
                pkgs.lib.makeLibraryPath [
                  pkgs.zlib
                  pkgs.mbedtls_2
                  pkgs.libusb1
                  pkgs.libffi
                  pkgs.openssl
                ]
              }:$LD_LIBRARY_PATH"

              # ESP-IDF setup
              export ESP_DIR="$PWD/.esp"
              export IDF_PATH="$ESP_DIR/esp-idf"

              # Clone and setup ESP-IDF if not already present
              if [ ! -d "$IDF_PATH" ]; then
                echo "Setting up ESP-IDF v5.5.2..."
                mkdir -p "$ESP_DIR"
                git clone --single-branch --branch v5.5.2 --recursive https://github.com/espressif/esp-idf.git "$IDF_PATH"
                cd "$IDF_PATH"
                ./install.sh esp32,esp32s2,esp32s3,esp32c2,esp32c3,esp32c6,esp32h2,esp32p4
                cd - > /dev/null
              fi

              # Source ESP-IDF export script to set up environment
              if [ -f "$IDF_PATH/export.sh" ]; then
                source "$IDF_PATH/export.sh" > /dev/null 2>&1
                echo "ESP-IDF environment activated"
                echo "You can now build AtomVM for ESP32!"
              fi

              # Install AtomVM doc requirements into ESP-IDF Python environment
              # REQUIREMENTS_URL="https://raw.githubusercontent.com/atomvm/AtomVM/${atomvmTag}/doc/requirements.txt"
              # echo "Installing AtomVM documentation dependencies (tag: ${atomvmTag})..."
              # curl -sL "$REQUIREMENTS_URL" | pip install -q -r /dev/stdin
            '';
          };
        }
      );
    };
}
