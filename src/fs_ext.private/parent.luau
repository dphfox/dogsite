local function parent(path: string): string
	path = path:gsub("[/\\]$", "")
	local child_part = path:match("([^/\\]+)$")
	return if child_part == nil then "" else path:sub(1, -#child_part - 2)
end

return parent
