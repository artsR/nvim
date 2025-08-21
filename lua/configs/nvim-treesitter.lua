local parsers = require("nvim-treesitter.parsers")

-- Get all installed languages from nvim-treesitter
local all_langs = {}
for lang, _ in pairs(parsers.get_parser_configs()) do
  table.insert(all_langs, lang)
end

-- Create disable list: all except solidity
local disable_indent = {}
for _, lang in ipairs(all_langs) do
  if lang ~= "solidity" then
    table.insert(disable_indent, lang)
  end
end

return {
  ensure_installed = {
    "bash",
    "javascript",
    "lua",
    "luadoc",
    "markdown",
    "markdown_inline",
    "printf",
    "python",
    "query",
    "regex",
    "solidity",
    "vim",
    "vimdoc",
    -- add other languages you want installed
  },
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
    disable = disable_indent, -- disables indent for all but solidity
  },
}
