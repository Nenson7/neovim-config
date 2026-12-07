---@type vim.lsp.Config
return {
    cmd = { "svelteserver", "--stdio" },
    filetypes = { "svelte" },
    root_markers = { "svelte.config.js", "svelte.config.mjs", "svelte.config.ts", "package.json", ".git" },
    on_attach = function(client)
        vim.api.nvim_create_autocmd("BufWritePost", {
            group = vim.api.nvim_create_augroup("svelte_ts_js_sync", { clear = true }),
            pattern = { "*.js", "*.ts" },
            callback = function(ctx)
                if not client:is_stopped() then
                    client:notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
                end
            end,
        })
    end,
}
