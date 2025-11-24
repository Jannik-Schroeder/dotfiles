return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local harpoon = require("harpoon")

		-- REQUIRED
		harpoon:setup()
		-- REQUIRED

		-- Add/Prepend files
		vim.keymap.set("n", "<leader>A", function()
			harpoon:list():prepend()
		end, { desc = "Harpoon prepend file" })

		vim.keymap.set("n", "<leader>a", function()
			harpoon:list():add()
		end, { desc = "Harpoon add file" })

		-- Toggle menu
		vim.keymap.set("n", "<C-e>", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon toggle menu" })

		-- Select files
		vim.keymap.set("n", "<C-h>", function()
			harpoon:list():select(1)
		end, { desc = "Harpoon select 1" })

		vim.keymap.set("n", "<C-t>", function()
			harpoon:list():select(2)
		end, { desc = "Harpoon select 2" })

		vim.keymap.set("n", "<C-n>", function()
			harpoon:list():select(3)
		end, { desc = "Harpoon select 3" })

		vim.keymap.set("n", "<C-s>", function()
			harpoon:list():select(4)
		end, { desc = "Harpoon select 4" })

		-- Replace at position
		vim.keymap.set("n", "<leader><C-h>", function()
			harpoon:list():replace_at(1)
		end, { desc = "Harpoon replace at 1" })

		vim.keymap.set("n", "<leader><C-t>", function()
			harpoon:list():replace_at(2)
		end, { desc = "Harpoon replace at 2" })

		vim.keymap.set("n", "<leader><C-n>", function()
			harpoon:list():replace_at(3)
		end, { desc = "Harpoon replace at 3" })

		vim.keymap.set("n", "<leader><C-s>", function()
			harpoon:list():replace_at(4)
		end, { desc = "Harpoon replace at 4" })

		-- Toggle previous & next buffers
		vim.keymap.set("n", "<C-S-P>", function()
			harpoon:list():prev()
		end, { desc = "Harpoon previous" })

		vim.keymap.set("n", "<C-S-N>", function()
			harpoon:list():next()
		end, { desc = "Harpoon next" })
	end,
}
