var _fogTilesArray = scr_globalmapFogUpdate(targetGridX, targetGridY);
var _fogTilesArrayLength = array_length(_fogTilesArray);

if (_fogTilesArrayLength > 0)
{
    for (var _i = 0; _i < _fogTilesArrayLength; _i += 2)
    {
        var _fogGridX = _fogTilesArray[_i];
        var _fogGridY = _fogTilesArray[_i + 1];
        var _mark = scr_glmap_getMark(_fogGridX, _fogGridY);
        
        if (_mark != -1 && scr_globalmapMarkFind(1592, _mark, _fogGridX, _fogGridY) == -4)
        {
            with (scr_globalmapMarkCreate(1592, _mark, 0, _fogGridX, _fogGridY, 26, 26))
            {
                depth = o_globalmap.depth - 6;
                event_user(0);
            }
        }
        
        scr_globalmapRedraw(9538, _fogGridX, _fogGridX, _fogGridY, _fogGridY);
        array_push(discoveredTilesArray, _fogGridX, _fogGridY);
    }
}
