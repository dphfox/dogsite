local identity = require("@dogsite/luau_ext.private/identity")

export type SiteConfig = {
	name: string,
	description: string,
}

return identity :: identity.Identity<SiteConfig>
