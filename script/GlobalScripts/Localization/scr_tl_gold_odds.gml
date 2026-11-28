function scr_tl_gold_odds(arg0, arg1, arg2)
{
    var lo = arg0;
    var hi = arg1;
    var mult = arg2;
    
    if (hi < lo)
        return "";
    
    var count = (hi - lo) + 1;
    var total = 0;
    
    if (count <= 2000)
    {
        for (var n = lo; n <= hi; n++)
            total += math_round(n * mult);
    }
    else
    {
        total = count * math_round(((lo + hi) / 2) * mult);
    }
    
    return scr_tl_tf("gold_odds", math_round(lo * mult), math_round(hi * mult), round(total / count));
}
