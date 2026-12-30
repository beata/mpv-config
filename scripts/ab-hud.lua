local overlay = mp.create_osd_overlay("ass-events")

-- {\an9} 右上角對齊
local STYLE = "{\\an9\\fs28\\bord1.5\\shad0\\1c&HFFFFFF&\\3c&H000000&}"

local function format_time(t)
    if type(t) ~= "number" then return "--:--.--" end
    return string.format("%02d:%05.2f", math.floor(t / 60), t % 60)
end

local function update_ab_overlay()
    local a = mp.get_property_number("ab-loop-a")
    local b = mp.get_property_number("ab-loop-b")

    if not a and not b then
        overlay:remove()
        return
    end

    overlay.data = STYLE .. string.format("A-B Loop: %s ~ %s", format_time(a), format_time(b))
    overlay:update()
end

mp.observe_property("ab-loop-a", "number", update_ab_overlay)
mp.observe_property("ab-loop-b", "number", update_ab_overlay)
