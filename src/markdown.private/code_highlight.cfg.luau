local identity = require("@dogsite/luau_ext.private/identity")

export type CodeHighlightConfig = {
	command: string,
	args: { string },
}

return identity :: identity.Identity<CodeHighlightConfig>
