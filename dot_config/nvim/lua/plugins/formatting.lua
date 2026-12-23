-- conform.nvim 格式化設定。\cf 定義在 config/keymaps.lua（非同步、LSP fallback）。
return {
    "stevearc/conform.nvim",
    opts = function(_, opts)
        local function has_config(ctx, names)
            local filename = ctx.filename
            if not filename or filename == "" or filename:match("unnamed_temp") then
                return false
            end
            if vim.fn.filereadable(filename) == 0 then
                return false
            end
            return vim.fs.find(names, { path = vim.fs.dirname(filename), upward = true })[1] ~= nil
        end

        ---@type conform.setupOpts
        opts = opts or {}
        opts.formatters_by_ft = vim.tbl_deep_extend("force", opts.formatters_by_ft or {}, {
            lua = { "stylua" },
            python = { "black" },
            yaml = { "prettier" },
            vue = { "prettier" },
            svelte = { "prettier" },
            go = { "gofmt" },
            rust = { "rustfmt" },
            c = { "clang_format" },
            cpp = { "clang_format" },
            java = { "google-java-format" },
            php = { "php_cs_fixer" },
            sh = { "shfmt" },
            fish = { "fish_indent" },
        })

        -- 有專案 dprint 設定時只執行一次 dprint CLI；找不到設定時才 fallback 到 LSP。
        for _, filetype in ipairs({
            "cs",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "json",
            "jsonc",
            "markdown",
            "css",
            "scss",
            "sass",
            "less",
            "html",
        }) do
            opts.formatters_by_ft[filetype] = { "dprint" }
        end

        -- JS/TS 先補 dprint 不會產生的空行，再交給 dprint（腳本與 OpenCode 共用）。
        for _, filetype in ipairs({ "javascript", "javascriptreact", "typescript", "typescriptreact" }) do
            opts.formatters_by_ft[filetype] = { "pad_blank_lines", "dprint" }
        end

        opts.formatters = vim.tbl_deep_extend("force", opts.formatters or {}, {
            dprint = {
                require_cwd = true,
            },
            -- 與 dprint 同條件（需專案 dprint 設定），避免只補空行卻沒有 dprint 收尾。
            pad_blank_lines = {
                command = "node",
                args = { vim.fn.expand("~/.config/opencode/scripts/pad-blank-lines.mjs"), "$FILENAME" },
                stdin = false,
                cwd = function(self, ctx)
                    local root_file = require("conform.util").root_file
                    return root_file({ "dprint.json", ".dprint.json", "dprint.jsonc", ".dprint.jsonc" })(self, ctx)
                end,
                require_cwd = true,
            },
            stylua = {
                prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
            },
            black = {
                prepend_args = { "--line-length", "88", "--target-version", "py38" },
            },
            prettier = {
                prepend_args = { "--tab-width", "4", "--use-tabs", "false" },
                condition = function(_, ctx)
                    return has_config(ctx, {
                        ".prettierrc",
                        ".prettierrc.json",
                        ".prettierrc.json5",
                        ".prettierrc.yml",
                        ".prettierrc.yaml",
                        ".prettierrc.js",
                        ".prettierrc.cjs",
                        ".prettierrc.mjs",
                        "prettier.config.js",
                        "prettier.config.cjs",
                        "prettier.config.mjs",
                    })
                end,
            },
            biome = {
                condition = function(_, ctx)
                    return has_config(ctx, { "biome.json", "biome.jsonc" })
                end,
            },
            gofmt = {
                prepend_args = { "-s" },
            },
            rustfmt = {
                prepend_args = { "--edition", "2021" },
            },
            clang_format = {
                prepend_args = { "--style={IndentWidth: 4, UseTab: Never}" },
            },
            ["google-java-format"] = {
                prepend_args = { "--aosp" },
            },
            php_cs_fixer = {
                prepend_args = { "--rules=@PSR12,array_indentation" },
            },
            shfmt = {
                prepend_args = { "-i", "4", "-ci" },
            },
        })

        return opts
    end,
}
