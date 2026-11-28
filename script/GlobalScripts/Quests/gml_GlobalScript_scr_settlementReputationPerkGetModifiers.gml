function scr_settlementReputationPerkGetModifiers(arg0)
{
    switch (arg0)
    {
        case "worseStocks1":
            return ["Stock_Size", -0.25];
        
        case "worseStocks2":
            return ["Equipment_Tier", -1, "Stock_Size", -0.5];
        
        case "raisedPrices1":
            return ["Trade_Favorability", -0.1];
        
        case "raisedPrices2":
            return ["Trade_Favorability", -0.25];
        
        case "favorablePrices1":
            return ["Trade_Favorability", 0.05];
        
        case "favorablePrices2":
            return ["Trade_Favorability", 0.1];
        
        case "favorablePrices3":
            return ["Trade_Favorability", 0.15];
        
        case "betterStocks1":
            return ["Equipment_Tier", 1, "Stock_Size", 0.1];
        
        case "betterStocks2":
            return ["Equipment_Tier", 2, "Stock_Size", 0.2];
        
        case "betterStocks3":
            return ["Equipment_Tier", 3, "Stock_Size", 0.3];
    }
    
    return [];
}
