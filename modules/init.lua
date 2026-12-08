vim.cmd.packadd("cfilter") -- quickfix filtering with :Cfilter and :Lfilter

vim.g.markdown_folding = 1

vim.o.number = false
vim.o.winborder = "rounded"
vim.o.numberwidth = 3

vim.o.autocomplete = false
vim.opt.complete = { "w", "o", ".", "b", "u" }
vim.opt.completeopt = { "fuzzy", "noselect", "menuone", "popup" }
vim.o.pummaxwidth = 80
-- vim.o.pummaxheight = 7

vim.o.linebreak = true
vim.o.laststatus = 2
vim.o.statuscolumn = "%l %s %C"
vim.o.statusline = " %f %m%= %y %q %3l:%2c |%3p%% "
vim.o.exrc = true
vim.o.foldmethod = "indent"
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 2
vim.o.timeoutlen = 500
vim.o.colorcolumn = "+0"
vim.o.cursorline = false
vim.opt.formatoptions:append("r")
vim.o.mouse = "a"
vim.o.ignorecase = true
vim.o.smartcase = true
vim.opt.wildignore:append({
  "*.git/*",
  "*.min.*",
  "./result/*",
  "*.map",
  "*.idea",
  "*build/*",
  ".direnv/*",
  "*dist/*",
  "*compiled/*",
  "*tmp/*",
  "*node_modules*",
  "package-lock.json",
  "yarn.lock",
  "./.astro",
})
vim.o.inccommand = "split"
vim.o.signcolumn = "auto:1"
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.foldlevelstart = 99
vim.o.undofile = true
vim.o.grepprg = "rg -H --vimgrep --smart-case"
vim.opt.path:remove("/usr/include")
vim.o.list = true
vim.opt.fillchars:append({ vert = "│" })
vim.opt.fillchars:append({ eob = " " })
vim.opt.listchars = {
  eol = "¬",
  space = " ",
  lead = " ",
  trail = "␣",
  nbsp = "◇",
  tab = "│ ",
  extends = "❯",
  precedes = "❮",
  multispace = "·  ",
  leadmultispace = "│  ",
}

vim.g.mapleader = " "
vim.g.maplocalleader = ","

vim.g.yui_comments = "fade"
vim.cmd.colorscheme("yui")

vim.lsp.enable("denols")
vim.lsp.enable("gopls")
vim.lsp.enable("zls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("eslint")
vim.lsp.enable("lua_ls")
vim.lsp.enable("gleam")

local fzfLua = require("fzf-lua")

fzfLua.setup({
  winopts = {
    height = 0.9,
    preview = {
      layout = "flex",
      flip_columns = 150,
    },
  },
})

fzfLua.register_ui_select()

vim.keymap.set("n", "<leader>ff", fzfLua.files, {
  desc = "fzf-lua files",
})

vim.keymap.set("n", "<leader>fb", fzfLua.buffers, {
  desc = "fzf-lua buffers",
})

vim.keymap.set("n", "<leader>fa", fzfLua.lsp_code_actions, {
  desc = "fzf-lua LSP actions",
})

vim.keymap.set("n", "<leader>fd", fzfLua.lsp_definitions, {
  desc = "fzf-lua LSP definitions",
})

vim.keymap.set("n", "<leader>fl", fzfLua.live_grep_native, {
  desc = "fzf-lua performant version of live_grep",
})

vim.keymap.set("n", "<leader>fv", fzfLua.live_grep_native, {
  desc = "fzf-lua grep_visual",
})

vim.keymap.set("n", "<leader>fp", fzfLua.diagnostics_document, {
  desc = "fzf-lua LSP document diagnostics",
})

vim.keymap.set("n", "<leader>fr", fzfLua.lsp_references, {
  desc = "fzf-lua LSP references",
})

vim.keymap.set("n", "<leader>ft", fzfLua.lsp_typedefs, {
  desc = "fzf-lua LSP type definitions",
})

vim.keymap.set("n", "<leader>fi", fzfLua.lsp_implementations, {
  desc = "fzf-lua LSP implementations",
})

vim.keymap.set("n", "<leader>fs", fzfLua.lsp_document_symbols, {
  desc = "fzf-lua LSP document symbols",
})

vim.keymap.set("n", "<leader>fw", fzfLua.lsp_live_workspace_symbols, {
  desc = "fzf-lua LSP live workspace symbols",
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, {
        autotrigger = false,
      })
    end
  end,
})

-- Manual completion trigger. autotrigger is off above, so ask the server
-- explicitly; falls back to <C-n> when no LSP is attached to the buffer.
local function trigger_completion()
  if vim.bo.omnifunc == "v:lua.vim.lsp.omnifunc" then
    vim.lsp.completion.get()
    return nil
  end
  return "<C-n>"
end

-- <C-Space> reaches Neovim as <C-@> in some terminals, so map both.
vim.keymap.set("i", "<C-Space>", trigger_completion, {
  expr = true,
  desc = "Trigger LSP completion",
})
vim.keymap.set("i", "<C-@>", trigger_completion, {
  expr = true,
  desc = "Trigger LSP completion",
})

vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap)", { desc = "Leap" })
vim.keymap.set({ "x", "o" }, "x", "<Plug>(leap-next-to)", { desc = "Leap next to" })
vim.keymap.set("n", "S", "<Plug>(leap-from-window)", { desc = "Leap from window" })

vim.g.sandwich_no_default_key_mappings = 1

-- add
vim.keymap.set("n", "za", "<Plug>(sandwich-add)", { desc = "Sandwich add operator" })
vim.keymap.set("x", "za", "<Plug>(sandwich-add)", { desc = "Sandwich add in visual mode" })
vim.keymap.set("o", "za", "<Plug>(sandwich-add)", { desc = "Sandwich add in operator pending mode" })

-- delete
vim.keymap.set("n", "zd", "<Plug>(sandwich-delete)", { desc = "Sandwich delete operator" })
vim.keymap.set("x", "zd", "<Plug>(sandwich-delete)", { desc = "Sandwich delete in visual mode" })
vim.keymap.set("n", "zdb", "<Plug>(sandwich-delete-auto)", { desc = "Sandwich auto delete" })

-- replace
vim.keymap.set("n", "zr", "<Plug>(sandwich-replace)", { desc = "Sandwich replace operator" })
vim.keymap.set("x", "zr", "<Plug>(sandwich-replace)", { desc = "Sandwich replace in visual mode" })
vim.keymap.set("n", "zrb", "<Plug>(sandwich-replace-auto)", { desc = "Sandwich auto replace" })

vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = false,
})

if vim.uv.os_uname().sysname == "Darwin" then
  vim.api.nvim_create_user_command("Browse", function(t)
    local args = table.concat(t.fargs, " ")
    vim.fn.system({ "open", args })
  end, {
    desc = "Call the MacOS 'open' utility on the given string",
    nargs = 1,
  })
end

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  pattern = { "Jenkinsfile*" },
  callback = function()
    vim.cmd.setf("groovy")
  end,
  desc = "Set groovy filetype in Jenkinsfile",
})

vim.api.nvim_create_autocmd({ "TermOpen" }, {
  pattern = { "*" },
  callback = function()
    vim.cmd.startinsert()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
  end,
  desc = "Settings for terminal windows",
})

vim.api.nvim_create_autocmd({ "QuickFixCmdPost" }, {
  pattern = { "[^l]*" },
  callback = function()
    vim.cmd.cwindow()
  end,
  desc = "Open the quickfix window",
})

vim.api.nvim_create_autocmd({ "QuickFixCmdPost" }, {
  pattern = { "l*" },
  callback = function()
    vim.cmd.lwindow()
  end,
  desc = "Open the location list window",
})

vim.api.nvim_create_autocmd({ "TextYankPost" }, {
  pattern = { "*" },
  callback = function()
    vim.hl.on_yank({ higroup = "CurSearch", timeout = 300 })
  end,
})

vim.keymap.set("n", "<BS>", "<C-^>", {
  desc = "Switch to most recent buffer",
})

-- The builtin explorer only maps "-" inside directory listings; map it
-- globally so it opens the parent directory from any buffer (see :h dir-mappings).
vim.keymap.set("n", "-", "<Plug>(nvim-dir-up)", {
  desc = "Open parent directory",
})

require("treesitter-context").setup({
  enable = true,
  max_lines = 4,
  multiwindow = true,
})

require("gitsigns").setup()
vim.keymap.set("n", "H", function()
  require("gitsigns").preview_hunk_inline()
end, { desc = "Preview current hunk inline" })
vim.keymap.set("n", "]c", function()
  require("gitsigns").next_hunk()
end, { desc = "Jump to next hunk" })
vim.keymap.set("n", "[c", function()
  require("gitsigns").prev_hunk()
end, { desc = "Jump to previous hunk" })

-- No nerd font in the terminal, so keep diffview on plain text markers.
require("diffview").setup({
  use_icons = false,
  signs = {
    fold_closed = ">",
    fold_open = "v",
    done = "*",
  },
})

local function default_branch()
  local r = vim.system({ "git", "symbolic-ref", "--short", "refs/remotes/origin/HEAD" }, { text = true }):wait()
  if r.code == 0 then
    return (vim.trim(r.stdout):gsub("^origin/", ""))
  end
  -- origin/HEAD not set locally: fall back to whichever of these exists
  for _, name in ipairs({ "main", "master" }) do
    if vim.system({ "git", "show-ref", "--verify", "--quiet", "refs/heads/" .. name }):wait().code == 0 then
      return name
    end
  end
end

vim.keymap.set("n", "<leader>dvm", function()
  local branch = default_branch()
  if not branch then
    vim.notify("Could not determine default branch", vim.log.levels.ERROR)
    return
  end
  vim.cmd(("DiffviewFileHistory --range=%s..HEAD --imply-local"):format(branch))
end, { desc = "DiffviewFileHistory <default branch>..HEAD" })

vim.keymap.set("n", "<leader>dvc", ":DiffviewClose<CR>", {
  desc = "DiffviewClose",
})

-- Terminal
vim.keymap.set("n", "<leader>tv", ":vert term fish<CR>", {
  desc = "Open terminal in a vertical split (to the side)",
})

vim.keymap.set("n", "<leader>tt", ":hor term fish<CR>", {
  desc = "Open terminal in a horizontal split (down)",
})

vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("n", "<leader>w", function()
  vim.cmd("silent update")
end, { desc = "Save file silently" })

-- System clipboard operations
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Copy selection to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+yg_', { desc = "Copy from cursor to end of line to system clipboard" })
vim.keymap.set("n", "<leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste from system clipboard after cursor" })
vim.keymap.set("n", "<leader>P", '"+P', { desc = "Paste from system clipboard before cursor" })
vim.keymap.set("v", "<leader>p", '"+p', { desc = "Paste from system clipboard after selection" })
vim.keymap.set("v", "<leader>P", '"+P', { desc = "Paste from system clipboard before selection" })

vim.keymap.set("n", "]p", ":put<CR>", { desc = "Put register below on a new line" })
vim.keymap.set("n", "[p", ":put!<CR>", { desc = "Put register above on a new line" })

vim.g["conjure#filetypes"] = { "clojure", "fennel", "janet", "scheme", "racket", "lisp" }
vim.g["conjure#log#hud#anchor"] = "SE"
vim.g["conjure#log#hud#width"] = 1
vim.g["conjure#log#wrap"] = true

vim.keymap.set("v", "<leader>gl", function()
  local start_line = vim.fn.line("'<")
  local end_line = vim.fn.line("'>")
  vim.cmd("Git log -L" .. start_line .. "," .. end_line .. ":%")
end, { desc = "Git log for selected line range" })

vim.keymap.set("", "<leader>C", "<Plug>(sad-change-backward)", { desc = "Sad change backward" })
vim.keymap.set("", "<leader>c", "<Plug>(sad-change-forward)", { desc = "Sad change forward" })

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua", lsp_format = "fallback" },
    go = { "gofmt", "goimports" },
    gleam = { "gleam" },
    rust = { "rustfmt" },
    nix = { "nixfmt" },
    typescript = { "biome-organize-imports", "biome", "prettier" },
    typescriptreact = { "biome-organize-imports", "biome", "prettier" },
    javascriptreact = { "biome-organize-imports", "biome", "prettier" },
    janet = { "janet-format" },
    javascript = { "biome-organize-imports", "biome", "prettier" },
    astro = { "prettier" },
    json = { "jq" },
    bash = { "shfmt" },
    xml = { "xmllint" },
    zig = { "zigfmt" },
    markdown = { "prettier", stop_after_first = true },
  },
  default_format_opts = {
    lsp_format = "never",
  },
  format_on_save = {
    timeout_ms = 500,
  },
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

vim.keymap.set("n", "<C-f>", function()
  require("conform").format()
end, {
  desc = "Format the buffer with Conform",
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Start treesitter highlighting",
  callback = function(args)
    if vim.tbl_contains({ "csv", "vimdoc", "gitcommit" }, args.match) then
      return
    end
    pcall(vim.treesitter.start, args.buf)
  end,
})

vim.keymap.set("n", "<leader>r", function()
  vim.ui.input({ prompt = "shell commandline: ", complete = "shellcmdline" }, function(str)
    if str and str ~= "" then
      vim.cmd("noswapfile vnew")
      vim.bo.buftype = "nofile"
      vim.bo.bufhidden = "wipe"
      vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.fn.systemlist(str))
    end
  end)
end)

vim.keymap.set("n", "<leader>cp", function()
  vim.fn.setreg("+", vim.fn.expand("%:p"))
end, { desc = "Copy absolute file path" })

vim.keymap.set("n", "<leader>z", function()
  require("zen-mode").toggle({
    window = {
      width = 0.4,
    },
  })
end, { desc = "Toggle ZenMode" })

-- Scratch buffer
local snacks = require("snacks")

snacks.setup({
  scratch = {
    ft = function()
      if vim.bo.buftype == "" and vim.bo.filetype ~= "" then
        return vim.bo.filetype
      end
      return "text"
    end,
    win = {
      width = 0.6,
      height = 0.6,
    },
  },
})

vim.keymap.set("n", "<leader>.", function()
  snacks.scratch.open({
    file = vim.fn.stdpath("data") .. "/scratch.txt",
    ft = "text",
  })
end, { desc = "Toggle global scratch buffer" })

function FindFuncFd(file)
  local cmdstr = "fd --type file --full-path --color never " .. file
  return vim.fn.systemlist(cmdstr)
end

vim.o.findfunc = "v:lua.FindFuncFd"

vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", require("undotree").open)

vim.keymap.set("n", "<leader>q", ":BufDel!<CR>", { desc = "Delete current buffer and ignore changes" })
vim.keymap.set("n", "<leader>Q", ":BufDelOthers<CR>", { desc = "Delete all listed buffers except current one" })

-- incremental selection treesitter/lsp
vim.keymap.set({ "n", "x", "o" }, "<A-o>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require("vim.treesitter._select").select_parent(vim.v.count1)
  else
    vim.lsp.buf.selection_range(vim.v.count1)
  end
end, { desc = "Select parent treesitter node or outer incremental lsp selections" })

vim.keymap.set({ "n", "x", "o" }, "<A-i>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require("vim.treesitter._select").select_child(vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end, { desc = "Select child treesitter node or inner incremental lsp selections" })

require("octo").setup({
  picker = "fzf-lua",
  file_panel = {
    icons = false,
  },
})
