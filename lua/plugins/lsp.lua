return {
  {
    "neovim/nvim-lspconfig",

    config = function()
      require("nvchad.configs.lspconfig").defaults()

      -- C / C++
      vim.lsp.config("clangd", {
        cmd = {
          "/data/data/com.termux/files/usr/bin/clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
        },

        root_markers = {
          "compile_commands.json",
          "compile_flags.txt",
          "CMakeLists.txt",
          ".git",
        },
      })

      -- CMake
      vim.lsp.config("cmake", {
        cmd = {
          "/data/data/com.termux/files/usr/bin/cmake-language-server",
        },

        filetypes = { "cmake" },

        root_markers = {
          "CMakeLists.txt",
          "CMakePresets.json",
          ".git",
        },

        init_options = {
          buildDirectory = "build",
        },
      })

      vim.lsp.enable({
        "clangd",
        "cmake",
      })
    end,
  },
}
