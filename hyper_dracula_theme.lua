-- lua/custom/hyper_dracula.lua
local M = {}

M.setup = function()
  -- Hyper Dracula color palette
  local colors = {
    bg = "#0b1116", -- Hyper background
    fg = "#e0e0e0", -- Foreground
    black = "#010101",
    red = "#ff3333", -- Dracula red
    green = "#a1efe4", -- Dracula cyan/green
    yellow = "#f1fa8c", -- Dracula yellow
    blue = "#62d9ff", -- Dracula blue
    magenta = "#ff79c6", -- Dracula pink/magenta
    cyan = "#8be9fd", -- Dracula cyan
    white = "#f8f8f2", -- Dracula foreground
    brightBlack = "#44475a",
    brightRed = "#ff5555",
    brightGreen = "#50fa7b",
    brightYellow = "#f1fa8c",
    brightBlue = "#62d9ff",
    brightMagenta = "#ff79c6",
    brightCyan = "#8be9fd",
    brightWhite = "#ffffff",
  }

  local highlights = {
    -- Editor
    Normal = { fg = colors.fg, bg = colors.bg },
    NormalFloat = { fg = colors.fg, bg = colors.bg },
    NormalNC = { fg = colors.fg, bg = colors.bg },

    -- Cursor and selection
    Cursor = { fg = colors.bg, bg = colors.cyan },
    CursorLine = { bg = colors.brightBlack },
    CursorColumn = { bg = colors.brightBlack },
    Visual = { bg = colors.brightBlack },
    VisualNOS = { bg = colors.brightBlack },

    -- Line numbers and signs
    LineNr = { fg = colors.brightBlack },
    CursorLineNr = { fg = colors.cyan, bold = true },
    SignColumn = { bg = colors.bg },

    -- Status line
    StatusLine = { fg = colors.white, bg = colors.brightBlack },
    StatusLineNC = { fg = colors.brightBlack, bg = colors.bg },

    -- Search and replace
    Search = { fg = colors.bg, bg = colors.yellow, bold = true },
    IncSearch = { fg = colors.bg, bg = colors.cyan, bold = true },

    -- Syntax highlighting
    Comment = { fg = colors.brightBlack, italic = true },
    String = { fg = colors.green },
    Character = { fg = colors.green },
    Number = { fg = colors.magenta },
    Boolean = { fg = colors.magenta },
    Float = { fg = colors.magenta },
    Constant = { fg = colors.magenta },

    Identifier = { fg = colors.cyan },
    Function = { fg = colors.blue },
    Statement = { fg = colors.magenta },
    Conditional = { fg = colors.magenta },
    Repeat = { fg = colors.magenta },
    Label = { fg = colors.magenta },
    Operator = { fg = colors.cyan },
    Keyword = { fg = colors.magenta },
    Exception = { fg = colors.magenta },

    PreProc = { fg = colors.cyan },
    Include = { fg = colors.magenta },
    Define = { fg = colors.magenta },
    Macro = { fg = colors.cyan },
    PreCondit = { fg = colors.cyan },

    Type = { fg = colors.cyan },
    StorageClass = { fg = colors.magenta },
    Structure = { fg = colors.cyan },
    Typedef = { fg = colors.cyan },

    Special = { fg = colors.magenta },
    SpecialChar = { fg = colors.magenta },
    Tag = { fg = colors.cyan },
    Delimiter = { fg = colors.cyan },
    SpecialComment = { fg = colors.brightBlack, italic = true },
    Debug = { fg = colors.red },

    Todo = { fg = colors.yellow, bold = true },
    Error = { fg = colors.red, bold = true },
    ErrorMsg = { fg = colors.red, bold = true },
    WarningMsg = { fg = colors.yellow, bold = true },
    InfoMsg = { fg = colors.blue },

    -- Diff
    DiffAdd = { fg = colors.green },
    DiffDelete = { fg = colors.red },
    DiffChange = { fg = colors.yellow },
    DiffText = { fg = colors.blue },

    -- Folding
    Folded = { fg = colors.brightBlack, bg = colors.bg },
    FoldColumn = { fg = colors.brightBlack },

    -- Matching brackets
    MatchParen = { fg = colors.yellow, bg = colors.brightBlack, bold = true },

    -- Popup menu
    Pmenu = { fg = colors.fg, bg = colors.brightBlack },
    PmenuSel = { fg = colors.bg, bg = colors.cyan },
    PmenuSbar = { bg = colors.brightBlack },
    PmenuThumb = { bg = colors.cyan },

    -- Vertical split
    VertSplit = { fg = colors.brightBlack },

    -- Spelling
    SpellBad = { fg = colors.red, undercurl = true },
    SpellCap = { fg = colors.yellow, undercurl = true },
    SpellLocal = { fg = colors.cyan, undercurl = true },
    SpellRare = { fg = colors.magenta, undercurl = true },
  }

  for group, hl in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return M
