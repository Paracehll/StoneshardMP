function scr_globalmapBatchDrawGrid(arg0, arg1, arg2, arg3, arg4, arg5 = 16777215, arg6 = 1, arg7 = 0, arg8 = 0, arg9 = 0, arg10 = 1)
{
    for (var _i = arg1; _i < arg3; _i++)
    {
        for (var _j = arg2; _j < arg4; _j++)
        {
            var _spritesArray = ds_grid_get(arg0, _i, _j);
            
            if (_spritesArray != -4)
            {
                var _spritesArrayLength = array_length(_spritesArray);
                
                for (var _k = 0; _k < _spritesArrayLength; _k += 6)
                    draw_sprite_ext(_spritesArray[_k], _spritesArray[_k + 1] + arg9, (_spritesArray[_k + 2] * arg6) + arg7, (_spritesArray[_k + 3] * arg6) + arg8, _spritesArray[_k + 4] * arg6, _spritesArray[_k + 5] * arg6, 0, arg5, arg10);
            }
        }
    }
}
