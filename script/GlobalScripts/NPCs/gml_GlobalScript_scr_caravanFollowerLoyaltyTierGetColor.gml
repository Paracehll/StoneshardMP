function scr_caravanFollowerLoyaltyTierGetColor(arg0)
{
    switch (arg0)
    {
        case "indifference":
            return make_color_rgb(164, 114, 66);
        
        case "sympathy":
            return make_color_rgb(136, 129, 59);
        
        case "cordiality":
            return make_color_rgb(113, 140, 54);
        
        case "friendship":
            return make_color_rgb(99, 138, 51);
        
        case "devotion":
            return make_color_rgb(99, 138, 51);
    }
    
    return 16777215;
}
