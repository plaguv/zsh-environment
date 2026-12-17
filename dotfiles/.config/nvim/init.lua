require("config.options")
require("config.keymaps")
require("config.lazy")

local override = vim.fn.stdpath("config") .. "/init.local.lua"
local _, err, code = vim.uv.fs_lstat(override)
if err and code ~= "ENOENT" then
	error(err)
elseif not err then
	dofile(override)
end
