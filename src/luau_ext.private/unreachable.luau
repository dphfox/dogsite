local function unreachable(x: never): never
	error("unreachable", 2)
end

return unreachable
