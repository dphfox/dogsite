return require("@dogsite/dogsite.cfg")({
	name = "Dogsite",
	description = "Static documentation generator.",

	markdown = require("@dogsite/markdown_builtin.cfg"),
})
