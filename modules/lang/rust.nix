{
    flake.modules.lang.rust = {pkgs, ...}: {
        plugins = {
            lsp.servers.rust_analyzer = {
                enable = true;
                settings = {
                    cargo.features = "all";
                    check.command = "clippy";
                };
                # Handled by the flake.nix of the rust project
                installCargo = false;
                installRustc = false;

                autostart = false;
            };
            conform-nvim.settings.formatters_by_ft.rust = ["rustfmt"];
        };

        extraConfigLuaPost = ''
            if vim.fn.executable("cargo") == 1 and vim.fn.executable("rustc") == 1 then
                vim.lsp.enable("rust_analyzer")
            end
        '';

        extraPackages = [pkgs.rustfmt];
    };
}
