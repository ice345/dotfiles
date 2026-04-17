-- local wk = require("which-key")
--
-- wk.add({
--   { "<leader>m", group = "markdown/typst/marks", mode = { "n", "v" } },
-- })

vim.keymap.set("n", "<leader>cg", function()
  vim.cmd("!cargo clippy --fix --allow-dirty --allow-staged")
end, { desc = "Clippy Auto Fix" })
vim.keymap.set("n", "<leader>ce", ":CopilotEnable<CR>", { desc = "Copilot Enable" })
vim.keymap.set("n", "<leader>cq", ":CopilotDisable<CR>", { desc = "Copilot Disable" })
vim.keymap.set("n", "<leader>cz", ":CopilotStatus<CR>", { desc = "Copilot Status" })
vim.keymap.set("n", "<leader>mo", ":Glow<CR>", { desc = "Markdown Preview" })
vim.keymap.set("n", "<leader>mc", ":Glow!<CR>", { desc = "Markdown Preview Close" })
vim.keymap.set("n", "<leader>mt", "<cmd>TypstPreview<CR>", { desc = "Start Typst Preview" })
vim.keymap.set("n", "<leader>mw", "<cmd>TypstPreviewToggle<CR>", { desc = "Compile Typst To Preview" })
-- Marks 快捷键：显示、清除、跳转
vim.keymap.set("n", "<leader>ml", ":MarksListBuf<CR>", { desc = "List buffer marks" })
vim.keymap.set("n", "<leader>mL", ":MarksListAll<CR>", { desc = "List all marks" })
vim.keymap.set("n", "<leader>md", ":delmarks!<CR>", { desc = "Delete all marks" })
vim.keymap.set("n", "<leader>mD", ":delmarks ", { desc = "Delete specific mark" }) -- 等待用户输入 mark 名
vim.keymap.set("n", "<leader>mn", "']'", { desc = "Next mark" }) -- 内置映射，跳到下一个标记
vim.keymap.set("n", "<leader>mp", "'['", { desc = "Previous mark" }) -- 上一个标记
vim.keymap.set("n", "<leader>ct", function()
  vim.cmd("!prettier --write %")
  vim.cmd("edit!")
end, { noremap = true, silent = true, desc = "Prettier format file" })
-- 表格对齐
vim.keymap.set("v", "<leader>mf", function()
  vim.cmd([[!tr -s " " | column -t -s '|' -o '|']])
end, { desc = "Format table (Markdown)" })
--- 减少#
vim.keymap.set("n", "<leader>mm", function()
  local line = vim.api.nvim_get_current_line()
  -- 只处理 Markdown 标题
  if line:match("^##+ ") then
    line = line:gsub("^#", "", 1)
    vim.api.nvim_set_current_line(line)
  end
end, { desc = "Markdown heading demote" })
--- 增加#
vim.keymap.set("n", "<leader>mM", function()
  local line = vim.api.nvim_get_current_line()
  -- 只处理 Markdown 标题
  if line:match("^##* ") then
    line = "#" .. line
    vim.api.nvim_set_current_line(line)
  end
end, { desc = "Markdown heading promote" })
