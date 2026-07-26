local M = {}

function M.apply(config)
	config.default_prog = {
		"wsl.exe",
		"-d",
		"Ubuntu",
		"--cd",
		"~",
	}
end

return M