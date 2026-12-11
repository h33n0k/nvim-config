require('toggleterm').setup {
	size = 10,
	hide_numbers = true,
	shade_filetypes = {},
	shade_terminals = true,
	shading_factor = 2,
	start_in_insert = true,
	insert_mappings = true,
	persist_size = true,
	direction = 'float',
	close_on_exit = true,
	shell = vim.o.shell,
}

local Terminal = require('toggleterm.terminal').Terminal

local lazygitTerminal = Terminal:new { cmd = 'lazygit', direction = 'float' }
function _G.term_lazygit()
	lazygitTerminal:toggle()
end

local lazydockerTerminal = Terminal:new { cmd = 'lazydocker', direction = 'float' }
function _G.term_lazydocker()
	lazydockerTerminal:toggle()
end

local yaziTerminal = Terminal:new { cmd = 'yazi', direction = 'float' }
function _G.term_yazi()
	yaziTerminal:toggle()
end

local sptTerminal = Terminal:new { cmd = 'spotatui', direction = 'float' }
function _G.term_spt()
	sptTerminal:toggle()
end

local shellTerminal = Terminal:new { cmd = 'zsh', direction = 'float' }
function _G.term_shell()
	shellTerminal:toggle()
end

local cursorTerminal = Terminal:new {
	cmd = 'opencode',
	direction = 'vertical',
	auto_scroll = false,
}

function _G.term_cursor()
	local size = math.floor(vim.o.columns * 0.4)
	cursorTerminal:toggle(size)
end
