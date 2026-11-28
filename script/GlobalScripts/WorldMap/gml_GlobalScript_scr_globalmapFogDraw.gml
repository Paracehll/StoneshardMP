function scr_globalmapFogDraw(arg0, arg1, arg2, arg3, arg4, arg5 = 1, arg6 = 0, arg7 = 0)
{
    var _worldCell = 52 * arg5;
    
    for (var _i = arg1; _i < arg3; _i++)
    {
        for (var _j = arg2; _j < arg4; _j++)
        {
            var _x = (_i * _worldCell) + arg6;
            var _y = (_j * _worldCell) + arg7;
            draw_sprite_ext(arg0, ds_grid_get(global.globalmapFogTilesGrid, _i, _j), _x, _y, arg5, arg5, 0, c_white, 1);
        }
    }
}
