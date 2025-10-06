require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

local status_ok, cmp = pcall(require,"cmp")
if status_ok then
  cmp.setup({
    mapping = {
      ["<Tab>"] = cmp.mapping(function(fallback)

        if cmp.visible() then
          cmp.confirm({select= true})
        else
          fallback()
        end
      end, {"i","s"}),
      ["<S-Tab>"] = cmp.mapping.select_prev_item(),
      ["<Down>"] = cmp.mapping.select_next_item(),
      ["<Up>"] = cmp.mapping.select_prev_item(),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-b>"] = cmp.mapping.scroll_docs(4),
    }
  })
end
