return {
  {
    "williamboman/mason.nvim",
    opts = {
      plugin = true,
      ensure_installed = {
        dap = { "cpptools" },
        linter = {},
        formatter = {
          "prettier",
          "nixfmt",
          "stylua",
          "alejandra",
        },
      },
      automatic_installation = true,
    },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "pyright",
        "lua_ls",
        "marksman",
        "html",
        "gopls",
        "eslint",
        "jdtls",
      },
      automatic_installation = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config.clangd = {
        cmd = { "clangd" },
        capabilities = capabilities,
      }
      vim.lsp.enable("clangd")

      vim.lsp.config.nixd = {
        cmd = { "nixd" },
        capabilities = capabilities,
      }
      vim.lsp.enable("nixd")

      vim.lsp.config.pyright = {
        cmd = { "pyright-langserver", "--stdio" },
        capabilities = capabilities,
      }
      vim.lsp.enable("pyright")

      vim.lsp.config.jdtls = {
        cmd = { "jdtls" },
        capabilities = capabilities,
      }
      vim.lsp.enable("jdtls")

      vim.lsp.config.html = {
        cmd = { "vscode-html-language-server", "--stdio" },
        capabilities = capabilities,
      }
      vim.lsp.enable("html")

      vim.lsp.config.gopls = {
        cmd = { "gopls" },
        capabilities = capabilities,
      }
      vim.lsp.enable("gopls")

      vim.lsp.config.eslint = {
        cmd = { "vscode-eslint-language-server", "--stdio" },
        capabilities = capabilities,
      }
      vim.lsp.enable("eslint")

      vim.lsp.config.lua_ls = {
        cmd = { "lua-language-server" },
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = { enable = false },
          },
        },
      }
      vim.lsp.enable("lua_ls")

      vim.lsp.config.marksman = {
        cmd = { "marksman" },
        capabilities = capabilities,
      }
      vim.lsp.enable("marksman")
    end,
  },
  {
    "nvimtools/none-ls.nvim",
    config = function()
      local null_ls = require("null-ls")
      null_ls.setup({
        sources = {
          null_ls.builtins.formatting.prettier,
          null_ls.builtins.formatting.stylua,
        },
      })
    end,
  },
}
