local M = {
  "pmizio/typescript-tools.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
}

local INITIALIZE_MODULE = "typescript-tools.protocol.initialize"
local INFERRED_COMMAND = "compilerOptionsForInferredProjects"

local function non_empty_dir(dir)
  for _ in vim.fs.dir(dir) do
    return true
  end
  return false
end

local function find_types_dir()
  local data = vim.fn.stdpath "data"
  local mason = vim.env.MASON or vim.fs.joinpath(data, "mason")
  local tsserver = vim.fn.resolve(vim.fn.exepath "tsserver")
  -- node_modules/typescript/lib/tsserver(.js) -> node_modules
  local modules = tsserver ~= "" and vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(tsserver)))

  local candidates = {
    vim.fs.joinpath(data, "types", "node_modules", "@types"),
    modules and vim.fs.joinpath(modules, "@types"),
    vim.fs.joinpath(mason, "packages", "typescript-language-server", "node_modules", "@types"),
    vim.fs.normalize "~/.bun/install/global/node_modules/@types",
  }

  for _, dir in ipairs(candidates) do
    if dir and non_empty_dir(dir) then
      return dir
    end
  end
end

local function patch_inferred_options(options)
  local ok, init = pcall(require, INITIALIZE_MODULE)
  if not ok or type(init) ~= "table" or type(init.handler) ~= "function" then
    return
  end

  local handle = init.handler
  init.handler = function(request, response, ...)
    return handle(function(message)
      if message.command == INFERRED_COMMAND and message.arguments then
        message.arguments.options = vim.tbl_extend("force", message.arguments.options or {}, options)
      end
      request(message)
    end, response, ...)
  end
end

function M.config()
  local lsp = require "user.lsp"
  local types_dir = find_types_dir()

  patch_inferred_options {
    target = "ESNext",
    module = "ESNext",
    moduleResolution = "Bundler",
    moduleDetection = "force",
    jsx = "react-jsx",
    typeRoots = types_dir and { types_dir } or nil,
  }

  require("typescript-tools").setup {
    on_attach = lsp.on_attach,
    capabilities = lsp.capabilities(),
  }
end

return M
