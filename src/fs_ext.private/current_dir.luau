local parent = require("@dogsite/fs_ext.private/parent")

local function current_dir(level: number?): string
	local current_file: string = debug.info((level or 1) + 1, "s")
	return parent(current_file)
end

return current_dir
