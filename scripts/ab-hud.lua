local overlay = mp.create_osd_overlay("ass-events")

local function format_time(t)
    if type(t) ~= "number" then return "--:--.--" end
    local mins = math.floor(t / 60)
    local secs = t % 60
    return string.format("%02d:%05.2f", mins, secs)
end

local function update_ab_overlay()
    local a = mp.get_property_number("ab-loop-a")
    local b = mp.get_property_number("ab-loop-b")

    if not a and not b then
        overlay:remove()
        return
    end

    -- {\an9} 右上角對齊
    local style = "{\\an9\\fs28\\bord1.5\\shad0\\1c&HFFFFFF&\\3c&H000000&}"
    local time_range = string.format("A-B Loop: %s ~ %s", format_time(a), format_time(b))

    if a and b then
        -- local dur = math.abs(b - a)
        -- overlay.data = string.format("%s%s", style, time_range, dur)
        overlay.data = string.format("%s%s", style, time_range)
    else
        overlay.data = string.format("%s%s", style, time_range)
    end

    overlay:update()
end

mp.observe_property("ab-loop-a", "number", update_ab_overlay)
mp.observe_property("ab-loop-b", "number", update_ab_overlay)

