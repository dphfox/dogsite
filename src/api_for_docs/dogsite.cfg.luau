local identity = require("@dogsite/luau_ext.private/identity")
local markdown_cfg = require("@dogsite/markdown.private/markdown.cfg")

export type SiteConfig = {
	name: string,
	description: string,

	markdown: markdown_cfg.MarkdownConfig,
}

return identity :: identity.Identity<SiteConfig>
