-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.rename")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Herdr (prefix ctrl+a)
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+a>shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+a>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+a>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+a>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+a>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+a>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+a>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+a>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+a>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
-- Session layouts, migrated from tmuxifier (~/.tmuxifier/layouts).
local shell = "com.superlogical.terminal.shell"

-- Every layout names machine-local directories, so they live in local.lua,
-- which stays out of the dotfiles repo.
local layouts = {}
local loaded, extra = pcall(dofile, "/Users/gawrgare/.config/rex/local.lua")
if loaded and type(extra) == "table" then
	for label, spec in pairs(extra) do
		layouts[label] = spec
	end
end

local function open_layout(label, spec)
	local listed = rex.call("session.list")
	for _, session in ipairs(listed and listed.sessions or {}) do
		if session.label == label then
			return { session_id = session.session_id, existing = true }
		end
	end

	local windows = {}
	for _, tab in ipairs(spec.windows) do
		windows[#windows + 1] = {
			window_label = tab.label,
			layout = rex.layout.block({
				flavor = shell,
				options = { cwd = tab.cwd, command = tab.command },
			}),
		}
	end

	local created, err = rex.call("session.create", {
		label = label,
		initial_windows = windows,
	})
	if err ~= nil then
		error(err, 0)
	end

	return { session_id = created.session_id }
end

for label, spec in pairs(layouts) do
	rex.action({
		name = "layout_" .. label,
		title = "Open " .. label .. " layout",
		keywords = "tmuxifier session",
		run = function()
			return open_layout(label, spec)
		end,
	})
end

local path = (os.getenv("HOME") or "") .. "/.local/share/nvim/lazy/rex-navigator.nvim/rex/rex-navigator.lua"
local ok, nav = pcall(dofile, path)
if ok and type(nav) == "table" and nav.setup then
	nav.setup()
end

rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>z", "pane.zoom")

-- Ghostty (prefix ctrl+b)
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>shift+-", "pane.split", { direction = "down" })

-- WezTerm (leader alt+q)
rex.bind("alt+q>alt+q", "pane.send_key", { key = "alt+q" })
rex.bind("alt+q>c", "client.tab.new")
rex.bind("alt+q>x", "pane.close")
rex.bind("alt+q>b", "client.tab.previous")
rex.bind("alt+q>n", "client.tab.next")
rex.bind("alt+q>shift+\\", "pane.split", { direction = "right" })
rex.bind("alt+q>-", "pane.split", { direction = "down" })
rex.bind("alt+q>h", "pane.focus", { direction = "left" })
rex.bind("alt+q>j", "pane.focus", { direction = "down" })
rex.bind("alt+q>k", "pane.focus", { direction = "up" })
rex.bind("alt+q>l", "pane.focus", { direction = "right" })
rex.bind("alt+q>left", "pane.resize", { direction = "left", amount = 5 })
rex.bind("alt+q>right", "pane.resize", { direction = "right", amount = 5 })
rex.bind("alt+q>down", "pane.resize", { direction = "down", amount = 5 })
rex.bind("alt+q>up", "pane.resize", { direction = "up", amount = 5 })
rex.bind("alt+0", "client.tab.goto", { index = 1 })
rex.bind("alt+1", "client.tab.goto", { index = 2 })
rex.bind("alt+2", "client.tab.goto", { index = 3 })
rex.bind("alt+3", "client.tab.goto", { index = 4 })
rex.bind("alt+4", "client.tab.goto", { index = 5 })
rex.bind("alt+5", "client.tab.goto", { index = 6 })
rex.bind("alt+6", "client.tab.goto", { index = 7 })
rex.bind("alt+7", "client.tab.goto", { index = 8 })
rex.bind("alt+8", "client.tab.goto", { index = 9 })
rex.bind("alt+9", "client.tab.goto", { index = 10 })
