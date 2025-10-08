-- brincatex.lua
-- Standalone configuration and logic module for BrincaTeX

local M = {}

-- Default configuration
M.cfg = {
  stagename = {},
  agegroup  = {},
  theme     = { default = "animals" }
}

-- Trim helper
local function trim(s)
  return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Read configuration file
function M.load_config(path)
  path = path or "brincatex.conf"
  local file = io.open(path, "r")
  if not file then
    io.stderr:write("BrincaTeX: config file not found, using defaults.\n")
    return
  end

  local section
  for line in file:lines() do
    line = trim(line)
    if line ~= "" and not line:match("^#") and not line:match("^;") then
      local sec = line:match("^%[(.-)%]$")
      if sec then
        section = sec
        M.cfg[section] = M.cfg[section] or {}
      else
        local key, val = line:match("^(.-)=(.+)$")
        if key and val and section then
          M.cfg[section][trim(key)] = trim(val)
        end
      end
    end
  end
  file:close()
end

-- API functions
function M.stage_name(id)
  return M.cfg.stagename[id] or ("Stage " .. id)
end

function M.age_group(id)
  return M.cfg.agegroup[id] or "Unknown age group"
end

function M.theme()
  local env = os.getenv("THEME")
  if env and #env > 0 then return env end
  return M.cfg.theme.default or "space"
end

function M.seed()
  return os.date("%Y%m%d")
end

-- Allow running standalone for testing
if ... == nil then
  M.load_config()
  print("Testing brincatex.lua:")
  print("Stage A:", M.stage_name("A"), " | Age:", M.age_group("A"))
  print("Theme:", M.theme(), " | Seed:", M.seed())
end

return M

