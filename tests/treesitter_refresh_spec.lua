describe("treesitter refresh", function()
  it("publishes symbols once when the parse finishes synchronously", function()
    local count = 0
    require("aerial").setup({
      backends = { "treesitter" },
      post_add_all_symbols = function(_, symbols)
        count = count + 1
        return symbols
      end,
    })
    local bufnr = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { "local function example() end" })
    vim.bo[bufnr].filetype = "lua"
    require("aerial").open({ focus = false })
    vim.treesitter.get_parser(bufnr):parse()

    count = 0
    require("aerial.backends.treesitter").fetch_symbols(bufnr)
    assert.equals(1, count)
  end)
end)
