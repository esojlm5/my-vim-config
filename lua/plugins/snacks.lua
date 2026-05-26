return {
  "snacks.nvim",
  opts = {
    scroll = { enabled = false },
    terminal = {
      cmd = vim.o.shell,
      win = {
        border = "rounded",
      },
    },
    picker = {
      sources = {
        explorer = {
          jump = {
            close = true,
          },
          layout = {
            preset = "default",
          },
        },
      },
    },
  },
  keys = {
    { "<C-/>", false },
    { "<C-_>", false },
    -- your fixed terminal
    {
      "<C-/>",
      function()
        Snacks.terminal(nil, { count = 0, persist = true, win = { position = "float" } })
      end,
      desc = "Main Terminal",
    },
    {
      "<C-_>",
      function()
        Snacks.terminal(nil, { count = 0, persist = true, win = { position = "float" } })
      end,
      desc = "Main Terminal",
    },
    {
      "<leader>t1",
      function()
        Snacks.terminal(nil, { count = 1, persist = true, win = { position = "float" } })
      end,
      desc = "Terminal 1",
    },
    {
      "<leader>t2",
      function()
        Snacks.terminal(nil, { count = 2, persist = true, win = { position = "float" } })
      end,
      desc = "Terminal 2",
    },
    {
      "<leader>t3",
      function()
        Snacks.terminal(nil, { count = 3, persist = true, win = { position = "float" } })
      end,
      desc = "Terminal 3",
    },
    -- different layouts
    {
      "<leader>th",
      function()
        Snacks.terminal(nil, {
          count = 4,
          persist = true,
          win = { position = "bottom", height = 0.3 },
        })
      end,
      desc = "Terminal Bottom",
    },
  },
}
