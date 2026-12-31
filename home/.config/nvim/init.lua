--==============================================================================
-- Basic Settings
--==============================================================================
vim.opt.encoding        = "utf-8"
vim.opt.fileencoding    = "utf-8"

vim.opt.number          = true
vim.opt.relativenumber  = true
vim.opt.expandtab       = true
vim.opt.tabstop         = 4
vim.opt.shiftwidth      = 4

vim.opt.background      = "dark"
vim.opt.termguicolors   = true
vim.opt.signcolumn      = "yes:1"
vim.opt.wrap            = false
vim.opt.cmdheight       = 0
vim.opt.showmode        = false
vim.opt.splitright      = true
vim.opt.splitkeep       = "screen"
vim.opt.showtabline     = 0

vim.opt.ignorecase      = true
vim.opt.smartcase       = true
vim.opt.display         = "uhex"

vim.opt.exrc            = true

vim.opt.clipboard:append("unnamedplus")
vim.opt.fillchars:append({ eob = " ", diff = " " })
vim.opt.matchpairs:append("<:>")
vim.api.nvim_create_autocmd("BufEnter",  { callback = function() vim.opt.formatoptions = vim.opt.formatoptions - { "c","r","o" } end })

if vim.env.SSH_TTY then
    vim.g.clipboard = "osc52"
end

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.lsp.log.set_level("off")

vim.filetype.add({
    extension = { gotmpl = "gotmpl" },
})

--==============================================================================
-- Keyboard Shortcuts and Mappings
--==============================================================================
vim.keymap.set("n", "<Space>", "<Nop>",  { noremap = true })
vim.g.mapleader         = " "
vim.g.maplocalleader    = "\\"

vim.keymap.set("x", "p",       "\"_dP")

vim.keymap.set("n", "<A-v>",   "<C-v>",  { noremap = true })
vim.keymap.set("i", "<C-BS>",  "<C-w>",  { noremap = true })

vim.keymap.set("n", "<A-W>",   "<C-w>c", { noremap = true })
vim.keymap.set("n", "<A-S>",   "<C-w>v", { noremap = true })
vim.keymap.set("n", "<A-w>",   "<C-w>",  { noremap = true })
vim.keymap.set("n", "<A-l>",   "<C-w>l", { noremap = true })
vim.keymap.set("n", "<A-h>",   "<C-w>h", { noremap = true })
vim.keymap.set("n", "<A-k>",   "<C-w>k", { noremap = true })
vim.keymap.set("n", "<A-j>",   "<C-w>j", { noremap = true })
vim.keymap.set("n", "<A-L>",   "<C-w>L", { noremap = true })
vim.keymap.set("n", "<A-L>",   "<C-w>L", { noremap = true })
vim.keymap.set("n", "<A-H>",   "<C-w>H", { noremap = true })
vim.keymap.set("n", "<A-K>",   "<C-w>K", { noremap = true })
vim.keymap.set("n", "<A-J>",   "<C-w>J", { noremap = true })

vim.keymap.set("n", "<Leader>{", "\"oddO{<CR>}<Esc>\"oP=i{",  { noremap = true })
vim.keymap.set("v", "<Leader>{", "\"odO{<CR>}<Esc>\"oP=i{",   { noremap = true })

vim.keymap.set("n", "<Leader>rh",   ":vertical help ",       { noremap = true })

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(_)
        vim.keymap.set("n",          "<Leader>q", vim.diagnostic.open_float,  { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<Leader>[", vim.diagnostic.goto_prev,   { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<Leader>]", vim.diagnostic.goto_next,   { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<Leader>o", vim.diagnostic.setloclist,  { buffer = bufnr, noremap = true })

        vim.keymap.set("n",          "<A-u>",     vim.lsp.buf.declaration,    { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<A-y>",     vim.lsp.buf.definition,     { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<A-;>",     vim.lsp.buf.implementation, { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<A-q>",     vim.lsp.buf.hover,          { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<Leader>y", vim.lsp.buf.references,     { buffer = bufnr, noremap = true })
        vim.keymap.set("n",          "<A-S-r>",   vim.lsp.buf.rename,         { buffer = bufnr, noremap = true })
        vim.keymap.set({ "n", "v" }, "<Leader>v", vim.lsp.buf.code_action,    { buffer = bufnr, noremap = true })
    end,
})

local get_current_line_commit_hash = function()
    local filepath = vim.api.nvim_buf_get_name(0)
    local line = vim.api.nvim_win_get_cursor(0)[1]
    local out = vim.fn.systemlist({
        "git", "blame", "-sp", "-L", line .. "," .. line, "--", filepath,
    })
    if vim.v.shell_error ~= 0 or #out == 0 then
        return nil
    end
    return out[1]:match("^%x+")
end

-- copy current filepath to system clipboard
vim.keymap.set("n", "<Leader>tf", function()
        local filepath = vim.api.nvim_buf_get_name(0)
        vim.fn.setreg("+", filepath)
        vim.notify("filepath copied: " .. filepath, "info")
    end, { noremap = true, silent = true })

-- copy current line git commit hash to system clipboard
vim.keymap.set("n", "<Leader>th", function()
        local hash = get_current_line_commit_hash()
        if not hash then
            vim.notify("No commit found for current line", vim.log.levels.WARN)
            return
        end

        vim.fn.setreg("+", hash)
        vim.notify("commit hash copied: " .. hash, "info")
    end, { noremap = true, silent = true })

--==============================================================================
-- Auto Command
--==============================================================================
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "Pmenu", { bg = "none" })
  end
})

vim.api.nvim_create_autocmd("VimResized", {
  callback = function()
    vim.cmd("wincmd =")
  end
})

--==============================================================================
-- Plugin Manager: built-in vim.pack
--==============================================================================
-- Each plugin's url and config are registered together; nothing is installed or
-- run until the end of this file, where a single vim.pack.add() installs all
-- plugins and then each config runs. This keeps url + config in one place while
-- still installing in parallel and putting every plugin on 'runtimepath' before
-- any config runs (so declaration order is only cosmetic, not a dependency).
local plugins = {}

local function plugin(url, config)
    plugins[#plugins + 1] = { url = url, config = config }
end

vim.keymap.set({ "n" }, "<Leader>rx", function() vim.pack.update() end, { noremap = true, desc = "Update plugins" })

--==============================================================================
-- Libraries (no configuration)
--==============================================================================
plugin("https://github.com/nvim-lua/plenary.nvim")
plugin("https://github.com/nvim-tree/nvim-web-devicons")
plugin("https://github.com/b0o/schemastore.nvim")
plugin("https://github.com/saghen/blink.lib")

--==============================================================================
-- Environment / editor core (loaded early: needed by other plugins)
--==============================================================================
plugin("https://github.com/L3MON4D3/LuaSnip", function()
    -- Build the optional jsregexp engine if it is not already present.
    local luasnip_dir = vim.fn.stdpath("data") .. "/site/pack/core/opt/LuaSnip"
    if vim.uv.fs_stat(luasnip_dir) ~= nil and vim.uv.fs_stat(luasnip_dir .. "/lua/luasnip-jsregexp.lua") == nil then
        pcall(function()
            vim.system({ "make", "install_jsregexp" }, { cwd = luasnip_dir }):wait()
        end)
    end

    require("luasnip.loaders.from_vscode").load_standalone({
        path = "~/.config/Code/User/snippets/common.code-snippets",
        lazy = true
    })
end)

plugin("https://github.com/nickjvandyke/opencode.nvim", function()
    vim.keymap.set({ "n", "x" }, "<Leader>aa", function() require("opencode").ask("@this: ") end, { desc = "Ask OpenCode…" })
    vim.keymap.set({ "n", "x" }, "<Leader>as", function() require("opencode").select() end, { desc = "Select OpenCode…" })
    vim.keymap.set({ "n", "x" }, "<Leader>ar", function() return require("opencode").operator("@this") end, { desc = "Send range to OpenCode", expr = true })
    vim.keymap.set({ "n" }, "<Leader>al", function() return require("opencode").operator("@this") .. "_" end, { desc = "Send line to OpenCode", expr = true })
end)

plugin("https://github.com/NotAShelf/direnv.nvim", function()
    require("direnv").setup({
        autoload_direnv = true,
        statusline = {
            enabled = true,
            icon = "󱚟",
        },
        keybindings = {
            allow = "<Leader>da",
            deny = "<Leader>dc",
            reload = "<Leader>dr",
            edit = "<Leader>de",
        },
    })
end)

--==============================================================================
-- Decoration
--==============================================================================
plugin("https://github.com/ellisonleao/gruvbox.nvim", function()
    require("gruvbox").setup({
        transparent_mode = true,
    })
    vim.cmd.colorscheme("gruvbox")
end)

plugin("https://github.com/3rd/image.nvim", function()
    require("image").setup({
        tmux_show_only_in_active_window = true,
        integrations = {
            markdown = {
                resolve_image_path = function(document_path, image_path, fallback)
                    -- Resolve missing absolute paths relative to the Markdown file.
                    if image_path:sub(1, 1) == "/"
                        and not vim.uv.fs_stat(image_path)
                    then
                        image_path = image_path:gsub("^/+", "")
                    end

                    return fallback(document_path, image_path)
                end,
            },
        },
    })
end)

plugin("https://github.com/RRethy/vim-illuminate", function()
    -- Auto-starts from its plugin/ file; it defines its highlight groups with
    -- `:hi default`, so our links win regardless of order.
    vim.api.nvim_set_hl(0, "IlluminatedWordText", { link = "Visual" })
    vim.api.nvim_set_hl(0, "IlluminatedWordRead", { link = "Visual" })
    vim.api.nvim_set_hl(0, "IlluminatedWordWrite", { link = "Visual" })

    -- gopls answers documentHighlight for Go templates with spans that end at
    -- EOF (line == line_count), which illuminate turns into vim.fn.getregionpos
    -- calls for a nonexistent line -> "E966: Invalid line number" and, after five
    -- failures, illuminate stops itself. Those spans are the literal text between
    -- {{ }} actions anyway, so use the regex provider for templates.
    require("illuminate").configure({
        filetype_overrides = {
            gotmpl = { providers = { "regex" } },
        },
    })

    vim.api.nvim_create_autocmd({"WinEnter", "FocusGained"}, {
        callback = function()
            vim.wo.cursorline = true
            require("illuminate").resume_buf()
        end
    })
    vim.api.nvim_create_autocmd({"WinLeave", "FocusLost"}, {
        callback = function()
            vim.wo.cursorline = false
            require("illuminate").pause_buf()
        end
    })
end)

plugin("https://github.com/nvimdev/hlsearch.nvim", function()
    require("hlsearch").setup()
end)

plugin("https://github.com/HiPhish/rainbow-delimiters.nvim")

-- 'indentexpr' treats a return of -1 as "keep the current indent". This is a
-- drop-in for nvim-treesitter's indentexpr() that adds one rule: nvim-treesitter
-- indents using the innermost tree containing the line, so a line whose tree has
-- no indents query (e.g. gotmpl, whose injected html tree does have one) would
-- otherwise be forced to column 0.
function _G.treesitter_indent()
    local bufnr = vim.api.nvim_get_current_buf()
    local lnum = vim.v.lnum

    local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
    if not ok or not parser then
        return -1
    end

    -- Injections are only materialized by a ranged parse.
    parser:parse({ lnum - 1, lnum })

    -- Same "innermost tree wins" rule as nvim-treesitter's indent.lua.
    local lang, smallest
    parser:for_each_tree(function(tstree, tree)
        local root = tstree:root()
        if vim.treesitter.is_in_node_range(root, lnum - 1, 0) then
            local len = root:byte_length()
            if not smallest or len <= smallest then
                lang, smallest = tree:lang(), len
            end
        end
    end)

    if not lang or not vim.treesitter.query.get(lang, "indents") then
        return -1
    end

    local ok2, res = pcall(require("nvim-treesitter.indent").get_indent, lnum)
    if not ok2 or type(res) ~= "number" then
        return -1
    end

    return res
end

plugin("https://github.com/nvim-treesitter/nvim-treesitter", function()
    local treesitter = require("nvim-treesitter")
    local available = {}
    for _, lang in ipairs(treesitter.get_available()) do
        available[lang] = true
    end
    local pending = {}
    local ready = {}

    -- Only take over indenting when some involved language has an indents query;
    -- otherwise indentexpr would shadow an ftplugin indentexpr for nothing.
    -- The root language is checked first, then injected trees, which a bounded
    -- ranged probe materializes (a full-document parse is not needed).
    local function indents_available(buf, lang)
        if vim.treesitter.query.get(lang, "indents") then
            return true
        end

        local parser = vim.treesitter.get_parser(buf, lang)
        if not parser then
            return false
        end

        local last = math.min(vim.api.nvim_buf_line_count(buf), 200)
        if not pcall(parser.parse, parser, { 0, last }) then
            return false
        end

        local found = false
        parser:for_each_tree(function(_, tree)
            if not found and vim.treesitter.query.get(tree:lang(), "indents") then
                found = true
            end
        end)
        return found
    end

    vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("AutoTreesitter", { clear = true }),
        callback = function(args)
            local lang = vim.treesitter.language.get_lang(args.match)
            if not lang or vim.bo[args.buf].buftype ~= "" then
                return
            end

            local function start()
                if vim.api.nvim_buf_is_valid(args.buf)
                    and vim.bo[args.buf].filetype == args.match
                then
                    local ok = pcall(vim.treesitter.start, args.buf, lang)
                    -- Only take over indenting when an indents query is reachable
                    -- (directly or via an injected tree); treesitter_indent()
                    -- returns -1 (keep indent) for lines it cannot decide.
                    if ok and indents_available(args.buf, lang) then
                        vim.bo[args.buf].indentexpr = "v:lua.treesitter_indent()"
                    end
                end
            end

            if ready[lang] or not available[lang] then
                start()
                return
            end

            if not pending[lang] then
                pending[lang] = treesitter.install({ lang })
            end
            pending[lang]:await(function(err, success)
                vim.schedule(function()
                    pending[lang] = nil
                    if err or not success then
                        vim.notify("Tree-sitter installation failed for " .. lang .. ". See :TSLog", vim.log.levels.WARN)
                        return
                    end
                    ready[lang] = true
                    start()
                end)
            end)
        end,
    })
end)

local function treesitter_status()
    local highlighter = vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()]

    if not highlighter or not highlighter.tree then
        return ""
    end

    -- Collect the root language plus any injected languages (e.g. a .gotmpl
    -- buffer parses as gotmpl with html injected, or html with javascript/css).
    local langs, seen = {}, {}
    local function collect(tree)
        local lang = tree:lang()
        if not seen[lang] then
            seen[lang] = true
            langs[#langs + 1] = lang
        end

        local children = tree:children()
        local names = {}
        for name in pairs(children) do
            names[#names + 1] = name
        end
        table.sort(names)

        for _, name in ipairs(names) do
            collect(children[name])
        end
    end
    collect(highlighter.tree)

    return "󰐅 " .. table.concat(langs, " ")
end


plugin("https://github.com/nvim-treesitter/nvim-treesitter-context", function()
    require("treesitter-context").setup{
        separator = "─",
    }
end)

plugin("https://github.com/MeanderingProgrammer/render-markdown.nvim")

--==============================================================================
-- Editor
--==============================================================================
plugin("https://github.com/smoka7/hop.nvim", function()
    local hop = require("hop")
    local directions = require("hop.hint").HintDirection
    hop.setup()

    vim.keymap.set({ "n", "v" }, "f", function() hop.hint_char1({ direction = directions.AFTER_CURSOR,  current_line_only = true })                    end, { remap = true })
    vim.keymap.set({ "n", "v" }, "F", function() hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = true })                    end, { remap = true })
    vim.keymap.set({ "n", "v" }, "t", function() hop.hint_char1({ direction = directions.AFTER_CURSOR,  current_line_only = true, hint_offset = -1 })  end, { remap = true })
    vim.keymap.set({ "n", "v" }, "T", function() hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = true, hint_offset = 1 })   end, { remap = true })
    vim.keymap.set({ "n", "v" }, "<Leader>w", "<Cmd>HopWord<CR>",  { noremap = true })
    vim.keymap.set({ "n", "v" }, "<Leader>c", "<Cmd>HopChar1<CR>", { noremap = true })
end)

plugin("https://github.com/windwp/nvim-autopairs", function()
    require("nvim-autopairs").setup({
        enable_bracket_in_quote = false,
    })
end)

plugin("https://github.com/okuuva/auto-save.nvim", function()
    require("auto-save").setup({
        immediate_save = { "QuitPre", "VimSuspend" },
        defer_save = { "InsertLeave", "TextChanged", "BufLeave", "FocusLost", },
        debounce_delay = 300,
        condition = function(buf)
            local fn = vim.fn
            local utils = require("auto-save.utils.data")
            if
                fn.getbufvar(buf, "&modifiable") == 1 and
                utils.not_in(fn.getbufvar(buf, "&filetype"), {"kitty-scrollback", "zsh"}) then
                return true
            end
            return false
        end,
    })
end)

plugin("https://github.com/kylechui/nvim-surround", function()
    require("nvim-surround").setup()
end)

plugin("https://github.com/DamianVCechov/hexview.nvim", function()
    require("hexview").setup()
end)

--==============================================================================
-- Window
--==============================================================================
plugin("https://github.com/nvim-tree/nvim-tree.lua", function()
    require("nvim-tree").setup({
        view = {
            signcolumn = "auto",
            side       = "right"
        },
        renderer = {
            indent_width = 1
        },
        filters = {
            git_ignored = false,
            dotfiles = false
        },
    })
    vim.keymap.set({ "n" }, "<A-e>", "<Cmd>NvimTreeFindFileToggle<CR>", { noremap = true })
end)

plugin("https://github.com/yavorski/lualine-macro-recording.nvim")

plugin("https://github.com/nvim-lualine/lualine.nvim", function()
    local function direnv_status()
        return require("direnv").statusline()
    end

    local function relative_filepath()
        return vim.fn.expand("%:.")
    end

    local function indent_status()
        if vim.bo.buftype ~= "" or vim.bo.filetype == "" then
            return ""
        end

        local sw = vim.fn.shiftwidth()   -- sw=0 时自动解析成 tabstop
        local ts = vim.bo.tabstop

        if vim.bo.expandtab then
            return "␣" .. sw
        end

        return sw == ts and ("→" .. sw) or string.format("→ %d/ts%d", sw, ts)
    end

    require("lualine").setup({
        options = {
            globalstatus = true,
            section_separators = "",
            component_separators = "",
            disabled_filetypes = {
                winbar = {
                    "dap-view",
                    "dap-repl",
                    "dap-view-term",
                },
            },
        },
        sections = {
            lualine_a = { "branch", "diff",  treesitter_status, "lsp_status", require("opencode").statusline, direnv_status, "diagnostics", "macro_recording"},
            lualine_b = { { "tabs", mode = 2 },  },
            lualine_c = { relative_filepath },
            lualine_x = { "overseer", "encoding", "fileformat", indent_status, "filetype" },
            lualine_z = { "selectioncount", "location", },
        }
    })
end)

--==============================================================================
-- Tool
--==============================================================================
plugin("https://github.com/nvim-telescope/telescope.nvim", function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")

    local function find_all_files()
        builtin.find_files({
            hidden = true,
            no_ignore = true,
            find_command = {
                "fd", "--type", "f", "--hidden", "--no-ignore",
                "--exclude", ".git", "--exclude", ".hg", "--exclude", ".svn",
            },
        })
     end

    vim.keymap.set("n", "<leader>fp", builtin.find_files, { noremap = true })
    vim.keymap.set("n", "<leader>fP", find_all_files)
    vim.keymap.set("n", "<leader>ff", telescope.extensions.egrepify.egrepify, { noremap = true })
    vim.keymap.set("n", "<leader>fh", builtin.pickers, { noremap = true })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { noremap = true })
    vim.keymap.set("n", "<leader>fh", builtin.help_tags, { noremap = true })
    vim.keymap.set("n", "<Leader>fw", function() builtin.grep_string({search = vim.fn.expand("<cword>")}) end, { noremap = true })
    vim.keymap.set("n", "<A-p>", builtin.find_files, { noremap = true })
    vim.keymap.set("n", "<A-S-p>", find_all_files)
    vim.keymap.set("n", "<A-f>", telescope.extensions.egrepify.egrepify, { noremap = true })
    vim.keymap.set("n", "<A-S-f>", function() builtin.grep_string({search = vim.fn.expand("<cword>")}) end, { noremap = true })
end)

plugin("https://github.com/fdschmidt93/telescope-egrepify.nvim", function()
    require("telescope").load_extension("egrepify")
end)

plugin("https://github.com/MagicDuck/grug-far.nvim", function()
    require("grug-far").setup({})
    vim.keymap.set("n", "<Leader>tr", function()
        require("grug-far").toggle_instance({ instanceName = "far", staticTitle = "Find and Replace" })
    end, { desc = "Toggle Grug Far" })
end)

plugin("https://github.com/akinsho/toggleterm.nvim", function()
    vim.opt.hidden = true
    require("toggleterm").setup({
        open_mapping        = "<A-`>",
        autochdir           = true,
        direction           = "float",
    })
    vim.keymap.set({ "n", "t" }, "<A-S-`>", "<Cmd>TermSelect<CR>", { noremap = true })
end)

plugin("https://github.com/stevearc/overseer.nvim", function()
    require("overseer").setup({
        dap = false,
        task_list = {
            min_height = 12,
        }
    })
    vim.keymap.set({ "n" }, "<Leader>rt", "<Cmd>OverseerRun<CR>", { noremap = true })
    vim.keymap.set({ "n" }, "<Leader>tt", "<Cmd>OverseerToggle<CR>", { noremap = true })
end)

plugin("https://github.com/jemag/telescope-diff.nvim", function()
    require("telescope").load_extension("diff")
    vim.keymap.set("n", "<Leader>fd", function() require("telescope").extensions.diff.diff_files({ hidden = true }) end, { desc = "Compare 2 files" })
    vim.keymap.set("n", "<Leader>fc", function() require("telescope").extensions.diff.diff_current({ hidden = true }) end, { desc = "Compare file with current" })
end)

plugin("https://github.com/rcarriga/nvim-notify", function()
    vim.notify = require("notify")
    vim.notify.setup({
        render = "compact",
        stages = "slide",
        background_colour = "#1d2021",
        top_down = false
    })
    require("telescope").load_extension("notify")
    vim.keymap.set({ "n" }, "<Leader>f/", "<Cmd>Telescope notify<CR>", { noremap = true })
end)

plugin("https://github.com/echasnovski/mini.nvim", function()
    require("mini.align").setup()
    require("mini.trailspace").setup()
    require("mini.move").setup({
        mappings = {
            left = "<C-A-h>",
            right = "<C-A-l>",
            down = "<C-A-j>",
            up = "<C-A-k>",
            line_left = "<C-A-h>",
            line_right = "<C-A-l>",
            line_down = "<C-A-j>",
            line_up = "<C-A-k>",
        },
    })
end)

plugin("https://forge.barrettruth.com/barrettruth/live-server.nvim", function()
    vim.keymap.set("n", "<Leader>tl", "<Cmd>LiveServerToggle<CR>", { noremap = true })
end)

plugin("https://github.com/kdheepak/lazygit.nvim", function()
    vim.keymap.set("n", "<Leader>rg", "<Cmd>LazyGit<CR>", { noremap = true })
end)

plugin("https://github.com/mikesmithgh/kitty-scrollback.nvim", function()
    require("kitty-scrollback").setup()
end)

--==============================================================================
-- Git
--==============================================================================
plugin("https://github.com/sindrets/diffview.nvim", function()
    require("diffview").setup({
        enhanced_diff_hl = true,
        file_panel = {
            listing_style = "tree",
            tree_options = {
                flatten_dirs = true,
                folder_statuses = "only_folded",
            },
            win_config = {
                position = "right",
                width = 35,
                win_opts = {},
            },
        },
    })

    vim.keymap.set("n", "<A-]>", "]c", { noremap = true })
    vim.keymap.set("n", "<A-[>", "[c", { noremap = true })
    vim.keymap.set("n", "<Leader>do", ":DiffviewOpen", { noremap = true })
    vim.keymap.set("n", "<Leader>dd", "<Cmd>DiffviewOpen<CR>", { noremap = true })
    vim.keymap.set("n", "<Leader>dq", "<Cmd>DiffviewClose<CR>", { noremap = true })
    vim.keymap.set("n", "<Leader>dl", function()
        -- Trace the evolution of the current line (git log -L).
        local line = vim.api.nvim_win_get_cursor(0)[1]
        require("diffview").file_history({ line, line }, {})
    end, { noremap = true })
    vim.keymap.set("n", "<Leader>dh", "<Cmd>DiffviewFileHistory<CR>", { noremap = true })
    vim.keymap.set("n", "<Leader>df", "<Cmd>DiffviewFileHistory %<CR>", { noremap = true })
end)

plugin("https://github.com/lewis6991/gitsigns.nvim", function()
    -- gitsigns' plugin/ file calls setup() with no args, which never resets the
    -- config, so configuring it directly here is safe.
    local gitsigns = require("gitsigns")
    gitsigns.setup {
        current_line_blame = true,
        current_line_blame_opts = {
            virt_text_pos = "eol",
            delay = 300,
            ignore_whitespace = true
        },
        current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
        preview_config = {
        },
    }
    vim.keymap.set("n", "<Leader>tg", gitsigns.toggle_current_line_blame, { noremap = true, silent = true })
end)

--==============================================================================
-- Completion
--==============================================================================

plugin("https://github.com/saghen/blink.cmp", function()
    require("blink.cmp").build():pwait()
    require("blink.cmp").setup({
        keymap = {
            preset      = "default",
            ["<A-a>"] = { "accept", "fallback" },
            ["<Tab>"]   = { "select_next", "snippet_forward", "fallback" },
            ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        },
        completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 300 },
            menu = { auto_show_delay_ms = 300, draw = { treesitter = { "lsp" } } },
        },
        sources   = {
            default = { "lsp", "path", "snippets", "buffer" },
            providers = {
                cmdline = {
                    min_keyword_length = function(ctx)
                        if ctx.mode == 'cmdline' and string.find(ctx.line, ' ') == nil then
                            return 2
                        end
                        return 0
                    end
                }
            }
        },
        snippets  = { preset = "luasnip" },
        signature = { enabled = true },
        cmdline   = {
            keymap     = { preset = "inherit" },
            completion = { menu = { auto_show = true } },
        },
    })
end)

--==============================================================================
-- LSP
--==============================================================================
plugin("https://github.com/williamboman/mason.nvim", function()
    require("mason").setup({
        ui = {
            icons = {
                package_installed   = "✓",
                package_pending     = "➜",
                package_uninstalled = "✗"
            }
        }
    })
    vim.keymap.set({ "n" }, "<Leader>rm", "<Cmd>Mason<CR>", { noremap = true })
end)

plugin("https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim", function()
    require("mason-tool-installer").setup {
        run_on_start = false,
        ensure_installed = {
            "glsl_analyzer",
            "neocmakelsp",
            "systemd-lsp",
        }
    }
end)

plugin("https://github.com/neovim/nvim-lspconfig", function()
    vim.lsp.config('*', {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    vim.lsp.config.tinymist = {
        offset_encoding = "utf-8",
        settings = {
            formatterMode = "typstyle",
            exportPdf = "onSave",
            semanticTokens = "disable"
        }
    }

    vim.lsp.config.jsonls = {
        settings = {
            json = {
                schemas = require("schemastore").json.schemas(),
                validate = { enable = true },
            },
        }
    }

    vim.lsp.config.gopls = {
        settings = { gopls = { templateExtensions = { "gotmpl" } } },
    }

    vim.lsp.enable({"clangd", "basedpyright", "ruff", "lua_ls", "gopls", "rust_analyzer", "ts_ls"})
    vim.lsp.enable({"tinymist", "bashls"})
    vim.lsp.enable({"html", "cssls", "yamlls", "dockerls", "jsonls", "yang_lsp"})
    vim.lsp.enable({"neocmake", "glsl_analyzer", "systemd_lsp", "emmet_language_server", "djls"})

end)

plugin("https://github.com/williamboman/mason-lspconfig.nvim", function()
    require("mason-lspconfig").setup({
        handlers = {
            ["neocmake"] = function()
                vim.lsp.config.neocmake = {
                    init_options = {
                        lint = {
                            enable = false,
                        }
                    },
                }
            end,
            ["verible"] = function()
                vim.lsp.config.verible = {
                    root_dir     = function() return vim.fn.getcwd() end,
                    handlers     = {
                        ["textDocument/publishDiagnostics"] = nil
                    }
                }
            end,
        }
    })
end)

plugin("https://github.com/chomosuke/typst-preview.nvim", function()
    require("typst-preview").setup({
        open_cmd = "chromium --new-window %s",
        invert_colors = '{"rest": "always","image": "never"}',
        dependencies_bin = {
            ["tinymist"] = "tinymist",
            ["websocat"] = "websocat",
        },
    })
    vim.keymap.set("n", "<Leader>tp", "<Cmd>TypstPreviewToggle<CR>", { noremap = true })
end)

--==============================================================================
-- MCP
--==============================================================================
plugin("https://github.com/linw1995/nvim-mcp", function()
    -- Do not create project sockets for throwaway Git editor instances.
    local transient = false
    for _, arg in ipairs(vim.fn.argv()) do
        if arg:match("COMMIT_EDITMSG$") or arg:match("MERGE_MSG$")
            or arg:match("git%-rebase%-todo$") or arg:match("TAG_EDITMSG$") then
            transient = true
        end
    end
    if not transient then
        require("nvim-mcp").setup({})
    end
end)

--==============================================================================
-- DAP
--==============================================================================
plugin("https://github.com/mfussenegger/nvim-dap", function()
    local dap = require("dap")
    require("overseer").enable_dap()

    dap.adapters.lldb = {
        type = "executable",
        command = "lldb-dap"
    }

    vim.keymap.set("n", "<A-d>", function() require("dap").continue() end, { noremap = true, silent = true })
    vim.keymap.set("n", "<A-n>", function() dap.step_over() end, { noremap = true, silent = true })
    vim.keymap.set("n", "<A-i>", function() dap.step_into() end, { noremap = true, silent = true })
    vim.keymap.set("n", "<A-o>", function() dap.step_out() end, { noremap = true, silent = true })
    vim.keymap.set("n", "<Leader>tb", function() dap.toggle_breakpoint() end, { noremap = true, silent = true })
end)

plugin("https://github.com/igorlfs/nvim-dap-view", function()
    local dap = require("dap")
    local dap_view = require("dap-view")

    dap_view.setup({
        winbar = {
            show = true,
            sections = { "console", "watches", "exceptions", "breakpoints", "threads", "repl" },
            default_section = "console",
        },
    })

    dap.listeners.before.attach["dap-view-config"]           = function() dap_view.open() end
    dap.listeners.before.launch["dap-view-config"]           = function() dap_view.open() end
    dap.listeners.before.event_terminated["dap-view-config"] = function() dap_view.close() end
    dap.listeners.before.event_exited["dap-view-config"]     = function() dap_view.close() end
    vim.keymap.set("n", "<Leader>td", function() dap_view.toggle() end, { noremap = true, silent = true })
end)

plugin("https://github.com/theHamsta/nvim-dap-virtual-text", function()
    require("nvim-dap-virtual-text").setup({
        virt_text_pos = "eol"
    })
end)

--==============================================================================
-- Install and configure
--==============================================================================
local specs = {}
for _, p in ipairs(plugins) do
    specs[#specs + 1] = p.url
end
vim.pack.add(specs, { confirm = false })
for _, p in ipairs(plugins) do
    if p.config then
        p.config()
    end
end
