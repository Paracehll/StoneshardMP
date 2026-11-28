draw_set_colour(c_white);

var lineNumber = function(arg0 = 1)
{
    return arg0 * 25;
};

scr_drawText(15, lineNumber(1), "seed: " + string(random_get_seed()), 16777215, 0, 0, global.f_dmg, 1);

if (!__is_undefined(o_globalmap_controller.endTime))
{
    scr_drawText(15, lineNumber(2), "time: " + string(o_globalmap_controller.endTime) + "s", 16777215, 0, 0, global.f_dmg, 1);
    scr_drawText(15, lineNumber(3), "FailCount: " + string(o_globalmap_controller.failCount), 16777215, 0, 0, global.f_dmg, 1);
}

if (instance_exists(o_cameraController))
{
    var _resolutionData = scr_cameraResolutionGet();
    var _scale = _resolutionData[0] / (camera_get_view_width(global.cameraMain) - global.gameframe_offset_left - global.gameframe_offset_top);
    scr_drawText(15, lineNumber(4), "zoom: " + string(_scale), 16777215, 0, 0, global.f_dmg, 1);
}

if (global.globalmapDebug)
{
    scr_drawText(15, lineNumber(5), "draw layer: " + string(drawLayer), 16777215, 0, 0, global.f_dmg, 1);
    
    if (drawDebug)
    {
        var xx = device_mouse_x(0) div 52;
        var yy = device_mouse_y(0) div 52;
        xx = clamp(xx, 0, global.worldWidth - 1);
        yy = clamp(yy, 0, global.worldHeight - 1);
        scr_glmap_drawDebug(xx, yy, 2, false, 175, 15);
    }
}

if (drawAnalytic)
{
    var _yy = 45;
    scr_drawText(200, lineNumber(1), "TotalTime", 16777215, 0, 0, global.f_dmg, 1);
    var _graph = scr_hoversDrawGraph(200, _yy, global.GlMapAnalytic.TotalTime);
    _yy += (_graph.h + 15);
    
    if (drawAnalyticFull)
    {
        scr_drawText(200, _yy, "Seed Generation Time", 16777215, 0, 0, global.f_dmg, 1);
        _yy += 25;
        _graph = scr_hoversDrawGraph(200, _yy, global.GlMapAnalytic.GenTime, global.GlMapAnalytic.Seed);
        _yy += (_graph.h + 15);
        scr_drawText(200, _yy, "Fail Count", 16777215, 0, 0, global.f_dmg, 1);
        _yy += 25;
        _graph = scr_hoversDrawGraph(200, _yy, global.GlMapAnalytic.FailCount, global.GlMapAnalytic.TotalTime);
        _yy += (_graph.h + 15);
        scr_drawText(200, _yy, "Fail Seeds: " + string(global.GlMapAnalytic.FailSeed), 16777215, 0, 0, global.f_dmg, 1);
        _yy += 25;
        scr_drawText(200, _yy, "Fail Cause: " + string(global.GlMapAnalytic.FailCause), 16777215, 0, 0, global.f_dmg, 1);
    }
}

switch (drawLayer)
{
    case "Filter":
        var size = ds_map_size(global.locationMap);
        var key = ds_map_find_first(global.locationMap);
        var statMap = __dsDebuggerMapCreate();
        
        for (var i = 0; i < size; i++)
        {
            var location = ds_map_find_value(global.locationMap, key);
            var statCell = ds_map_find_value(statMap, location.class);
            
            if (__is_undefined(statCell))
            {
                ds_map_add(statMap, location.class, 1);
            }
            else
            {
                var _cell = ds_map_find_value(statMap, location.class);
                _cell++;
                ds_map_set(statMap, location.class, _cell);
            }
            
            key = ds_map_find_next(global.locationMap, key);
        }
        
        size = ds_map_size(statMap);
        key = ds_map_find_first(statMap);
        
        for (var i = 0; i < size; i++)
        {
            var number = ds_map_find_value(statMap, key);
            var _str = key + ": " + string(number);
            scr_drawText(600, 10 + (lineNumber(i) / 1.5), _str, 16777215, 0, 0, global.f_dmg, 1);
            key = ds_map_find_next(statMap, key);
        }
        
        statMap = __dsDebuggerMapDestroy(statMap);
        break;
}
