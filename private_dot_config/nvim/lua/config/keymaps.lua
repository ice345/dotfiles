local map = vim.keymap.set

-- Code tools that are intentionally more specific than LazyVim's default formatter.
map("n", "<leader>cR", function()
  vim.cmd("!cargo clippy --fix --allow-dirty --allow-staged")
end, { desc = "Rust clippy fix" })

map("n", "<leader>cP", function()
  vim.cmd("!prettier --write %")
  vim.cmd("edit!")
end, { silent = true, desc = "Prettier format file" })

-- Marks.
map("n", "<leader>ml", "<cmd>MarksListBuf<cr>", { desc = "Marks list buffer" })
map("n", "<leader>mL", "<cmd>MarksListAll<cr>", { desc = "Marks list all" })
map("n", "<leader>md", "<cmd>delmarks!<cr>", { desc = "Marks delete all" })
map("n", "<leader>mD", ":delmarks ", { desc = "Marks delete specific" })
map("n", "<leader>mn", "']'", { desc = "Next mark" })
map("n", "<leader>mp", "'['", { desc = "Previous mark" })

-- Markdown editing helpers.
map("v", "<leader>mF", function()
  vim.cmd([[!tr -s " " | column -t -s '|' -o '|']])
end, { desc = "Format selected Markdown table" })

map("n", "<leader>mh", function()
  local line = vim.api.nvim_get_current_line()
  if line:match("^##+ ") then
    vim.api.nvim_set_current_line(line:gsub("^#", "", 1))
  end
end, { desc = "Markdown heading down" })

map("n", "<leader>mH", function()
  local line = vim.api.nvim_get_current_line()
  if line:match("^##* ") then
    vim.api.nvim_set_current_line("#" .. line)
  end
end, { desc = "Markdown heading up" })

local function markdown_link_target()
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2] + 1

  for start_col, target, end_col in line:gmatch("()%b[]%((.-)%)()") do
    if col >= start_col and col <= end_col then
      return target
    end
  end

  for start_col, target, end_col in line:gmatch("()%[%[([^%]]+)%]%]()") do
    if col >= start_col and col <= end_col then
      return target
    end
  end
end

local function open_markdown_link(fallback)
  local function native_fallback()
    local keys = vim.api.nvim_replace_termcodes(fallback, true, false, true)
    vim.cmd.normal({ tostring(vim.v.count1) .. keys, bang = true })
  end
  -- Enter is a line motion during diff, even when the line contains a link.
  if vim.wo.diff and fallback == "<CR>" then
    native_fallback()
    return
  end
  local reader = package.loaded["markdown-table-wrap.reader"]
  if reader and reader.is_reader(0) then
    if fallback == "gf" then
      require("markdown-table-wrap").action("open")
    else
      native_fallback()
    end
    return
  end
  local target = markdown_link_target()
  if not target or target == "" then
    native_fallback()
    return
  end

  if target:match("^%a[%w+.-]*://") then
    vim.ui.open(target)
    return
  end

  target = target:gsub("#.*$", "")
  if target == "" then
    return
  end

  local current = vim.api.nvim_buf_get_name(0)
  local base = current ~= "" and vim.fn.fnamemodify(current, ":p:h") or vim.fn.getcwd()
  local path = vim.fn.fnamemodify(base .. "/" .. target, ":p")
  vim.cmd.edit(vim.fn.fnameescape(path))
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(event)
    map("n", "<cr>", function()
      open_markdown_link("<CR>")
    end, {
      buffer = event.buf,
      desc = "Open Markdown link",
      silent = true,
    })
    map("n", "gf", function()
      open_markdown_link("gf")
    end, {
      buffer = event.buf,
      desc = "Open Markdown link",
      silent = true,
    })
  end,
})
