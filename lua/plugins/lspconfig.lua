return {
	"neovim/nvim-lspconfig",
	dependencies = { "hrsh7th/cmp-nvim-lsp" },
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

		vim.lsp.config("lua_ls", {
			capabilities = capabilities,
			settings = {
				Lua = {
					diagnostics = { globals = { "vim" } },
					workspace = { checkThirdParty = false },
					telemetry = { enable = false },
				},
			},
		})
		vim.lsp.enable("lua_ls")

		vim.lsp.config("tinymist", {
			settings = {
				formatterMode = "typstyle",
				exportPdf = "onType",
				semanticTokens = "disable",
			},
		})
		vim.lsp.enable("tinymist")

		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(event)
				local map = function(keys, action, description)
					vim.keymap.set("n", keys, action, {
						buffer = event.buf,
						desc = description,
					})
				end

				map("K", vim.lsp.buf.hover, "LSP: hover")
				map("gd", vim.lsp.buf.definition, "LSP: go to definition")
				map("gr", vim.lsp.buf.references, "LSP: find references")
				map("<leader>rn", vim.lsp.buf.rename, "LSP: rename symbol")
				map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
				map("<leader>e", vim.diagnostic.open_float, "LSP: show diagnostic")
			end,
		})
	end,
}
