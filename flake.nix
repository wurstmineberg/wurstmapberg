{
    inputs.flake.url = "github:fenhl/flake";
    outputs = attrs: attrs.flake.lib {
        devShells = {
            default = { pkgs, ... }: {
                packages = with pkgs; [
                    cargo
                    cargo-flamegraph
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
                    rsync --delete -ai world/world/ world-small/ --exclude dimensions/minecraft
                    for dim in overworld the_nether the_end; do
                        mkdir -p world-small/dimensions/minecraft/$dim/region
                        for z in 0 -1; do
                            for x in 0 -1; do
                                cp world/world/dimensions/minecraft/$dim/region/r.$x.$z.mca world-small/dimensions/minecraft/$dim/region/r.$x.$z.mca
                            done
                        done
                    done
                    cargo flamegraph --package=wurstmapberg-cli --features=flamegraph --profile=flamegraph -- world-small
                    exit
                '';
            };
        };
    };
}
