local identity = require("@dogsite/luau_ext.private/identity")
type Identity<T> = identity.Identity<T>

local exports = {}

export type Document = {
	children: {AstNode},
	attribute_lists: {[string]: AttributeList}
}
exports.Document = identity :: Identity<Document>

export type AttributeList = {
	key_values: {[string]: string},
	id: string,
	classes: {string}
}
exports.AttributeList = identity :: Identity<AttributeList>

export type AstNode = 
	-- block level elements
	| Paragraph
	| Header
	| Blockquote
	| CodeBlock
	| OrderedList
	| UnorderedList
	| DefinitionList
	| Table
	| HorizontalRule
--	| MathBlock
--	| HtmlBlock
	-- span level elements
	| Text
	| Link
	| Image
	| CodeSpan
--	| MathSpan
--	| HtmlSpan
	| Footnote
	| Abbreviation
	-- other elements
	| Extension
exports.AstNode = identity :: Identity<AstNode>

-- block level elements

export type Paragraph = {
	type: "Paragraph",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Paragraph = identity :: Identity<Paragraph>

export type Header = {
	type: "Header",
	level: number,
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Header = identity :: Identity<Header>

export type Blockquote = {
	type: "Blockquote",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Blockquote = identity :: Identity<Blockquote>

export type CodeBlock = {
	type: "CodeBlock",
	attribute_list_id: string?,
	language: string?,
	code: string
}
exports.CodeBlock = identity :: Identity<CodeBlock>

export type OrderedList = {
	type: "OrderedList",
	items: {{
		attribute_list_id: string?,
		children: {AstNode}
	}}
}
exports.OrderedList = identity :: Identity<OrderedList>

export type UnorderedList = {
	type: "UnorderedList",
	items: {{
		attribute_list_id: string?,
		children: {AstNode}
	}}
}
exports.UnorderedList = identity :: Identity<UnorderedList>

export type DefinitionList = {
	type: "DefinitionList",
	items: {{
		term: {
			attribute_list_id: string?,
			children: {AstNode}
		},
		definition: {
			attribute_list_id: string?,
			children: {AstNode}
		}
	}}
}
exports.DefinitionList = identity :: Identity<DefinitionList>

export type Table = {
	type: "Table",
	attribute_list_id: string?,
	rows: {{
		row_type: "header" | "footer" | nil,
		cells_in_row: {{
			children: {AstNode}
		}}
	}},
	columns: {{
		alignment: "left" | "centre" | "right" | nil,
	}}
}
exports.Table = identity :: Identity<Table>

export type HorizontalRule = {
	type: "HorizontalRule"
}
exports.HorizontalRule = identity :: Identity<HorizontalRule>

-- not supported
-- export type MathBlock = {
-- 	type: "MathBlock",
-- 	attribute_list_id: string?
-- }
-- exports.MathBlock = identity :: Identity<MathBlock>

-- not supported
-- export type HtmlBlock = {
-- 	type: "HtmlBlock",
-- 	attribute_list_id: string?
-- }
-- exports.HtmlBlock = identity :: Identity<HtmlBlock>

-- span level elements

export type Text = {
	type: "Text",
	text: string
}
exports.Text = identity :: Identity<Text>

export type Link = {
	type: "Link",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Link = identity :: Identity<Link>

export type Image = {
	type: "Image",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Image = identity :: Identity<Image>

export type CodeSpan = {
	type: "CodeSpan",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.CodeSpan = identity :: Identity<CodeSpan>

-- not supported
-- export type MathSpan = {
-- 	type: "MathSpan",
-- 	attribute_list_id: string?
-- }
-- exports.MathSpan = identity :: Identity<MathSpan>

-- not supported
-- export type HtmlSpan = {
-- 	type: "HtmlSpan",
-- 	attribute_list_id: string?,
-- 	children: {AstNode}
-- }
-- exports.HtmlSpan = identity :: Identity<HtmlSpan>

export type Footnote = {
	type: "Footnote",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Footnote = identity :: Identity<Footnote>

export type Abbreviation = {
	type: "Abbreviation",
	attribute_list_id: string?,
	children: {AstNode}
}
exports.Abbreviation = identity :: Identity<Abbreviation>

-- other elements

export type Extension = {
	type: "Extension",
	name_tag: string,
	attribute_list: AttributeList
}
exports.Extension = identity :: Identity<Extension>

return exports