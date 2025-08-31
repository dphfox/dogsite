local function join(first: string, second: string, ...: string): string
	local separator = first:match("[/\\]") or "/"
	first = first:gsub("[/\\]$", "")
	second = second:gsub("^[/\\]", "")
	local combined = first .. separator .. second
	if select("#", ...) == 0 then
		return combined
	else
		return join(combined, ...)
	end
end

return join
