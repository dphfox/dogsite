local cli = require("@self/cli")

print("Running watchexec, you may minimise this panel.")
print("Kill the terminal to stop watching.")

cli.run_watcher({
	command = { "lune", "run", "scripts/indexify" },
	watch = { "src" },
	exts = { "lua", "luau" },
	fs_events = { "create", "remove", "rename" } :: any,
})

while true do
	task.wait(math.huge)
end
