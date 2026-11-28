function scr_settlementReputationTierGetColor(arg0)
{
    switch (arg0)
    {
        case "hatred":
            return make_color_rgb(156, 69, 56);
        
        case "resentment":
            return make_color_rgb(165, 90, 61);
        
        case "indifference":
            return make_color_rgb(164, 114, 66);
        
        case "benevolence":
            return make_color_rgb(136, 129, 59);
        
        case "amity":
            return make_color_rgb(113, 140, 54);
        
        case "respect":
            return make_color_rgb(99, 138, 51);
    }
    
    return 16777215;
}
