---@module 'lazy'
---@module 'nvim-surround'

---@type LazySpec
return {
    'kylechui/nvim-surround',
    event = 'VeryLazy',
    -- TODO: Figure out Partial<T>
    ---@diagnostic disable: missing-fields
    ---@type options
    opts = {
        move_cursor = 'sticky'
    },
}
