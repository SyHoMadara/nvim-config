-- ~/.config/nvim/lua/custom/venv_terminal.lua

-- Open using the lua command `:lua open_venv_terminal()`
function _G.open_venv_terminal()
  local ok, venv_selector = pcall(require, "venv-selector")
  if not ok then
    print("Error: Could not load venv-selector")
    return
  end

  local venv_path
  if venv_selector.venv then
    venv_path = venv_selector.venv()
  elseif venv_selector.python then
    local python_path = venv_selector.python()
    if python_path then
      venv_path = python_path:match("(.+)/bin/python")
    end
  end

  if venv_path and venv_path ~= "" then
    local cmd = string.format("source %s/bin/activate", venv_path)
    print(cmd)
    -- require("nvterm.terminal").toggle { pos = "sp", id = "htoggleTerm" }
    -- require("nvterm.terminal").send (cmd, "htoggleTerm")
  else
    print("No virtual environment selected or path unavailable")
  end
end
