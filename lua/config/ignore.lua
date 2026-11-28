-- Per-project ignore list for the fuzzy finder.
--
-- Drop a `.nvimignore` file in the project root (git root if there is one):
--
--   # folders the picker should never walk into
--   assets
--   dist/
--   vendor/generated
--
--   # file types and globs (`*` = any characters, `?` = one character)
--   *.png
--   *.min.js
--   testdata/*
--
-- One pattern per line, `#` starts a comment, trailing slashes are optional.
-- A line without glob characters hides that folder (or file, e.g. `LICENSE`).
-- The patterns are handed to Telescope as `file_ignore_patterns`.
local M = {}

local roots = {}

local function project_root(cwd)
  local out = vim.fn.systemlist { "git", "-C", cwd, "rev-parse", "--show-toplevel" }
  if vim.v.shell_error == 0 and out[1] and out[1] ~= "" then
    return out[1]
  end
  return cwd
end

-- Escape Lua-pattern magic characters.
local magic = {
  ["^"] = true,
  ["$"] = true,
  ["("] = true,
  [")"] = true,
  ["%"] = true,
  ["."] = true,
  ["["] = true,
  ["]"] = true,
  ["+"] = true,
  ["-"] = true,
}

-- `*.png` -> `.*%.png`, `app?.js` -> `app.%.js`; separators match both slashes
-- (Telescope matches these against full paths, which use `\` on Windows).
local function glob_to_pattern(glob)
  local out = {}
  for char in glob:gmatch "." do
    if char == "*" then
      out[#out + 1] = ".*"
    elseif char == "?" then
      out[#out + 1] = "."
    elseif char == "/" or char == "\\" then
      out[#out + 1] = "[\\/]"
    elseif magic[char] then
      out[#out + 1] = "%" .. char
    else
      out[#out + 1] = char
    end
  end
  return table.concat(out)
end

-- "assets" / "vendor/generated" -> `assets` / `vendor[\/]generated`
local function path_pattern(entry)
  local parts = {}
  for piece in entry:gmatch "[^/\\]+" do
    parts[#parts + 1] = glob_to_pattern(piece)
  end
  if #parts == 0 then
    return nil
  end
  return table.concat(parts, "[\\/]")
end

-- One line can produce several patterns (a plain name hides both a folder and
-- a file with that name).
local function to_patterns(entry)
  local dir_only = entry:find "[/\\]$" ~= nil
  local base = path_pattern((entry:gsub("[/\\]+$", "")))
  if not base then
    return {}
  end

  -- glob line: `*.png` stops at the end of the path, `dist/*` covers contents
  if entry:find "[*?]" then
    if dir_only then
      return { base .. "[\\/]" }
    elseif entry:match "[*?]$" then
      return { base }
    end
    return { base .. "$" }
  end

  local patterns = { base .. "[\\/]" }
  if not dir_only then
    patterns[#patterns + 1] = "[\\/]" .. base .. "$"
    patterns[#patterns + 1] = "^" .. base .. "$"
  end
  return patterns
end

function M.patterns()
  local cwd = vim.fn.getcwd()
  roots[cwd] = roots[cwd] or project_root(cwd)

  local patterns = {}
  local ok, lines = pcall(vim.fn.readfile, roots[cwd] .. "/.nvimignore")
  if ok then
    for _, line in ipairs(lines) do
      local entry = vim.trim(line)
      if entry ~= "" and not entry:match "^#" then
        vim.list_extend(patterns, to_patterns(entry))
      end
    end
  end

  return patterns
end

-- Re-read the ignore list when the working directory changes, so switching
-- projects picks up that project's `.nvimignore`.
function M.watch(on_change)
  vim.api.nvim_create_autocmd({ "DirChanged", "BufEnter" }, {
    group = vim.api.nvim_create_augroup("UserNvimIgnore", { clear = true }),
    callback = function()
      on_change(M.patterns())
    end,
  })
end

return M
