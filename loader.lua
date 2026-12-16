-- loader.lua
local PAYLOAD_URL = "https://raw.githubusercontent.com/zacchi120712/LT2-Vintage/main/payload.lua?v=10"
local ok, src = pcall(game.HttpGet, game, PAYLOAD_URL)
if not ok or not src or #src < 10 then
    warn("[loader] falhou baixar payload:", tostring(src))
    return
end

local fn, err = loadstring(src)
if not fn then
    warn("[loader] syntax error:", tostring(err))
    return
end

local ok2, err2 = pcall(fn)
if not ok2 then
    warn("[loader] runtime error:", tostring(err2))
end
