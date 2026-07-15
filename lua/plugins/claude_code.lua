return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim", "folke/which-key.nvim" },
  config = true,
  keys = {
    { "<leader>a", nil, desc = "AI/Claude Code" },
    -- Main commands
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    -- Settings
    { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select model" },
    -- Files
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file from tree",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
    },
    { "<leader>al", "<cmd>ClaudeCodeClear<cr>", desc = "Clear context" },
    -- Diff management
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    { "<leader>aq", "<cmd>ClaudeCodeDiffCancel<cr>", desc = "Cancel diff" },
  },
  init = function()
    local wk = require("which-key")
    wk.add({
      { "<leader>a", group = "Claude Code", icon = { icon = "󰚩", color = "purple" } },
      { "<leader>ac", desc = "Toggle Claude" },
      { "<leader>af", desc = "Focus Claude" },
      { "<leader>ar", desc = "Resume Claude" },
      { "<leader>aC", desc = "Continue Claude" },
      { "<leader>am", desc = "Select model" },
      { "<leader>ab", desc = "Add current buffer" },
      { "<leader>as", desc = "Send selection" },
      { "<leader>al", desc = "Clear context" },
      { "<leader>aa", desc = "Accept diff" },
      { "<leader>ad", desc = "Deny diff" },
      { "<leader>aq", desc = "Cancel diff" },
    })
  end,
}
