local M = {}

local off_marker = vim.fn.stdpath("state") .. "/lsp-off"
local enable = vim.lsp.enable
local requested = {}

function M.is_on()
  return vim.uv.fs_stat(off_marker) == nil
end

function M.install()
  vim.lsp.enable = function(name, on)
    for _, n in ipairs(type(name) == "table" and name or { name }) do
      requested[n] = on ~= false or nil
    end
    if M.is_on() then
      enable(name, on)
    end
  end

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp_switch", { clear = true }),
    callback = function(ev)
      local client = vim.lsp.get_client_by_id(ev.data.client_id)
      if client and not M.is_on() then
        client:stop()
      end
    end,
  })
end

function M.set(on)
  local names = vim.tbl_keys(requested)
  if on then
    os.remove(off_marker)
    if #names > 0 then
      enable(names)
    end
  else
    assert(io.open(off_marker, "w")):close()
    if #names > 0 then
      enable(names, false)
    end
    for _, client in ipairs(vim.lsp.get_clients()) do
      client:stop()
    end
  end
  vim.notify("Language servers " .. (on and "on" or "off"), vim.log.levels.INFO)
end

function M.toggle()
  M.set(not M.is_on())
end

return M
