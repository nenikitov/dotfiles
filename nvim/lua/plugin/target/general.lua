---@module 'lazydev'

local shared = require('shared')

return shared.target({
    tools = {},
    parsers = {
        -- Recommended to be always installed
        'vim',
        'vimdoc',
        'query',
        'markdown',
        'markdown_inline',
        -- Injected into many other languages
        'comment',
        'diff',
        'regex',
    },
    formatters = {
        by_ft = {
            ['*'] = { 'trim_whitespace', 'trim_newlines', 'injected' },
        },
    },
})
