local fs = require("@lune/fs")

if not fs.isFile(".root-of-repository") then
	error("This script must be run from the root of the Dogsite repository.")
end

local KRAMDOWN_TESTS = "src/krampus.private/kramdown-tests"

local krampus = require("@src/krampus.private")
