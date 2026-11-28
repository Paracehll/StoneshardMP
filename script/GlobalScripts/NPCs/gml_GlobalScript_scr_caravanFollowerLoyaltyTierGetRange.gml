function scr_caravanFollowerLoyaltyTierGetRange(arg0)
{
    switch (arg0)
    {
        case "indifference":
            return [0, 24];
        
        case "sympathy":
            return [25, 49];
        
        case "cordiality":
            return [50, 74];
        
        case "friendship":
            return [75, 99];
        
        case "devotion":
            return [100, 100];
    }
}
