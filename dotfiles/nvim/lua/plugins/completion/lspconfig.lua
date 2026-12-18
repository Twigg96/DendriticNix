vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig"},
	{ src = "https://github.com/saghen/blink.cmp"},
	{ src = "https://github.com/saghen/blink.lib"},
	{ src = "https://github.com/folke/lazydev.nvim"},
})

local hostname = vim.uv.os_gethostname()
local lowerHostname = string.lower(hostname)

vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> { }",
			},
			formatting = {
				command = { "alejandra" },
			},
			options = {
				nixos = {
					expr = '(builtins.getFlake "~/.dotfiles/.nixos").nixosConfigurations.'
						.. lowerHostname
						.. ".options",
				},
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			-- Tell the server to let Neovim handle snippet expansion
			completion = {
				callSnippet = "Replace",
			},
			-- Use LuaJIT (which Neovim uses)
			runtime = {
				version = "LuaJIT",
			},
		},
	},
})
vim.lsp.enable({
	"lua_ls",
	"ts_ls",
	"pylsp",
	"cssls",
	"svelte",
	"nixd",
	"rust_analyzer",
	"emmet_language_server",
})

vim.o.winborder = "rounded"


require("lazydev").setup()

local cmp = require("blink.cmp")

-- Build native fuzzy matcher
cmp.build():pwait()

vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", {
    fg = "#89b4fa",
})

cmp.setup({
    fuzzy = {
        implementation = "rust",
    },

    appearance = {
        use_nvim_cmp_as_default = true,
    },

    keymap = {
        ["<Tab>"] = {
            "select_next",
            "snippet_forward",
            "fallback",
        },
    },

    signature = {
        enabled = false,
    },

    completion = {
        trigger = {
            show_on_insert = true,
            show_on_trigger_character = true,
            show_on_keyword = true,
            show_on_backspace = true,
        },

        list = {
            selection = {
                preselect = false,
                auto_insert = true,
            },
        },

        menu = {
            auto_show = true,
            border = "rounded",
            min_width = 35,
            auto_show_delay_ms = 100,
        },
    },

    sources = {
        default = {
            "lazydev",
            "lsp",
            "snippets",
            "buffer",
            "path",
        },

        providers = {
            lazydev = {
                name = "LazyDev",
                module = "lazydev.integrations.blink",
                score_offset = 100,
            },
        },
    },
})
