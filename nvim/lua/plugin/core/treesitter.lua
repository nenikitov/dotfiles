---@module 'lazy'

local shared = require('shared')
local util = require('util')

---@type LazySpec
return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        local treesitter = require('nvim-treesitter')

        local parsers = shared.target.collect('parsers')
        local disable_highlight = shared.target.collect('treesitter').disable_highlight or {}

        -- Install packages
        local installed = treesitter.get_installed()
        local missing = vim.tbl_filter(
            function(parser) return not vim.list_contains(installed, parser) end,
            vim.list.unique(parsers)
        )
        if #missing > 0 then
            treesitter.install(missing)
        end

        util.vim.autocmd({ 'FileType' }, {
            group = util.vim.augroup('ne.plugin.treesitter.start'),
            desc = 'Start treesitter highlighting when a parser is available',
            callback = function(event)
                local buf = event.buf

                local language = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
                if not language or vim.list_contains(disable_highlight, language) then
                    return
                end

                local ok, parser = pcall(vim.treesitter.get_parser, buf, language)
                if not ok or not parser then
                    return
                end

                vim.treesitter.start(buf, language)

                -- TODO: Indent
            end,
        })
    end,
}
