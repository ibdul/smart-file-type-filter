--- @since 25.5.31

local yazi = ya
local plugin_name = "Smart File Type Filter"

local hovered = yazi.sync(function()
	local context = cx
	local h = context.active.current.hovered
	if not h then
		return {}
	end

	return {
		url = h.url,
		is_dir = h.cha.is_dir,
		unique = #context.active.current.files == 1,
	}
end)

local function prompt()
	return yazi.input({
		title = plugin_name .. ":",
		pos = { "center", w = 50 },
		position = { "center", w = 50 }, -- TODO: remove
		realtime = true,
		debounce = 0.1,
	})
end

local type_regex = {
	audio = ".(mp3|flac|wav|ogg|m4a|m4b|wma|aiff|alac|opus|aac)$",
	video = ".(mp4|mkv|avi|mov|wmv|flv|webm|mpg|mpeg|3gp|ts)$",
	image = ".(jpg|jpeg|png|gif|bmp|tiff|webp|svg|heic|psd)$",
	document = ".(pdf|docx|doc|txt|odt|rtf|md|tex)$",
	archive = ".(zip|tar|gz|bz2|xz|rar|7z|tgz)$",
}

-- A new table to handle aliases
local type_aliases = {
	-- Audio aliases
	music = "audio",
	sound = "audio",

	-- Video aliases
	movie = "video",

	-- Image aliases
	photo = "image",
	picture = "image",

	-- Document aliases
	text = "document",
}

-- This function will parse the input string for flags
local function parse_input(input)
	local args = {}
	for arg in string.gmatch(input, "([^%s]+)") do
		table.insert(args, arg)
	end
	return args
end

local M = {}

M.entry = function()
	local input = prompt()

	while true do
		local value, event = input:recv()
		if event ~= 1 and event ~= 3 then
			yazi.emit("escape", { filter = true })
			break
		end

		local args = parse_input(value)

		if args[1] == "--type" and args[2] then
			local _type_name = args[2]:lower()
			local type_name = type_aliases[_type_name] or _type_name
			local regex = type_regex[type_name]

			if regex then
				value = regex
			end
		end

		yazi.emit("filter_do", { value, smart = true })

		local h = hovered()
		if h.unique and h.is_dir then
			yazi.emit("escape", { filter = true })
			yazi.emit("enter", {})
			input = prompt()
		elseif event == 1 then
			yazi.emit("escape", { filter = true })
			yazi.emit(h.is_dir and "enter" or "open", { h.url })
			break
		end
	end
end

return M
