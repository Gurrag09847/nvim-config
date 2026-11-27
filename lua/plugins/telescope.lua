return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = function()
    local actions = require "telescope.actions"

    return {
      defaults = {
        prompt_prefix = " ",
        selection_caret = " ",
        path_display = { "smart" },
        -- folders listed in the project's .nvimignore (see lua/config/ignore.lua)
        file_ignore_patterns = require("config.ignore").patterns(),
        mappings = {
          i = {
            -- Tab walks down the results, Shift+Tab back up
            ["<Tab>"] = actions.move_selection_next,
            ["<S-Tab>"] = actions.move_selection_previous,
          },
        },
      },
    }
  end,
  config = function(_, opts)
    require("telescope").setup(opts)

    -- keep the ignore list in sync when you change project inside the session
    require("config.ignore").watch(function(patterns)
      require("telescope.config").values.file_ignore_patterns = patterns
    end)

    -- create a new file from the text typed in the find_files prompt:
    -- missing parent folders are created, the buffer is opened unsaved.
    local action_state = require "telescope.actions.state"
    local actions = require "telescope.actions"

    local function resolve(cwd, text)
      if text:match "^[/\\]" or text:match "^%a:[/\\]" then
        return vim.fs.normalize(text)
      end
      return vim.fs.normalize(vim.fs.joinpath(cwd, text))
    end

    local function create_from_prompt(prompt_bufnr)
      -- read the prompt buffer itself: action_state.get_current_line() only
      -- reflects text that went through Telescope's change events
      local text = vim.trim(vim.api.nvim_buf_get_lines(prompt_bufnr, 0, 1, false)[1] or "")
      if text == "" then
        vim.notify("Create file: type a path in the prompt first", vim.log.levels.WARN)
        return
      end

      local picker = action_state.get_current_picker(prompt_bufnr)
      local cwd = (picker and picker.cwd) or vim.fn.getcwd()
      local path = resolve(cwd, text)

      if vim.fn.isdirectory(path) == 1 then
        vim.notify("Create file: " .. path .. " is a directory", vim.log.levels.WARN)
        return
      end

      local dir = vim.fs.dirname(path)
      if dir and vim.fn.isdirectory(dir) == 0 then
        vim.fn.mkdir(dir, "p")
      end

      actions.close(prompt_bufnr)
      vim.cmd({ cmd = "edit", args = { path } })
      vim.notify("New file: " .. path .. " (saved on :w)")
    end

    local builtin = require "telescope.builtin"
    local find_files = builtin.find_files
    builtin.find_files = function(o)
      o = o or {}
      local user_attach = o.attach_mappings
      o.attach_mappings = function(prompt_bufnr, map)
        map("n", "a", create_from_prompt)
        map("i", "<C-a>", create_from_prompt)
        if user_attach then
          return user_attach(prompt_bufnr, map)
        end
        return true
      end
      return find_files(o)
    end
  end,
}
