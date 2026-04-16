vim.keymap.set("n", "<leader>x", function()
  local file = vim.fn.expand("%")

  if file:match("%.c$") then
    vim.cmd("w")
    vim.cmd("!gcc % -o %:r && ./%:r")
  elseif file:match("%.cpp$") then
    vim.cmd("w")
    vim.cmd("!g++ % -o %:r && ./%:r")
  elseif file:match("%.py$") then
    vim.cmd("w")
    vim.cmd("!python %")
  elseif file:match("%.rs$") then
    vim.cmd("w")
    vim.cmd("!rustc % && ./%:r")
  elseif file:match("%.go$") then
    vim.cmd("w")
    vim.cmd("!go run %")
  elseif file:match("%.js$") then
    vim.cmd("w")
    vim.cmd("!node %")
  else
    print("Unknown file type")
  end
end, { desc = "Run current file" })
