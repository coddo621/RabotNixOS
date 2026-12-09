
{ pkgs, ... }:

let
  vimPlugins = pkgs.vimPlugins;
in
{
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;

    plugins = with vimPlugins; [
      # ==========================================
      # Completion and snippets
      # ==========================================
      blink-cmp
      luasnip
      friendly-snippets

      # ==========================================
      # LSP
      # ==========================================
      nvim-lspconfig

      # ==========================================
      # Rust
      # ==========================================
      rustaceanvim
      crates-nvim

      # ==========================================
      # Java
      # ==========================================
      nvim-java
      spring-boot-nvim
      nui-nvim

      # ==========================================
      # Debugging
      # ==========================================
      nvim-dap
      nvim-dap-ui
      nvim-dap-python
      nvim-nio

      # ==========================================
      # Testing
      # ==========================================
      neotest
      neotest-python
      neotest-java

      # ==========================================
      # Python
      # ==========================================
      venv-selector-nvim

      # ==========================================
      # C / C++
      # ==========================================
      cmake-tools-nvim

      # ==========================================
      # File explorer and navigation
      # ==========================================
      neo-tree-nvim
      telescope-nvim
      telescope-fzf-native-nvim
      project-nvim
      oil-nvim
      nvim-web-devicons
      aerial-nvim
      which-key-nvim

      # ==========================================
      # Git
      # ==========================================
      vim-fugitive
      gitsigns-nvim
      octo-nvim
      diffview-nvim

      # ==========================================
      # Markdown
      # ==========================================
      render-markdown-nvim
      markdown-preview-nvim
      table-mode

      # ==========================================
      # Web development
      # ==========================================
      tailwind-tools-nvim
      live-preview-nvim

      # ==========================================
      # Editing and syntax
      # ==========================================
      nvim-treesitter.withAllGrammars
      vim-visual-multi
      vim-nix
      vim-python-pep8-indent
      nvim-colorizer-lua
      nvim-autopairs
      nvim-surround
      comment-nvim
      rainbow-delimiters-nvim

      # ==========================================
      # Formatting and diagnostics
      # ==========================================
      conform-nvim
      trouble-nvim
      lsp_lines-nvim
      todo-comments-nvim
      neogen

      # ==========================================
      # UI
      # ==========================================
      lualine-nvim
      bufferline-nvim
      nvim-notify
      toggleterm-nvim

      # ==========================================
      # Utilities
      # ==========================================
      nvim-silicon
    ];

    extraPackages = with pkgs; [
      # Java
      jdk21
      jdt-language-server
      maven
      gradle
      google-java-format

      # Rust
      rust-analyzer
      rustfmt
      clippy

      # Python
      basedpyright
      ruff
      python3Packages.debugpy

      # JavaScript / TypeScript
      nodejs
      typescript
      typescript-language-server
      vscode-langservers-extracted
      tailwindcss-language-server
      emmet-language-server
      svelte-language-server
      prettier

      # C / C++
      clang-tools
      cmake
      cmake-language-server
      gnumake

      # C#
      dotnet-sdk
      csharp-ls

      # Lua
      lua-language-server
      stylua

      # Ruby
      ruby-lsp

      # Nix
      nixd
      nixfmt

      # YAML / GitHub Actions
      yaml-language-server
      actionlint

      # Utilities
      git
      ripgrep
      fd
      fzf
      tree-sitter
      openssh
      picocom
    ];

    extraLuaConfig = ''
      -- ==========================================
      -- Basic editor settings
      -- ==========================================

      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.signcolumn = "yes"
      vim.opt.termguicolors = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 4
      vim.opt.tabstop = 4
      vim.opt.smartindent = true
      vim.opt.mouse = "a"
      vim.opt.clipboard = "unnamedplus"
      vim.opt.updatetime = 250
      vim.opt.completeopt = { "menu", "menuone", "noselect" }

      -- ==========================================
      -- Completion
      -- ==========================================

      require("blink.cmp").setup({
        keymap = {
          preset = "super-tab",
        },
        completion = {
          documentation = {
            auto_show = true,
          },
        },
        sources = {
          default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
          },
        },
      })

      -- ==========================================
      -- Native LSP
      -- Requires Neovim 0.11+
      -- ==========================================

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      local servers = {
        "rust_analyzer",
        "basedpyright",
        "clangd",
        "cmake",
        "csharp_ls",
        "lua_ls",
        "svelte",
        "tailwindcss",
        "eslint",
        "html",
        "cssls",
        "jsonls",
        "yamlls",
        "ruby_lsp",
        "nixd",
        "ts_ls",
        "emmet_language_server",
      }

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end

      -- ==========================================
      -- Rust
      -- ==========================================

      vim.g.rustaceanvim = {
        server = {
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
              },
              check = {
                command = "clippy",
              },
            },
          },
        },
      }

      -- ==========================================
      -- Java
      -- ==========================================

      require("java").setup({
        jdk = {
          auto_install = false,
        },
        jdtls = {
          auto_install = false,
        },
        lombok = {
          auto_install = false,
        },
      })

      vim.lsp.enable("jdtls")

      -- ==========================================
      -- Git
      -- ==========================================

      require("gitsigns").setup()

      -- ==========================================
      -- Projects
      -- ==========================================

      require("project").setup({
        detection_methods = { "lsp", "pattern" },
        patterns = {
          ".git",
          "package.json",
          "Cargo.toml",
          "pom.xml",
          "build.gradle",
          "CMakeLists.txt",
          "flake.nix",
        },

        exclude_dirs = {
          "~/.cache",
          "~/.locl/share",
        },

        silent_chdir = true,

        -- Disable automatic Oil integration.

        integrations = {
          lualine = false,
          telescope = false,
        },
      })

      -- ==========================================
      -- File explorer
      -- ==========================================

      require("neo-tree").setup({
        close_if_last_window = true,
        filesystem = {
          follow_current_file = {
            enabled = true,
          },
          use_libuv_file_watcher = true,
        },
        window = {
          width = 32,
        },
      })

      -- ==========================================
      -- Telescope
      -- ==========================================

      require("telescope").setup()

      pcall(function()
        require("telescope").load_extension("fzf")
      end)

      -- ==========================================
      -- Debugging
      -- ==========================================

      require("dapui").setup()

      local dap = require("dap")

      dap.listeners.after.event_initialized["dapui"] =
        function()
          require("dapui").open()
        end

      dap.listeners.before.event_terminated["dapui"] =
        function()
          require("dapui").close()
        end

      dap.listeners.before.event_exited["dapui"] =
        function()
          require("dapui").close()
        end

      require("dap-python").setup("python")

      -- ==========================================
      -- Testing
      -- ==========================================

      require("neotest").setup({
        adapters = {
          require("neotest-python"),
        },
      })

      -- ==========================================
      -- Formatting
      -- ==========================================

      require("conform").setup({
        format_on_save = {
          timeout_ms = 3000,
          lsp_format = "fallback",
        },

        formatters_by_ft = {
          javascript = { "prettier" },
          javascriptreact = { "prettier" },
          typescript = { "prettier" },
          typescriptreact = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          json = { "prettier" },
          svelte = { "prettier" },
          python = { "ruff_format" },
          rust = { "rustfmt" },
          java = { "google_java_format" },
          nix = { "nixfmt" },
          lua = { "stylua" },
        },
      })

      -- ==========================================
      -- Diagnostics
      -- ==========================================

      require("trouble").setup()
      require("todo-comments").setup()
      require("which-key").setup()
      require("lualine").setup()
      require("bufferline").setup()
      require("toggleterm").setup()
      require("colorizer").setup()
      require("nvim-autopairs").setup()
      require("Comment").setup()

      -- ==========================================
      -- Keybindings
      -- ==========================================

      local map = vim.keymap.set

      -- File explorer
      map("n", "<leader>e", "<cmd>Neotree toggle<CR>")

      -- Search
      map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
      map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
      map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")
      map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>")

      -- LSP
      map("n", "gd", vim.lsp.buf.definition)
      map("n", "gr", vim.lsp.buf.references)
      map("n", "gi", vim.lsp.buf.implementation)
      map("n", "K", vim.lsp.buf.hover)
      map("n", "<leader>ca", vim.lsp.buf.code_action)
      map("n", "<leader>rn", vim.lsp.buf.rename)
      map("n", "<leader>f", function()
        require("conform").format({
          async = true,
          lsp_format = "fallback",
        })
      end)

      -- Diagnostics
      map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>")
      map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>")

      -- Debugging
      map("n", "<leader>db", dap.toggle_breakpoint)
      map("n", "<leader>dc", dap.continue)
      map("n", "<leader>di", dap.step_into)
      map("n", "<leader>do", dap.step_over)
      map("n", "<leader>du", function()
        require("dapui").toggle()
      end)

      -- Testing
      map("n", "<leader>tt", "<cmd>Neotest run<CR>")
      map("n", "<leader>to", "<cmd>Neotest output<CR>")
      map("n", "<leader>ts", "<cmd>Neotest summary<CR>")

      -- Terminal
      map("n", "<leader>t", "<cmd>ToggleTerm<CR>")
    '';
  };
}
