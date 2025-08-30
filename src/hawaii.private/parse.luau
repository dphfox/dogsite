local ast = require("@dogsite/hawaii.private/ast")

local function parse(html: string): ast.Document
	return ast.Document({
		children = {
			ast.Text({
				type = "Text",
				text = "not implemented yet",
			}),
		},
	})
end

return parse
