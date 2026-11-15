local M = {}

local uv = vim.uv

local function tmux(cmd)
    local out = vim.fn.system(cmd)
    if vim.v.shell_error ~= 0 then
        return nil
    end
    return vim.trim(out)
end

local function register()
    local payload = vim.json.encode({
        pid = vim.fn.getpid(),
        socket = vim.v.servername,
        cwd = vim.fn.getcwd(),
        tty = tmux("tmux display-message -p '#{pane_tty}'"),
        pane = tmux("tmux display-message -p '#{pane_id}'"),
        session = tmux("tmux display-message -p '#{session_name}'"),
    })

    local pipe = uv.new_pipe(false)

    pipe:connect("/tmp/nvim-daemon.sock", function(err)
        if err then
            pipe:close()
            return
        end

        pipe:write(payload .. "\n", function()
            pipe:shutdown(function()
                pipe:close()
            end)
        end)
    end)
end

function M.register()
  -- Register once on startup
  vim.schedule(register)

  -- Register every time Neovim gains focus
  vim.api.nvim_create_autocmd("FocusGained", {
    callback = function()
      vim.schedule(register)
    end,
  })
end

return M
