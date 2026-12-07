---@type vim.lsp.Config
return {
    cmd = { "zls" },
    filetypes = { 'zig' },
    root_markers = { 'zls.json', 'build.zig', '.git' },
    settings = {
        zls = {
            enable_build_on_save = true,
            enable_inlay_hints = true,
            enable_argument_placeholders = false,
            warn_style = true,
            highlight_global_var_declarations = true,
        },
    },
}
