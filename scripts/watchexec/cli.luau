local process = require("@lune/process")

local exports = {}

function exports.Duration(x: { minutes: number?, seconds: number? })
	return setmetatable(x, {
		__tostring = function(self)
			local parts = {}
			if self.minutes ~= nil then
				table.insert(parts, tostring(self.minutes) .. "min")
			end
			if self.seconds ~= nil then
				table.insert(parts, tostring(self.seconds) .. "s")
			end
			return table.concat(parts, " ")
		end,
	})
end
export type Duration = typeof(exports.Duration({} :: { minutes: number?, seconds: number? }))

export type Watcher = {
	command: { string },

	delay_run: Duration?,
	env: { string }?,
	socket: { string }?,
	shell: string?,
	stop_signal: string?,
	stop_timeout: Duration?,
	workdir: string?,
	wrap_process: ("group" | "session" | "none")?,

	debounce: Duration?,
	emit_events_to: ("none" | "stdio" | "file" | "json-stdio" | "json-file")?,
	map_signal: { string }?,
	on_busy_update: ("do-nothing" | "queue" | "restart" | "signal")?,
	poll: Duration?,
	postpone: true?,
	signal: string?,
	stdin_quit: true?,

	exts: { string }?,
	filter: string?,
	filter_file: string?,
	filter_prog: string?,
	fs_events: { "access" | "create" | "remove" | "rename" | "modify" }?,
	ignore: string?,
	ignore_file: string?,
	ignore_nothing: true?,
	no_default_ignore: true?,
	no_discover_ignore: true?,
	no_global_ignore: true?,
	no_meta: true?,
	no_project_ignore: true?,
	no_vcs_ignore: true?,
	project_origin: string?,
	watch: { string }?,
	watch_non_recursive: { string }?,
	watch_file: string?,
}

function exports.run_watcher(watcher: Watcher)
	local command = watcher.command
	watcher.command = {}

	local args = {}
	for key, value in watcher :: { [string]: any } do
		local arg_key = "--" .. key:gsub("_", "-")
		if type(value) == "boolean" then
			if value then
				table.insert(args, arg_key)
			end
		elseif type(value) == "string" then
			table.insert(args, arg_key .. "=" .. value)
		elseif type(value) == "table" then
			if getmetatable(value) ~= nil then
				table.insert(args, arg_key .. "=" .. tostring(value))
			else
				for _, v in value do
					table.insert(args, arg_key .. "=" .. tostring(v))
				end
			end
		else
			error("Unexpected type for key: " .. key)
		end
	end
	
	for _, part in command do
		table.insert(args, part)
	end

	process.exec("watchexec", args)
end

return exports
