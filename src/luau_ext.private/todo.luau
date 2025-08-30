local function todo(message: string?): never
	if message ~= nil then
		error("todo: " .. message, 2)
	else
		error("todo", 2)
	end
end

return todo
