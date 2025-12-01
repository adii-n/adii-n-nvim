-- lua/custom/termkeymaps.lua
local Terminal = require("toggleterm.terminal").Terminal

local opts = { noremap = true, silent = true }
local map = vim.keymap.set

-- ===============================
-- Terminal slots
-- ===============================
local slots = { left = nil, right = nil }
local order = { "left", "right" }
local current_slot = nil

-- ===============================
-- Terminal Helpers
-- ===============================
-- Get the current window of a Terminal object
local function get_terminal_window(term)
  if term.window and vim.api.nvim_win_is_valid(term.window) then
    return term.window
  end
  local bufnr = term.bufnr
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_buf(win) == bufnr then
      term.window = win
      return win
    end
  end
  return nil
end

-- Open or focus a terminal in a slot
local function open_terminal_slot(slot)
  if not slots[slot] then
    local term = Terminal:new({ direction = "horizontal", start_in_insert = true })
    term:toggle()
    slots[slot] = term
  else
    local win = get_terminal_window(slots[slot])
    if win then
      vim.api.nvim_set_current_win(win)
      -- Ensure we're in insert mode
      if vim.fn.mode() ~= "t" then
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true), "n", true)
        vim.api.nvim_feedkeys("i", "n", true)
      end
    else
      slots[slot]:toggle()
    end
  end
  current_slot = slot
end

-- Dynamically update current_slot from cursor window
local function update_current_terminal_slot_from_cursor()
  local win = vim.api.nvim_get_current_win()
  for slot, term in pairs(slots) do
    if term and term.bufnr and vim.api.nvim_win_is_valid(win) then
      if vim.api.nvim_win_get_buf(win) == term.bufnr then
        current_slot = slot
        return slot
      end
    end
  end
  return current_slot
end

-- Move to adjacent terminal (left or right)
local function move_terminal(dir)
  local slot = update_current_terminal_slot_from_cursor()
  if not slot then
    return
  end

  -- If at left and going left, do nothing
  if slot == "left" and dir == "left" then
    return
  end

  -- If at right and going right, do nothing
  if slot == "right" and dir == "right" then
    return
  end

  -- Move to the other slot
  local target_slot = (slot == "left") and "right" or "left"
  open_terminal_slot(target_slot)
end

-- Close current terminal
local function close_terminal()
  local slot = update_current_terminal_slot_from_cursor()
  if slot and slots[slot] then
    slots[slot]:toggle()
    slots[slot] = nil
    current_slot = nil
  end
end

-- ===============================
-- Nested Nvim Handler
-- ===============================
-- If we're in a nested nvim session (inside a terminal), send files to parent
if vim.env.NVIM then
  -- Send file opening to parent nvim via RPC
  local function send_to_parent(file)
    local parent_addr = vim.env.NVIM
    local ok, client_id = pcall(function()
      return vim.fn.sockconnect("pipe", parent_addr, { rpc = true })
    end)
    if ok and client_id > 0 then
      vim.rpc_notify(client_id, "nvim_command", "edit " .. file)
      close_terminal()
    end
  end

  -- Override the edit command
  vim.api.nvim_create_autocmd("BufReadCmd", {
    pattern = "*",
    callback = function(args)
      if vim.env.NVIM then
        send_to_parent(args.file)
        return true
      end
    end,
  })
end

-- ===============================
-- Tree Helpers
-- ===============================
local function is_neo_tree()
  return vim.bo.filetype == "neo-tree"
end

local function focus_tree()
  require("neo-tree.command").execute({ action = "focus" })
end

local function focus_editor_from_tree()
  if is_neo_tree() then
    vim.cmd("wincmd l")
  end
end

-- ===============================
-- Editor Keymaps
-- ===============================
map("n", "<A-Down>", function()
  open_terminal_slot("left")
end, opts)

map("n", "<A-Up>", function()
  -- No-op in editor mode
end, opts)

map("n", "<A-Left>", function()
  if not is_neo_tree() then
    focus_tree()
  end
end, opts)

map("n", "<A-Right>", function()
  if is_neo_tree() then
    focus_editor_from_tree()
  end
end, opts)

-- ===============================
-- Tab Keymaps
-- ===============================
map("n", "gn", function()
  vim.cmd("tabnext")
end, opts)

map("n", "gp", function()
  vim.cmd("tabprevious")
end, opts)

-- ===============================
-- Terminal Keymaps
-- ===============================
map("t", "<A-Up>", function()
  -- Find first non-terminal window
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local buftype = vim.api.nvim_buf_get_option(buf, "buftype")
    if buftype ~= "terminal" then
      vim.api.nvim_set_current_win(win)
      return
    end
  end
end, opts)

map("t", "<A-Left>", function()
  move_terminal("left")
end, opts)

map("t", "<A-Right>", function()
  move_terminal("right")
end, opts)

map("t", "<A-BS>", function()
  close_terminal()
end, opts)

-- ===============================
-- Terminal Mode Only Autocmd
-- ===============================
-- Force terminal to always be in insert/terminal mode
vim.api.nvim_create_autocmd("TermOpen", {
  callback = function()
    vim.cmd("startinsert")
  end,
})

-- If user tries to enter normal mode in terminal, go back to insert
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    if vim.bo.buftype == "terminal" and vim.fn.mode() ~= "t" then
      vim.cmd("startinsert")
    end
  end,
})
