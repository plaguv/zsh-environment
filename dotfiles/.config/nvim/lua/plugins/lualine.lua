return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nickkadutskyi/jb.nvim" },
    opts = function()
        local theme = vim.deepcopy(require("lualine.themes.jb"))
        local branch_color = theme.normal.z
        for _, colors in pairs(theme) do
            colors.a = colors.z
            colors.z = branch_color
        end

        return {
            options = {
                theme = theme,
                globalstatus = true,
                section_separators = "",
                component_separators = "",
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "diff", "diagnostics" },
                lualine_z = { "branch" },
            },
        }
    end,
}
