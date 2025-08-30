local ast = require("@dogsite/krampus.private/ast")

local function parse(markdown: string): ast.Document
	return ast.Document({
		children = {
			ast.Text({
				type = "Text",
				text = "not implemented yet",
			}),
		},
		attribute_lists = {},
	})
end

return parse
