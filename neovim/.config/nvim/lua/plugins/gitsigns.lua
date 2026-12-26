return {
    specs = {
        {
            src = 'https://github.com/lewis6991/gitsigns.nvim',
        },
        {
            src = 'https://github.com/nvim-lua/plenary.nvim',
        },
    },
    setup = function()
        require('gitsigns').setup({
            signs = {
                add = { text = '│' },
                change = { text = '│' },
                delete = { text = '│' },
                topdelete = { text = '│' },
                changedelete = { text = '│' },
                untracked = { text = '│' },
            },
            signcolumn = true,
            numhl = false,
            blame_formatter = function(_, info, ctx)
                return {
                    { info.abbrev_sha, ctx.hash_hl_group },
                    { ' ' },
                    { os.date('%d.%m.%Y', info.author_time), 'Comment' },
                    { ' ' },
                    { info.author },
                },
                    false
            end,
        })

        vim.keymap.set('n', '<leader>b', function()
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == 'gitsigns-blame' then
                    vim.api.nvim_win_close(win, true)
                    return
                end
            end
            vim.cmd.Gitsigns('blame')
        end, { desc = 'Toggle blame' })

        vim.api.nvim_create_autocmd('FileType', {
            pattern = 'gitsigns-blame',
            callback = function(args)
                vim.keymap.set('n', 'y', function()
                    local first_line = vim.fn.getline(vim.fn.search('^[┍╺]', 'bcnW'))
                    local hash = vim.fn.matchstr(first_line, [[\x\{7,}]])
                    vim.fn.setreg('+', hash)
                    vim.notify('Copied ' .. hash)
                end, { buffer = args.buf, nowait = true, desc = 'Copy commit hash' })
            end,
        })
    end,
}
