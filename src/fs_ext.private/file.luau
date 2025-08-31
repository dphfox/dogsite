local current_dir = require("@dogsite/fs_ext.private/current_dir")
local join = require("@dogsite/fs_ext.private/join")

export type File = {
	type: "file",
	path: string,
}

local function file(...: string): File
	return {
		type = "file",
		path = join(current_dir(2), ...),
	}
end

return file
