return {
	"folke/tokyonight.nvim",
  lazy = false,
	priority = 1000, -- make sure to load this before all the other start plugins
	config = function()
    local bg_highlight = "#143652"
    local bg_search = "#0A64AC"
    local bg_visual = "#275378"
    local fg = "#CBE0F0"
    local fg_dark = "#B4D0E9"
    local fg_gutter = "#627E97"
    local border = "#547998"

    local diff_add_bg = "#135b24"
    local diff_delete_bg = "#7e2323"

    require("tokyonight").setup({
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      style = "storm",
      on_colors = function(colors)
        colors.bg_highlight = bg_highlight
        colors.bg_search = bg_search
        colors.bg_visual = bg_visual
        colors.border = border
        colors.fg = fg
        colors.fg_dark = fg_dark
        colors.fg_float = fg
        colors.fg_gutter = fg_gutter
        colors.fg_sidebar = fg_dark
      end,
      on_highlights = function(hl, colors)
        hl.DiffAdd = {
          bg = diff_add_bg,
        }
        hl.DiffDelete = {
          bg = diff_delete_bg,
        }
        hl.DiffChange = {
          bg = diff_add_bg,
        }
      end,
    })
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        vim.cmd("colorscheme tokyonight")
      end,
    })
	end,
}
