local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight yanked text
local highlight_group = augroup("YankPutHighlight", { clear = true })
autocmd({"TextYankPost", "TextPutPost"}, {
    pattern = "*",
    callback = function()
        vim.hl.hl_op({ timeout = 170 })
    end,
    group = highlight_group,
})

-- Package update/build hooks
local packages_group = augroup("PackageUpdates", { clear = true })
autocmd("PackChanged", {
    pattern = "*",
    callback = function(ev)
        local kind = ev.data.kind
        local spec = ev.data.spec
        local path = ev.data.path

        if not (kind == "install" or kind == "update") then
            return
        end

        local on_exit = function(obj)
            if not obj.code == 0 then
                vim.notify("Failed to run build command!\n" .. obj.stdout .. "\n" .. obj.stderr)
            end
        end

        if spec.data == nil or spec.data.build == nil then
            return
        end

        vim.schedule(function()
            vim.system(spec.data.build, { cwd = path }, on_exit)
        end)

        vim.notify(path .. " was " .. kind)
    end,
    group = packages_group
})

-- Terminals
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter", "TermOpen" }, {
    callback = function(args)
        if vim.startswith(vim.api.nvim_buf_get_name(args.buf), "term://") then
            vim.cmd("startinsert")
        end
    end,
})

-- Set indentation to 2 spaces for certain file types
augroup("setIndent", { clear = true })
autocmd("Filetype", {
    group = "setIndent",
    pattern = { "nix", "sh" },
    command = "setlocal shiftwidth=2 tabstop=2"
})

-- For different maximum line lengths
augroup("setColorColumn", { clear = true })
autocmd("FileType", {
    group = "setColorColumn",
    pattern = { "cpp", "c", "rmd" },
    callback = function ()
        -- The editorconfig values are applied after the FileType autocmd runs so we have to defer
        -- the main logic until after
        vim.schedule(function()
            if vim.b.editorconfig and vim.b.editorconfig.max_line_length then
                vim.opt_local.colorcolumn = vim.b.editorconfig.max_line_length
            else
                vim.opt_local.colorcolumn = "80"
            end
        end)
    end
})
