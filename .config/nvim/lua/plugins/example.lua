return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.g.snacks_scroll = false

      local lspconfig = require("lspconfig")

      -- Custom on_attach function to define keybindings
      local function custom_on_attach(client, bufnr)

        if client.server_capabilities.codeLensProvider then
          vim.api.nvim_create_autocmd({"BufEnter", "InsertLeave"}, {
            buffer = bufnr,
            callback = function()
              vim.lsp.codelens.refresh()
            end,
          })
        end
        -- Disable formatting if required
        client.server_capabilities.document_formatting = false
        -- Set keybindings for LSP actions
        local opts = { noremap = true, silent = true }
        vim.api.nvim_buf_set_keymap(bufnr, "n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)
        vim.api.nvim_buf_set_keymap(bufnr, "n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
        vim.api.nvim_buf_set_keymap(bufnr, "n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", opts)
        vim.api.nvim_buf_set_keymap(bufnr, "n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts)
      end

      -- 🔹 C / C++ LSP (clangd)
      lspconfig.clangd.setup({
        on_attach = custom_on_attach,
        cmd = { "clangd" }, -- pacman puts clangd in PATH
        filetypes = { "c", "cpp", "objc", "objcpp" },
        root_dir = lspconfig.util.root_pattern("compile_commands.json", "compile_flags.txt", ".git"),
      })

      -- 🔹 Python LSP (Pyright)
      lspconfig.pyright.setup({
        on_attach = custom_on_attach,
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic", -- "strict" for stricter type checking
              autoSearchPaths = true,
              diagnosticMode = "workspace",
              useLibraryCodeForTypes = true,
            },
          },
        },
      })

      -- 🔹 Add OmniSharp (C# LSP)
      lspconfig.omnisharp.setup({
        cmd = { "omnisharp" }, -- Ensure OmniSharp is installed and in PATH
        on_attach = custom_on_attach,
        settings = {
          omnisharp = {
            useGlobalMono = "always", -- Ensures correct .NET version is used
            enableRoslynAnalyzers = true, -- Enable additional code analysis
            organizeImportsOnFormat = true,
          },
        },
      })

      lspconfig.zls.setup({
        on_attach = custom_on_attach,
        -- Optional settings
        settings = {
          zls = {
            -- Enable semantic tokens for syntax highlighting
            semantic_tokens = true,
            -- Optional: Enable inlay hints
            inlay_hints = true,
          },
        },
      })

      -- Deno configuration
      lspconfig.denols.setup({
        on_attach = custom_on_attach,
        root_dir = lspconfig.util.root_pattern("deno.json", "deno.jsonc"),
        init_options = {
          lint = true,
          unstable = true,
        },
      })

      -- TypeScript/JavaScript configuration with tsserver
      lspconfig.tsserver.setup({
        on_attach = custom_on_attach,
        root_dir = function(fname)
          -- Don't attach tsserver if a deno.json or deno.jsonc file is found
          local root = lspconfig.util.root_pattern("package.json", "tsconfig.json", "jsconfig.json")(fname)
          local deno_root = lspconfig.util.root_pattern("deno.json", "deno.jsonc")(fname)
          if deno_root then
            return nil -- Prevent tsserver from attaching
          end
          if not root then
            return nil
          end
          return root
        end,
        single_file_support = false,
      })

      lspconfig.gopls.setup({
        on_attach = custom_on_attach,
        settings = {
          gopls = {
            gofumpt = true,
            staticcheck = true,
            usePlaceholders = true,
            completeUnimported = true,
            analyses = {
              unusedparams = true,
              unusedwrite = true,
              fieldalignment = true,
            },
          },
        },
      })

      vim.api.nvim_create_autocmd("BufWinLeave", {
        pattern = "*",
        callback = function()
          vim.cmd("silent! mkview")
        end,
      })

      vim.api.nvim_create_autocmd("BufWinEnter", {
        pattern = "*",
        callback = function()
          vim.cmd("silent! loadview")
        end,
      })
    end,
    opts = {
      inlay_hints = {
        enabled = false,
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  { 'wakatime/vim-wakatime', lazy = false },

  -- dap

  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
    config = function()
      local dap = require("dap")

      dap.adapters.go = {
        type = "server",
        port = "${port}",
        executable = {
          command = "dlv",
          args = { "dap", "-l", "127.0.0.1:${port}" },
        },
      }

      dap.configurations.go = {
        {
          type = "go",
          name = "Debug Test File",
          request = "launch",
          mode = "test",
          program = "${file}", -- only works from a _test.go file
        },
        {
          type = "go",
          name = "Debug Test Package",
          request = "launch",
          mode = "test",
          program = "${fileDirname}", -- safer: works from any file in the package
        },
      }

      vim.keymap.set("n", "<leader>dd", function()
        require("dap").continue()
      end, { desc = "DAP: Continue" })

      vim.keymap.set("n", "<leader>db", function()
        require("dap").toggle_breakpoint()
      end, { desc = "DAP: Toggle Breakpoint" })

      vim.keymap.set("n", "<leader>dh", function()
        require("dap.ui.widgets").hover()
      end, { desc = "DAP: Hover Inspect" })

      local dap = require("dap")
      local widgets = require("dap.ui.widgets")
      vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "DAP: Continue" })
      vim.keymap.set("n", "<leader>dn", dap.step_over, { desc = "DAP: Step Over" })
      vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "DAP: Step Into" })
      vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "DAP: Step Out" })
      vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "DAP: Open REPL" })
    end,
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
        go = { "gofmt" },
      },
    },
  },

  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot", -- lazy-load only when you call :Copilot
    opts = {
      suggestion = { enabled = false, auto_trigger = false },
      panel = { enabled = false },
      auto_start = false,
    },
    config = function(_, opts)
      require("copilot").setup(opts)

      -- Enable Copilot
      vim.keymap.set("n", "<leader>ce", function()
        vim.cmd("Copilot enable")
        vim.notify("  Copilot Enabled", vim.log.levels.INFO)
      end, { desc = "Enable Copilot" })

      -- Disable Copilot
      vim.keymap.set("n", "<leader>cq", function()
        vim.cmd("Copilot disable")
        vim.notify("  Copilot Disabled", vim.log.levels.INFO)
      end, { desc = "Disable Copilot" })
    end,
  },
  {
    'Wansmer/symbol-usage.nvim',
    event = 'BufReadPre', -- need run before LspAttach if you use nvim 0.9. On 0.10 use 'LspAttach'
    
    config = function()
      require('symbol-usage').setup({
          vt_position = 'end_of_line',
        })
    end
  },
  {
    "snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          pick = function(cmd, opts)
            return LazyVim.pick(cmd, opts)()
          end,
          header = [[  race-conditioned@resolve]],
          -- stylua: ignore
          ---@type snacks.dashboard.Item[]
          keys = {
          --   { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          --   { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          --   { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          --   { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          --   { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          --   { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          --   { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
          --   { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
          --   { icon = " ", key = "q", desc = "Quit", action = ":qa" },
           },
        },
      },
    },
  }
}
