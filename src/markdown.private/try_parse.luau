local process = require("@lune/process")
local markdown_cfg = require("@dogsite/markdown.private/markdown.cfg")

local function try_parse(markdown: string, config: markdown_cfg.MarkdownConfig): string
	local kramdown = process.create(config.command, config.args)
	kramdown.stdin:write(markdown)
	kramdown.stdin:close()
	return kramdown.stdout:readToEnd()
end

return try_parse
