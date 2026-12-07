function scr_settlementSituationGetType(arg0)
{
    switch (arg0)
    {
        case "fair":
        case "fleaMarket":
        case "bloom":
        case "rut":
            return "positive";
        
        case "competition":
        case "pilgrimage":
        case "occultConsilium":
        case "reinforcements":
        case "gathering":
            return "neutral";
        
        case "dangerousRoads":
        case "pest":
        case "nightmares":
            return "negative";
        
        case "delayedSupplies":
        case "disruptedLogistics":
        case "shortage":
            return "economic";
    }
    
    return "N/A";
}
