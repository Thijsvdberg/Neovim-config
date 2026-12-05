return {
    "seblyng/roslyn.nvim",
    ft = "cs",
    version = "v1.*",
    config = function()
        require("roslyn").setup({
            cmd = {
                "roslyn",
                "--stdio",
                "--logLevel=Information",
                "--extensionLogDirectory=" .. vim.fs.normalize(vim.lsp.get_log_path()),
            },
            config = {
                capabilities = vim.lsp.protocol.make_client_capabilities(),

                settings = {
                    ["csharp|background_analysis"] = {
                        dotnet_analyzer_diagnostics_scope = "openFiles",
                        dotnet_compiler_diagnostics_scope = "fullSolution",
                    },
                },
            },
        })
    end,
}
