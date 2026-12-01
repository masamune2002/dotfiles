local M = {}

M.workflows = {
  steam = {
    dir = "media/games",
    template = "game.md",
    desc = "Game note (Steam/general)",
    on_apply = function()
      local title = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t:r")
      local curl = require("plenary.curl")
      local res = curl.get("https://store.steampowered.com/api/storesearch/", {
        query = { term = title, l = "en", cc = "US" },
      })
      if res.status == 200 then
        local data = vim.fn.json_decode(res.body)
        if data.total and data.total > 0 then
          local app = data.items[1]
          local url = "https://store.steampowered.com/app/" .. app.id
          local link = "[" .. title .. " on Steam](" .. url .. ")"
          -- Find the "## About" line and insert the link after it
          local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
          for i, line in ipairs(lines) do
            if line:match("^## About") then
              vim.api.nvim_buf_set_lines(0, i, i, false, { link })
              return
            end
          end
          -- Fallback: insert at cursor if no About section found
          vim.api.nvim_put({ link }, "l", true, true)
          return
        end
      end
      vim.notify("Could not find game on Steam", vim.log.levels.WARN)
    end,
  },
  definition = {
    dir = "media/concepts",
    template = "concept.md",
    desc = "Concept Definition"
  },
  movie = {
    dir = "media/movies",
    template = "movie.md",
    desc = "Movie note",
  },
  book = {
    dir = "media/books",
    template = "book.md",
    desc = "Book note",
  },
}

function M.run(name, bufnr)
  local wf = M.workflows[name]
  if not wf then
    vim.notify("Unknown workflow: " .. name, vim.log.levels.ERROR)
    return
  end

  -- Switch to the target buffer first (in case Telescope changed it)
  if bufnr then
    vim.api.nvim_set_current_buf(bufnr)
  end

  local vault = vim.fn.expand("~/Documents/Notes")
  local target_dir = vault .. "/" .. wf.dir

  vim.fn.mkdir(target_dir, "p")

  local src = vim.api.nvim_buf_get_name(0)
  if src == "" then
    vim.notify("Buffer has no file. Save first with :w <name>", vim.log.levels.WARN)
    return
  end

  local filename = vim.fn.fnamemodify(src, ":t")
  local dest = target_dir .. "/" .. filename

  if src ~= dest then
    os.rename(src, dest)
    vim.cmd("edit " .. vim.fn.fnameescape(dest))
    local old_buf = vim.fn.bufnr(src)
    if old_buf ~= -1 then
      vim.cmd("bwipeout " .. old_buf)
    end
  end

  vim.bo.modifiable = true
  vim.cmd("ObsidianTemplate " .. wf.template)

  if wf.on_apply then
    wf.on_apply()
  end

  vim.notify("Workflow '" .. name .. "' applied", vim.log.levels.INFO)
end

function M.pick()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")
  local conf = require("telescope.config").values

  local target_buf = vim.api.nvim_get_current_buf()

  local entries = {}
  for name, wf in pairs(M.workflows) do
    table.insert(entries, {
      name = name,
      desc = wf.desc or "",
    })
  end
  table.sort(entries, function(a, b) return a.name < b.name end)

  pickers.new({}, {
    prompt_title = "Workflows",
    finder = finders.new_table({
      results = entries,
      entry_maker = function(entry)
        local display = entry.name .. "  " .. entry.desc
        return {
          value = entry.name,
          display = display,
          ordinal = entry.name .. " " .. entry.desc,
        }
      end,
    }),
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()
        actions.close(prompt_bufnr)
        M.run(selection.value, target_buf)
      end)
      return true
    end,
  }):find()
end

return M
