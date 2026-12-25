---@module 'lazy'

local util = require('util')

---@type LazySpec
return {
    'monaqa/dial.nvim',
    main = 'dial.config',
    event = 'VeryLazy',
    config = function()
        local augend = require('dial.augend')

        require('dial.config').augends:register_group({
            default = {
                augend.integer.alias.decimal,
                augend.integer.alias.decimal_int,
                augend.integer.new({ radix = 2, prefix = '0b', case = 'upper', natural = true }),
                augend.integer.new({ radix = 8, prefix = '0o', case = 'upper', natural = true }),
                augend.integer.new({ radix = 16, prefix = '0x', case = 'upper', natural = true }),
                augend.date.alias['%Y/%m/%d'],
                augend.date.alias['%m/%d'],
                augend.date.alias['%H:%M'],
                augend.hexcolor.new({ case = 'upper' }),
                augend.semver.alias.semver,
                augend.constant.alias.bool,
                augend.constant.alias.Bool,
                augend.constant.alias.alpha,
                augend.constant.alias.en_weekday,
                augend.constant.alias.en_weekday_full,
            },
        })
    end,
    keys = {
        util.map
            :k('<C-a>', 'increment')
            :bind('n', function() require('dial.map').manipulate('increment', 'normal') end)
            :set(),
        util.map
            :k('<C-x>', 'decrement')
            :bind('n', function() require('dial.map').manipulate('decrement', 'normal') end)
            :set(),
        util.map
            :k('g<C-a>', 'increment')
            :bind('n', function() require('dial.map').manipulate('increment', 'gnormal') end)
            :set(),
        util.map
            :k('g<C-x>', 'decrement')
            :bind('n', function() require('dial.map').manipulate('decrement', 'gnormal') end)
            :set(),
        util.map
            :k('<C-a>', 'increment')
            :bind('x', function() require('dial.map').manipulate('increment', 'visual') end)
            :set(),
        util.map
            :k('<C-x>', 'decrement')
            :bind('x', function() require('dial.map').manipulate('decrement', 'visual') end)
            :set(),
        util.map
            :k('g<C-a>', 'increment')
            :bind('x', function() require('dial.map').manipulate('increment', 'gvisual') end)
            :set(),
        util.map
            :k('g<C-x>', 'decrement')
            :bind('x', function() require('dial.map').manipulate('decrement', 'gvisual') end)
            :set(),
    },
}
