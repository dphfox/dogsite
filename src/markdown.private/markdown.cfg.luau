local identity = require("@dogsite/luau_ext.private/identity")

export type MarkdownConfig = {
	command: string,
	args: { string },
}

return identity :: identity.Identity<MarkdownConfig>
