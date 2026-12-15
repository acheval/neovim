local function reload_config()
    -- Clear non-plugin user and functions modules from Lua's package cache
    for name, _ in pairs(package.loaded) do
        if (name:match('^user') or name:match('^functions')) and not name:match('nvim%-tree') then
            package.loaded[name] = nil
        end
    end

    local myvimrc = vim.env.MYVIMRC
    if not myvimrc or myvimrc == "" then
        myvimrc = vim.fn.stdpath("config") .. "/init.lua"
    end

    local ok, err = pcall(dofile, myvimrc)
    if ok then
        vim.notify("Nvim configuration reloaded!", vim.log.levels.INFO, { title = "Config Reload" })
    else
        vim.notify("Error reloading configuration: " .. tostring(err), vim.log.levels.ERROR, { title = "Config Reload" })
    end
end

_G.ReloadConfig = reload_config

-- Automatically reload when modifying files in lua/user/, lua/functions/, or init.lua
local augroup = vim.api.nvim_create_augroup("AutoReloadConfig", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
    group = augroup,
    pattern = {
        "*/nvim/init.lua",
        "*/nvim/lua/user/*.lua",
        "*/nvim/lua/functions/*.lua",
    },
    callback = function()
        reload_config()
    end,
    desc = "Reload user configuration on save",
})
