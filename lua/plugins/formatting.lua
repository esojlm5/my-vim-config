return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "prettierd" } },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      for _, formatters in pairs(opts.formatters_by_ft or {}) do
        for i, f in ipairs(formatters) do
          if f == "prettier" then
            formatters[i] = "prettierd"
          end
        end
      end
      opts.formatters = opts.formatters or {}
      opts.formatters.prettierd = opts.formatters.prettier
      opts.formatters.prettier = nil
    end,
  },
}
