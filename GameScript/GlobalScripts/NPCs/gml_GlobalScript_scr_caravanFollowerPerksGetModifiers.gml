function scr_caravanFollowerPerksGetModifiers(arg0)
{
    switch (arg0)
    {
        case "Terrain_Knowledge":
            return ["caravanRange", 20];
        
        case "Familiar_Roads":
            return ["caravanSpeed", 10];
        
        case "Safe_Routes":
            return ["caravanTradeRange", 2, "ambushChance", -25];
        
        case "Extra_Supplies":
            return ["followerStockSize", 25];
        
        case "Forced_March":
            return ["caravanDispatchTime", -75];
        
        case "Proper_Logistics":
            return ["caravanTravelPrice", -10];
    }
    
    return [];
}
