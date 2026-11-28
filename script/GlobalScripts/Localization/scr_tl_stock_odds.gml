function scr_tl_stock_odds(arg0)
{
    var odds = arg0;
    
    if (!is_array(odds) || array_length(odds) < 7)
        return "";
    
    var lo = odds[0];
    var hi = odds[1];
    var options = max(1, odds[2]);
    var fMin = odds[3];
    var fMax = odds[4];
    var steps = (fMax > fMin) ? 21 : 1;
    var amounts = (hi - lo) + 1;
    
    if (amounts <= 0)
        return "";
    
    var chances = ds_map_create();
    var top = 0;
    
    for (var n = lo; n <= hi; n++)
    {
        for (var st = 0; st < steps; st++)
        {
            var factor = (steps == 1) ? fMin : (fMin + (((fMax - fMin) * st) / (steps - 1)));
            var qty = max(0, math_round(factor * n));
            ds_map_replace(chances, qty, ds_map_find_value_ext(chances, qty, 0) + (1 / (amounts * steps * options)));
            top = max(top, qty);
        }
    }
    
    if (options > 1)
        ds_map_replace(chances, 0, ds_map_find_value_ext(chances, 0, 0) + (1 - (1 / options)));
    
    var text = "";
    
    for (var q = 0; q <= top; q++)
    {
        if (!ds_map_exists(chances, q))
            continue;
        
        text += (((text == "") ? "" : "   ") + string(q) + ": " + string(round(ds_map_find_value(chances, q) * 100)) + "%");
    }
    
    ds_map_destroy(chances);
    return text;
}
