local function has_config(file_list, ctx)
    return vim.fs.find(file_list, { path = ctx.filename, upward = true })[1]
end

local function has_ruff_config(ctx)
    return has_config({ 'pyproject.toml', 'ruff.toml', '.ruff.toml' }, ctx)
end

return {
    specs = {
        {
            src = 'https://github.com/stevearc/conform.nvim',
        },
    },
    setup = function()
        require('conform').setup({
            formatters_by_ft = {
                javascript = { 'eslint', 'oxfmt' },
                javascriptreact = { 'eslint', 'oxfmt' },
                json = { 'oxfmt', 'jq', stop_after_first = true },
                lua = { 'stylua' },
                typescript = { 'eslint', 'oxfmt' },
                typescriptreact = { 'eslint', 'oxfmt' },
                go = { 'gofmt', 'goimports' },
                sql = { 'sqlfluff', 'sqlfmt' },
                python = {
                    'ruff_fix',
                    'ruff_format',
                    'ruff_organize_imports',
                },
                ['_'] = { 'trim_whitespace', lsp_format = 'prefer' },
            },
            formatters = {
                eslint = {
                    condition = function(_, ctx)
                        return has_config({ 'eslint.config.js' }, ctx)
                    end,
                },
                oxfmt = {
                    condition = function(_, ctx)
                        return has_config(
                            { '.oxfmtrc.json', '.oxfmtrc.jsonc', 'oxfmt.config.ts' },
                            ctx
                        )
                    end,
                },
                stylua = {
                    condition = function(_, ctx)
                        return has_config({ 'stylua.toml', '.stylua.toml' }, ctx)
                    end,
                },
                sqlfluff = {
                    condition = function(_, ctx)
                        return has_config({ '.sqlfluff' }, ctx)
                    end,
                },
                sqlfmt = {
                    condition = function(_, ctx)
                        return has_config({ 'dbt_project.yml' }, ctx)
                    end,
                    inherit = false,
                    command = 'uv',
                    args = { 'run', 'sqlfmt', '-' },
                },
                ruff_fix = {
                    condition = function(_, ctx)
                        return has_ruff_config(ctx)
                    end,
                },
                ruff_format = {
                    condition = function(_, ctx)
                        return has_ruff_config(ctx)
                    end,
                },
                ruff_organize_imports = {
                    condition = function(_, ctx)
                        return has_ruff_config(ctx)
                    end,
                },
            },
            default_format_opts = { lsp_format = 'fallback' },
            format_on_save = function(bufnr)
                local oxlint = vim.lsp.get_clients({ bufnr = bufnr, name = 'oxlint' })[1]
                if oxlint then
                    oxlint:request_sync('workspace/executeCommand', {
                        command = 'oxc.fixAll',
                        arguments = { { uri = vim.uri_from_bufnr(bufnr) } },
                    }, 1000, bufnr)

                    local formatters, lsp = require('conform').list_formatters_to_run(bufnr)
                    if #formatters == 0 and not lsp then
                        return
                    end
                end
                return { timeout_ms = 1000 }
            end,
        })
    end,
}
