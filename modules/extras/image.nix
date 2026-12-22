{
    flake.modules.extras.image = {
        config,
        lib,
        ...
    }: {
        plugins.image = {
            enable = true;
            # image.nvim errors on require when stdout is not a tty (headless, pipes),
            # which aborts the rest of init.lua
            callSetup = false;
            luaConfig.content = ''
                if vim.uv.guess_handle(1) == "tty" then
                    require("image").setup(${lib.nixvim.toLuaObject config.plugins.image.settings})
                end
            '';
            settings = {
                backend = "kitty";
                max_height_window_percentage.__raw = "math.huge";
                max_width = 100;
                max_width_window_percentage.__raw = "math.huge";
                window_overlap_clear_enabled = true;
                window_overlap_clear_ft_ignore = [
                    "cmp_menu"
                    "cmp_docs"
                    ""
                ];
                integrations.markdown = {
                    enabled = true;
                    clear_in_insert_mode = true;
                    only_render_image_at_cursor = true;
                    only_render_image_on_cursor_mode = "popup";
                };
            };
        };
    };
}
