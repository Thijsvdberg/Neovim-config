local function current_buffer_dir()
    local current_buffer_path = vim.api.nvim_buf_get_name(0)
    return current_buffer_path ~= "" and vim.fs.dirname(current_buffer_path) or vim.uv.cwd()
end

local function find_nearest_package_json()
    local package_json = vim.fs.find("package.json", { upward = true, path = current_buffer_dir() })[1]
    return package_json and vim.fs.dirname(package_json) or nil
end

local function find_nearest_csproj()
    local csproj = vim.fs.find(function(name)
        return name:match("%.csproj$") ~= nil
    end, { upward = true, path = current_buffer_dir() })[1]
    return csproj and vim.fs.dirname(csproj) or nil
end

local function open_command_terminal_buffer(command, cwd)
    vim.cmd("enew")
    vim.fn.termopen(command, { cwd = cwd })
    vim.cmd("startinsert")
end

local function run_npm_command(opts)
    local project_root = find_nearest_package_json()
    if not project_root then
        vim.notify("No package.json found for current buffer path", vim.log.levels.ERROR)
        return
    end

    open_command_terminal_buffer(vim.list_extend({ "npm" }, opts.fargs), project_root)
end

local function run_dotnet_command(opts)
    local project_root = find_nearest_csproj()
    if not project_root then
        vim.notify("No .csproj found for current buffer path", vim.log.levels.ERROR)
        return
    end

    open_command_terminal_buffer(vim.list_extend({ "dotnet" }, opts.fargs), project_root)
end

vim.api.nvim_create_user_command("Npm", run_npm_command, {
    nargs = "+",
    complete = "shellcmd",
    desc = "Run npm command in nearest package.json directory",
})

vim.api.nvim_create_user_command("Dotnet", run_dotnet_command, {
    nargs = "+",
    complete = "shellcmd",
    desc = "Run dotnet command in nearest .csproj directory",
})

vim.cmd([[
cnoreabbrev <expr> npm getcmdtype() ==# ':' && getcmdline() =~# '^npm\>' ? 'Npm' : 'npm'
cnoreabbrev <expr> dotnet getcmdtype() ==# ':' && getcmdline() =~# '^dotnet\>' ? 'Dotnet' : 'dotnet'
]])
