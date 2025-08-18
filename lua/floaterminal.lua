vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")
local state = {
	floating = {
		buf = -1,
		win = -1,
	},
}
local function create_floating_window(opts)
	opts = opts or {}
	-- Get the screen size
	local screen_width = vim.o.columns
	local screen_height = vim.o.lines

	-- Default to 80% of screen size if no custom width or height are provided
	width_percent = width_percent or 0.8
	height_percent = height_percent or 0.8

	-- Calculate the dimensions for the floating window
	local width = math.floor(screen_width * width_percent)
	local height = math.floor(screen_height * height_percent)

	-- Calculate the position to center the window
	local row = math.floor((screen_height - height) / 2)
	local col = math.floor((screen_width - width) / 2)

	-- Create a new buffer for the floating window
	local buf = nil
	if vim.api.nvim_buf_is_valid(opts.buf) then
		buf = opts.buf
	else
		buf = vim.api.nvim_create_buf(false, true) -- false = no file, true = scratch
	end

	-- Define the floating window options
	local opts = {
		relative = "editor",
		width = width,
		height = height,
		col = col,
		row = row,
		style = "minimal",
		border = "rounded", -- Optional: 'single', 'double', 'rounded', or 'none'
	}

	-- Open the floating window
	local win = vim.api.nvim_open_win(buf, true, opts)
	return { buf = buf, win = win }
end

-- Call the function to create the floating window function()
local toggle_terminal = function()
	if not vim.api.nvim_win_is_valid(state.floating.win) then
		state.floating = create_floating_window({ buf = state.floating.buf }) -- By default, it will take 80% of the screen size
		if vim.bo[state.floating.buf].buftype ~= "terminal" then
			vim.cmd.terminal()
		end
	else
		vim.api.nvim_win_hide(state.floating.win)
	end
end
vim.api.nvim_create_user_command("Floaterminal", toggle_terminal, {})
--vim.api.nvim_create_user_command("Floaterminal", create_floating_window, {})
vim.keymap.set({ "n", "t" }, "<space>tt", toggle_terminal)
