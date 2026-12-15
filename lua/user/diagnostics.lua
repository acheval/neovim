local signs = {
  [vim.diagnostic.severity.ERROR] = "󰅚 ",
  [vim.diagnostic.severity.WARN]  = "󰀪 ",
  [vim.diagnostic.severity.INFO]  = "󰋽 ",
  [vim.diagnostic.severity.HINT]  = "󰌶 ",
}

vim.diagnostic.config({
  -- Signs in the gutter/signcolumn
  signs = {
    text = signs,
  },
  -- Disable inline virtual text
  virtual_text = false,
  -- Underline code with issues
  underline = true,
  -- Sort by severity so errors show before warnings
  severity_sort = true,
  -- Floating preview window styling
  float = {
    border = "rounded",
    source = "if_many",
    header = "",
    prefix = "",
    focusable = false,
  },
})

-- Automatically show diagnostics in a floating window on CursorHold
local diag_group = vim.api.nvim_create_augroup("DiagnosticCursorHold", { clear = true })
vim.api.nvim_create_autocmd("CursorHold", {
  group = diag_group,
  callback = function()
    -- Only open float if not already inside a floating window
    if vim.api.nvim_win_get_config(0).relative == "" then
      vim.diagnostic.open_float(nil, {
        focusable = false,
        scope = "cursor",
        close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      })
    end
  end,
  desc = "Show floating diagnostics on cursor hold",
})
