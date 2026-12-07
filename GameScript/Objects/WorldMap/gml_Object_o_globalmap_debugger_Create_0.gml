global.globalmapDebug = false;
stresstestCount = 0;

if (global.globalmaptest > 0)
    instance_destroy();

map = ["Free place for location", "x:y", "zone", "Filter", "roadCollisionGrid", "hasDecor"];
drawIndex = 0;
drawLayer = map[drawIndex];
drawDebug = true;
drawAnalytic = false;
drawAnalyticFull = false;
layerCount = 0;
freePlaceFilter = scr_glmap_createFilter(-3, 0, 0, 0, 0, 0, 0, 2);
depth = -9999;

DrawRoad = function(arg0, arg1)
{
    var globalTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var val = ds_map_find_value(globalTile, "Road");
    var connect = array_get(ds_map_find_value(globalTile, "Road"), UnknownEnum.Value_3);
    
    if (!__is_undefined(connect) && connect != -4)
    {
        for (var l = 0; l < 4; l++)
        {
            var direct = connect[l];
            var txt;
            
            if (!direct)
            {
                draw_set_color(c_red);
                txt = "false";
            }
            else
            {
                draw_set_color(c_green);
                txt = "true";
            }
            
            switch (l)
            {
                case UnknownEnum.Value_0:
                    draw_text_transformed((arg0 * 52) + 26, arg1 * 52, string(txt), 0.5, 0.5, 0);
                    break;
                
                case UnknownEnum.Value_1:
                    draw_text_transformed(arg0 * 52, (arg1 * 52) + 26, string(txt), 0.5, 0.5, 0);
                    break;
                
                case UnknownEnum.Value_2:
                    draw_text_transformed((arg0 * 52) + 52, (arg1 * 52) + 26, string(txt), 0.5, 0.5, 0);
                    break;
                
                case UnknownEnum.Value_3:
                    draw_text_transformed((arg0 * 52) + 26, (arg1 * 52) + 52, string(txt), 0.5, 0.5, 0);
                    break;
            }
        }
    }
    
    draw_set_colour(c_white);
    draw_sprite_ext(s_map_indicator, 0, arg0 * 52, arg1 * 52, 1, 1, 0, make_colour_rgb(255, 500, 500), 0.1);
    draw_sprite_ext(s_map_indicator, 0, arg0 * 52, arg1 * 52, 0.715, 0.715, 45, make_colour_rgb(255, 500, 500), 0.1);
    draw_text_transformed((arg0 * 52) + 26, ((arg1 * 52) + 26) - 5, string(val[UnknownEnum.Value_0]), 0.5, 0.5, 0);
    draw_text_transformed((arg0 * 52) + 26, arg1 * 52, "N:" + string(val[UnknownEnum.Value_1]), 0.35, 0.35, 0);
    draw_text_transformed(arg0 * 52, (arg1 * 52) + 26, "W:" + string(val[UnknownEnum.Value_2]), 0.35, 0.35, 0);
    
    if (mp_grid_get_cell(global.roadCollisionGrid, arg0, arg1) == -1)
        draw_sprite_ext(s_map_indicator, 0, arg0 * 52, arg1 * 52, 1, 1, 0, c_red, 0.2);
};

function DrawWater(arg0, arg1)
{
    var globalTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var val = array_get(ds_map_find_value(globalTile, "Water"), UnknownEnum.Value_0);
    draw_set_colour(c_white);
    
    if (val != "None")
        draw_sprite_ext(s_map_indicator, 0, arg0 * 52, arg1 * 52, 1, 1, 0, make_colour_rgb(255, 500, 500), 0.1);
    
    draw_sprite_ext(s_map_indicator, 0, arg0 * 52, arg1 * 52, 0.715, 0.715, 45, make_colour_rgb(255, 500, 500), 0.1);
    draw_text_transformed((arg0 * 52) + 26, ((arg1 * 52) + 26) - 5, string(val), 0.5, 0.5, 0);
    draw_text_transformed((arg0 * 52) + 26, arg1 * 52, "N:" + string(val), 0.35, 0.35, 0);
    draw_text_transformed(arg0 * 52, (arg1 * 52) + 26, "W:" + string(val), 0.35, 0.35, 0);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
