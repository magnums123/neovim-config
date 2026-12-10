require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }

local clangd = vim.fn.exepath("clangd")

if clangd ~= "" then
  vim.lsp.config("clangd", {
    cmd = {
      clangd,
      "--background-index",
      "--clang-tidy",
      "--completion-style=detailed",
    },
  })

  table.insert(servers, "clangd")
end

local cmake_ls = vim.fn.exepath("cmake-language-server")

if cmake_ls ~= "" then
  vim.lsp.config("cmake", {
    cmd = { cmake_ls },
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

  table.insert(servers, "cmake")
end

vim.lsp.enable(servers)
