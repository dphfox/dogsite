local bar = require("@self/foo/bar")
local baz = require("@self/foo/bar/baz")
local garb = require("@self/foo/garb")

local function check(name, actual, expected)
	if actual ~= expected then
		print(`\27[31m {name} should be "{expected}" but it was "{actual}" \27[0m`)
	end
end

check("bar", bar, "inside of foo")
check("baz", baz, "inside of bar")
check("garb", garb, "inside of foo")
