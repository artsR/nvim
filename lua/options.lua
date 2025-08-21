require "nvchad.options"

-- add yours here!

local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
--
local g = vim.g

local cmd = vim.cmd

vim.opt.autochdir = true
vim.opt.relativenumber = true

if g.neovide then

  g.shell = "/usr/bin/zsh"
  g.neovide_window_blurred = true
  g.neovide_floating_blur_amount_x = 3.0
  g.neovide_floating_blur_amount_y = 3.0

  g.neovide_opacity = 0.60
  g.neovide_floating_corner_radius = 1.0
  g.neovide_floating_shadow = true
  g.neovide_floating_z_height = 10
  g.neovide_light_angle_degrees = 45
  g.neoivde_light_radius = 5

  g.guifont = "ComicShannsMono Nerd Font:h12"
  g.neovide_remember_window_size = true

  g.neovide_cursor_vfx_mode = "railgun"
  -- g.neovide_cursor_vfx_particle_lifetime = 1.2
  -- g.neovide_cursor_vfx_particle_density = 3.0

  g.neovide_cursor_animate_command_line = true
  g.neovide_cursor_animate_in_insert_mode = true
  g.neovide_scroll_animation_far_lines = 1
  g.neovide_hide_mouse_when_typing = true

  g.neovide_fullscreen = false

else
  -- cmd [[
  --   highlight Normal guibg=none
  --   highlight NonText guibg=none
  --   highlight Normal ctermbg=none
  --   highlight NonText ctermbg=none
  --   highlight LineNr guibg=none guifg=#555555
  -- ]]

end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "solidity",
  callback = function()
    vim.opt_local.tabstop = 4      -- number of spaces tabs count for
    vim.opt_local.shiftwidth = 4   -- number of spaces to use for each step of (auto)indent
    vim.opt_local.softtabstop = 4  -- number of spaces per tab when editing
    vim.opt_local.expandtab = true -- convert tabs to spaces
  end,
})
