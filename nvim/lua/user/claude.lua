local M = {}
local DOCKER_COMMAND = "docker-compose -f ~/Code/flow/api/debug/docker-compose.claude.yml run --rm claude-assistant"

-- Give the terminal buffer a stable name so we can find it again.
local BUF_NAME = "ClaudeREPL"
local state = {
  buf = nil,
  win = nil,
}

local function find_buf_by_name(name)
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(b) and vim.api.nvim_buf_get_name(b):match(name .. "$") then
      return b
    end
  end
  return nil
end

local function open_vsplit_with_buf(buf)
  -- Create a vertical split on the right and put the buffer there.
  vim.cmd("botright vsplit")
  state.win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(state.win, buf)

  -- Optional: size the split
  vim.cmd("vertical resize 90")

  -- Enter terminal-mode insert
  vim.cmd("startinsert")
end

function M.open()
  -- If the buffer already exists, just show it.
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    -- If it already has a window, jump to it.
    for _, w in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(w) == state.buf then
        vim.api.nvim_set_current_win(w)
        vim.cmd("startinsert")
        return
      end
    end
    open_vsplit_with_buf(state.buf)
    return
  end

  -- Maybe it exists from earlier but state was lost (e.g., reload config)
  local existing = find_buf_by_name(BUF_NAME)
  if existing then
    state.buf = existing
    open_vsplit_with_buf(state.buf)
    return
  end

  -- Otherwise: create it and start the job
  vim.cmd("botright vsplit")
  state.win = vim.api.nvim_get_current_win()
  vim.cmd("enew")
  state.buf = vim.api.nvim_get_current_buf()

  -- Name it so we can find it later
  vim.api.nvim_buf_set_name(state.buf, BUF_NAME)

  -- Start terminal job in this buffer
  vim.fn.termopen(DOCKER_COMMAND, {
    on_exit = function()
      -- If the process exits, keep the buffer but you’ll see [Process exited ...]
      -- You can choose to clear state.buf here if you want auto-restart behavior.
    end,
  })

  vim.cmd("startinsert")
end

function M.hide()
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    -- If it’s visible in a window, close that window (buffer stays alive)
    for _, w in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(w) == state.buf then
        vim.api.nvim_win_close(w, true) -- closes window, not buffer
        return
      end
    end
  end
end

function M.toggle()
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    for _, w in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(w) == state.buf then
        vim.api.nvim_win_close(w, true)
        return
      end
    end
  end
  M.open()
end

return M

