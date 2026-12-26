return {
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
		keys = {
			{ "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview" },
			{ "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Fermer Diffview" },
		},
	},
}
