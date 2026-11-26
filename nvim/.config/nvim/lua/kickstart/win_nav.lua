local M = {}

local tmux_cmds = {
  h = 'TmuxNavigateLeft',
  j = 'TmuxNavigateDown',
  k = 'TmuxNavigateUp',
  l = 'TmuxNavigateRight',
}

local function first_non_neotree_window()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) then
      local ft = vim.api.nvim_buf_get_option(vim.api.nvim_win_get_buf(win), 'filetype')
      if ft ~= 'neo-tree' then
        return win
      end
    end
  end
end

---@param direction string h|j|k|l
function M.smart(direction)
  local start_win = vim.api.nvim_get_current_win()
  local start_ft = vim.bo.ft

  vim.cmd('wincmd ' .. direction)
  if vim.api.nvim_get_current_win() ~= start_win then
    return
  end

  if start_ft == 'neo-tree' then
    local ok, prior = pcall(require('neo-tree').get_prior_window, { 'neo-tree' })
    if ok and prior and vim.api.nvim_win_is_valid(prior) then
      vim.api.nvim_set_current_win(prior)
      return
    end

    local target = first_non_neotree_window()
    if target then
      vim.api.nvim_set_current_win(target)
      return
    end

    local fallbacks = {
      h = { 'l', 'j', 'k' },
      l = { 'h', 'j', 'k' },
      j = { 'l', 'h', 'k' },
      k = { 'l', 'h', 'j' },
    }

    for _, alt in ipairs(fallbacks[direction] or { 'l', 'h' }) do
      vim.cmd('wincmd ' .. alt)
      if vim.bo.ft ~= 'neo-tree' then
        return
      end
    end

    vim.api.nvim_set_current_win(start_win)
    return
  end

  if vim.env.TMUX and tmux_cmds[direction] then
    vim.cmd(tmux_cmds[direction])
  end
end

return M
