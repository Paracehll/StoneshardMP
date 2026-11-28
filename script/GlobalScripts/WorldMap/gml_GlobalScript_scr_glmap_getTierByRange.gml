function scr_glmap_getTierByRange(arg0)
{
    var tier = 1;
    
    if (arg0.Max > 5)
        tier = 2;
    
    if (arg0.Max > 10)
        tier = 3;
    
    if (arg0.Max > 15)
        tier = 4;
    
    return tier;
}
