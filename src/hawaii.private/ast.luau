local identity = require("@dogsite/luau_ext.private/identity")
type Identity<T> = identity.Identity<T>

local exports = {}

export type Document = {
	children: {AstNode},
}
exports.Document = identity :: Identity<Document>

export type AstNode = 
	| Tag
	| Text
exports.AstNode = identity :: Identity<AstNode>

export type Tag = {
	type: "Tag",
	tag: string,
	attributes: {[string]: string},
	encloses: {AstNode}? -- nil for self-closing tags, {} for non-self-closing tags
}
exports.Tag = identity :: Identity<Tag>

export type Text = {
	type: "Text",
	text: string
}
exports.Text = identity :: Identity<Text>

return exports