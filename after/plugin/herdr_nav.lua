-- herdr <-> Neovim split navigation (Ctrl+h/j/k/l)
--
-- Vendored from vim-herdr-navigation (editor/nvim.lua):
--   https://github.com/paulbkim-dev/vim-herdr-navigation
--
-- Lives in after/plugin so it loads AFTER vim-tmux-navigator's plugin/,
-- overriding that plugin's <C-h/j/k/l> maps. Behaviour by environment:
--   * inside herdr -> at a split edge, hand off to `herdr pane focus`
--   * inside tmux  -> at a split edge, defer to vim-tmux-navigator (unchanged)
--   * neither      -> plain wincmd, movement just stops at the edge
--
-- The herdr side of this lives in ~/.config/herdr/config.toml ([[keys.command]]
-- entries bound to vim-herdr-navigation.*).

local function nav(wincmd, dir)
  local prev = vim.api.nvim_get_current_win()
  vim.cmd("wincmd " .. wincmd)
  if vim.api.nvim_get_current_win() ~= prev then
    return -- moved within Neovim
  end
  -- At a split edge: cross into the surrounding multiplexer.
  if vim.env.HERDR_PANE_ID and vim.env.HERDR_PANE_ID ~= "" then
    local herdr = vim.env.HERDR_BIN_PATH
    if herdr == nil or herdr == "" then
      herdr = "herdr"
    end
    vim.fn.system({ herdr, "pane", "focus", "--direction", dir, "--current" })
  elseif vim.env.TMUX and vim.env.TMUX ~= "" then
    local tmux = { left = "Left", down = "Down", up = "Up", right = "Right" }
    pcall(vim.cmd, "TmuxNavigate" .. tmux[dir])
  end
end

local function map(lhs, wincmd, dir, desc)
  vim.keymap.set("n", lhs, function()
    nav(wincmd, dir)
  end, { silent = true, noremap = true, desc = desc })
end

map("<C-h>", "h", "left", "Navigate left (vim/herdr)")
map("<C-j>", "j", "down", "Navigate down (vim/herdr)")
map("<C-k>", "k", "up", "Navigate up (vim/herdr)")
map("<C-l>", "l", "right", "Navigate right (vim/herdr)")
