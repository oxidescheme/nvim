-- LSP and diagnostic highlighting groups - Direct semantic colors
local M = {}

function M.setup(colors, config)
	local c = colors.colors

	local highlights = {
		-- LSP semantic tokens
		["@lsp.type.class"] = { link = "@type" },
		["@lsp.type.decorator"] = { link = "@attribute" },
		["@lsp.type.enum"] = { link = "@type" },
		["@lsp.type.enumMember"] = { link = "@constant" },
		["@lsp.type.function"] = { link = "@function" },
		["@lsp.type.interface"] = { link = "@type" },
		-- Let Treesitter distinguish constant macros from callable macros.
		["@lsp.type.macro"] = {},
		["@lsp.type.method"] = { link = "@function.method" },
		["@lsp.type.modifier.scala"] = { link = "@keyword" },
		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.property"] = { link = "@property" },
		["@lsp.type.struct"] = { link = "@type" },
		["@lsp.type.type"] = { link = "@type" },
		["@lsp.type.typeParameter"] = { link = "@type" },
		["@lsp.type.variable"] = { link = "@variable" },
		-- Metals can report calls and constructors as variables after type errors.
		["@lsp.type.variable.scala"] = { link = "@none" },

		-- LSP semantic token modifiers
		-- Preserve each symbol's color when readonly or static.
		["@lsp.mod.readonly"] = {},
		["@lsp.mod.static"] = {},
		["@lsp.mod.deprecated"] = { fg = c.pink, strikethrough = true },
		["@lsp.typemod.parameter.readonly"] = { link = "Parameter" },
		["@lsp.typemod.function.static"] = { link = "Function" },
		["@lsp.typemod.method.static"] = { link = "Function" },

		-- Diagnostic highlights
		DiagnosticError = { fg = c.red },
		DiagnosticWarn = { fg = c.orange },
		DiagnosticInfo = { fg = c.blue },
		DiagnosticHint = { fg = c.text },

		-- Diagnostic underlines
		DiagnosticUnderlineError = { sp = c.red, undercurl = true },
		DiagnosticUnderlineWarn = { sp = c.orange, undercurl = true },
		DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
		DiagnosticUnderlineHint = { sp = c.text, undercurl = true },

		-- Diagnostic virtual text
		DiagnosticVirtualTextError = { fg = c.red, bg = "NONE" },
		DiagnosticVirtualTextWarn = { fg = c.orange, bg = "NONE" },
		DiagnosticVirtualTextInfo = { fg = c.blue, bg = "NONE" },
		DiagnosticVirtualTextHint = { fg = c.text, bg = "NONE" },

		-- LSP references
		LspReferenceText = { bg = c.surface0 },
		LspReferenceRead = { bg = c.surface0 },
		LspReferenceWrite = { bg = c.surface0 },

		-- LSP signature help
		LspSignatureActiveParameter = { fg = c.orange, bold = true },

		-- LSP code lens
		LspCodeLens = { fg = c.subtext1 },
		LspCodeLensSeparator = { fg = c.subtext2 },

		-- LSP inlay hints
		LspInlayHint = { fg = c.subtext1, bg = c.surface0 },
	}

	return highlights
end

return M
