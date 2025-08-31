local fs = require("@lune/fs")
local file = require("@dogsite/api_for_docs/file")

print(file("sibling.txt"))

if fs.isFile(file("sibling.txt").path) then
	return fs.readFile(file("sibling.txt").path)
else
	return "not found"
end
