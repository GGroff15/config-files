return {
  {
    "mfussenegger/nvim-jdtls",
    enabled = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.jdtls = nil
    end,
  },
}
