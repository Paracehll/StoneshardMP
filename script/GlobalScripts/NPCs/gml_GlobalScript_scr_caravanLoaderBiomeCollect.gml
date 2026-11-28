function scr_caravanLoaderBiomeCollect()
{
    var _timer = get_timer();
    var _biomeObjectIndexesArray = [813, 6994, 7508, 7541, 7123, 7655, 7883, 5409, 4100, 3800, 1817];
    var _biomeObjectIndexesArrayLength = array_length(_biomeObjectIndexesArray);
    var _biomeInstancesList = biomeInstancesList;
    var _borderLeft = caravanX;
    var _borderTop = caravanY;
    var _borderRight = caravanX + caravanWidth;
    var _borderBottom = caravanY + caravanHeight;
    
    for (var _i = 0; _i < _biomeObjectIndexesArrayLength; _i++)
    {
        with (_biomeObjectIndexesArray[_i])
        {
            if (point_in_rectangle(x, y, _borderLeft, _borderTop, _borderRight, _borderBottom))
                ds_list_add(_biomeInstancesList, id);
        }
    }
    
    global.biomeTimer += (get_timer() - _timer);
}
