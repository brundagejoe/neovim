return {
    {
        "zbirenbaum/copilot.lua",
        config = function()
            require("copilot").setup({
                -- Add any specific Copilot options you need here
                suggestion = {
                    enabled = true,
                    auto_trigger = true,
                    keymap = {
                        accept_line = "<C-f>",  -- Control + f
                    }
                }
            })
        end,
        -- event = "InsertEnter",  -- Optional: load on entering insert mode
    },
}