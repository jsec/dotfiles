return {
    specs = {
        {
            src = 'https://github.com/saghen/blink.cmp',
            version = vim.version.range('1.*'),
        },
    },
    setup = function()
        local opts = {
            keymap = {
                preset = 'default',
                ['<CR>'] = { 'select_and_accept', 'fallback' },
            },
            appearance = {
                nerd_font_variant = 'mono',
            },
            completion = {
                documentation = {
                    auto_show = true,
                    window = { border = 'rounded' },
                },
                menu = {
                    border = 'rounded',
                    draw = {
                        columns = {
                            { 'kind_icon', 'label', gap = 1 },
                            { 'kind' },
                        },
                        components = {
                            label = {
                                text = function(item)
                                    return item.label
                                end,
                                highlight = 'CmpItemAbbr',
                            },
                            kind = {
                                text = function(item)
                                    return item.kind
                                end,
                                highlight = function(ctx)
                                    return ctx.kind_hl
                                end,
                            },
                        },
                    },
                },
            },
            sources = {
                default = { 'lsp', 'path', 'buffer' },
            },
            fuzzy = { implementation = 'prefer_rust_with_warning' },
        }

        require('blink.cmp').setup(opts)
    end,
}
