local process = require("@lune/process")
local fs = require("@lune/fs")

local kramdown_command = "kramdown"
if process.os == "windows" then
	kramdown_command = "kramdown.bat"
end

local path_entries = (process.env.Path or process.env.PATH or process.env.path or ""):split(";")

local found = false
for _, look_in in path_entries do
	local full_path = look_in .. "/" .. kramdown_command
	if fs.isFile(full_path) then
		found = true
		break
	end
end

if not found then
	error(
		"It looks like `kramdown` is not installed or not in your PATH.\n\
		Kramdown is required for Dogsite's built-in markdown parsing.\n\
		Alternatively, specify a different markdown parser in your configuration.",
		0
	)
end

return require("@dogsite/api_for_docs/markdown.cfg")({
	command = kramdown_command,
	args = {},
})
