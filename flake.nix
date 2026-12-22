{
    inputs.flake.url = "github:fenhl/flake";
    outputs = attrs: attrs.flake.lib {
        devShells = {
            default = { pkgs, ... }: {
                packages = with pkgs; [
                    cargo
                    jdk25
                ];
            };
            flamegraph = { pkgs, ... }: {
                packages = with pkgs; [
                    cargo
                    cargo-flamegraph
                ];
                shellHook = ''
                    while [[ $(rsync --delete -ai wurstmineberg@wurstmineberg.de:/opt/wurstmineberg/world/wurstmineberg/ world/) ]]; do
                        echo 'rsync exited with output, repeating'
                    done
                    cargo flamegraph --package=wurstmapberg-cli --features=flamegraph --profile=flamegraph -- world/world
                    exit
                '';
            };
        };
    };
}
