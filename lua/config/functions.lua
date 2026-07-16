
function is_git_mergetool_session()
    if vim.fn.argc() ~= 4 then
        return false
    end

    local args = vim.fn.argv()
    for i = 1, 4 do
        local path = args[i]
        if type(path) ~= "string" or path == "" then
            return false
        end
        if vim.fn.isdirectory(path) == 1 then
            return false
        end
    end

    return true
end
