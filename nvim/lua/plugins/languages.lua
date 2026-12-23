-- What the programming languages get on top of the extras in lazyvim.json.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        cssls = {},
        html = {},
        -- The helpers for C++ and Java are not from Mason. clangd is part of the
        -- Mac's developer tools, jdtls comes from Homebrew.
        clangd = {
          mason = false,
          -- For files without a CMake project: the same C++ version as Space r r.
          -- C files get a clangd of their own, because that version is wrong for C.
          before_init = function(params, config)
            config.for_c = vim.bo.filetype == "c"
            local version = config.for_c and "-std=c17" or "-std=c++20"
            params.initializationOptions.fallbackFlags = { version, "-Wall", "-Wextra" }
          end,
          reuse_client = function(client, config)
            return client.name == config.name
              and client.root_dir == config.root_dir
              and client.config.for_c == (vim.bo.filetype == "c")
          end,
        },
        jdtls = { mason = false },
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      cmd = { "jdtls" },
      -- Without Maven or Gradle every folder is a project of its own. Otherwise
      -- classes with the same name in two folders are reported as mistakes.
      root_dir = function(file)
        return vim.fs.root(file, { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts" })
          or vim.fs.root(file, { "pom.xml", "build.gradle", "build.gradle.kts", "build.xml" })
          or vim.fs.dirname(file)
      end,
      project_name = function(root)
        return vim.fs.basename(root) .. "-" .. vim.fn.sha256(root):sub(1, 8)
      end,
      -- No "Starting Java..." messages in the middle of the screen. The progress in
      -- the corner stays.
      jdtls = { handlers = { ["language/status"] = function() end } },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "css", "git_config", "scss", "zsh" } },
  },
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog", "MasonUninstall", "MasonUninstallAll" },
    opts = { ensure_installed = { "debugpy", "shellcheck" } },
  },
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")

      -- Space d c in a C or C++ file: build it and start the debugger.
      for _, language in ipairs({ "c", "cpp" }) do
        dap.configurations[language] = dap.configurations[language] or {}
        table.insert(dap.configurations[language], 1, {
          name = "Debug this file",
          type = "codelldb",
          request = "launch",
          cwd = "${fileDirname}",
          program = function()
            vim.cmd("silent update")
            local command, program = require("config.run").build(vim.api.nvim_buf_get_name(0), "-g -O0")
            local output = vim.fn.system(command)
            if vim.v.shell_error ~= 0 then
              Snacks.notify.error(output, { title = "This does not build" })
              return dap.ABORT
            end
            return program
          end,
        })
      end

      -- Node runs .ts files by itself, so ts-node is not needed.
      if vim.fn.executable("tsx") == 0 and vim.fn.executable("ts-node") == 0 then
        for _, config in ipairs(dap.configurations.typescript or {}) do
          if config.request == "launch" and config.runtimeExecutable == "ts-node" then
            config.runtimeExecutable = "node"
          end
        end
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
        sh = { "shfmt" },
      },
    },
  },
  -- Markdown previews render in the editor with render-markdown.nvim.
  { "iamcco/markdown-preview.nvim", enabled = false },
}
