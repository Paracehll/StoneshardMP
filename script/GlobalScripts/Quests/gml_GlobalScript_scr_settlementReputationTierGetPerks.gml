function scr_settlementReputationTierGetPerks(arg0, arg1)
{
    switch (arg0)
    {
        case "Osbrook":
            switch (arg1)
            {
                case "hatred":
                    return ["raisedPrices2", "worseStocks1"];
                
                case "resentment":
                    return ["raisedPrices1"];
                
                case "indifference":
                    return ["commonCause"];
                
                case "benevolence":
                    return ["commonCause", "betterStocks1", "advances"];
                
                case "amity":
                    return ["commonCause", "favorablePrices1", "advances", "betterStocks1"];
                
                case "respect":
                    return ["commonCause", "favorablePrices2", "advances", "betterStocks1", "specialtyGoods"];
            }
            
            break;
        
        case "Mannshire":
            switch (arg1)
            {
                case "hatred":
                    return ["raisedPrices2", "worseStocks1"];
                
                case "resentment":
                    return ["raisedPrices1"];
                
                case "indifference":
                    return ["commonCause"];
                
                case "benevolence":
                    return ["commonCause", "favorablePrices1", "advances"];
                
                case "amity":
                    return ["commonCause", "favorablePrices2", "betterStocks1", "advances", "specialQuest"];
                
                case "respect":
                    return ["commonCause", "favorablePrices2", "betterStocks1", "advances", "specialQuest", "specialtyGoods"];
            }
            
            break;
        
        case "RottenWillow":
            switch (arg1)
            {
                case "hatred":
                    return ["raisedPrices2", "worseStocks2"];
                
                case "resentment":
                    return ["raisedPrices1", "worseStocks1"];
                
                case "indifference":
                    return ["underworldConnections1"];
                
                case "benevolence":
                    return ["underworldConnections1", "favorablePrices1", "betterStocks1", "advances"];
                
                case "amity":
                    return ["underworldConnections2", "favorablePrices1", "betterStocks2", "advances", "specialQuest"];
                
                case "respect":
                    return ["underworldConnections2", "favorablePrices2", "betterStocks2", "advances", "specialQuest", "specialtyGoods"];
            }
            
            break;
        
        case "Denbrie":
            switch (arg1)
            {
                case "hatred":
                    return ["raisedPrices2", "worseStocks1"];
                
                case "resentment":
                    return ["raisedPrices1"];
                
                case "indifference":
                    return ["magistrateForefront", "commonCause"];
                
                case "benevolence":
                    return ["magistrateForefront", "commonCause", "favorablePrices1", "advances"];
                
                case "amity":
                    return ["magistrateForefront", "commonCause", "favorablePrices1", "advances", "betterStocks1"];
                
                case "respect":
                    return ["magistrateForefront", "commonCause", "favorablePrices2", "advances", "betterStocks1", "specialtyGoods"];
            }
            
            break;
        
        case "Brynn":
            switch (arg1)
            {
                case "hatred":
                    return ["magistrateCapital", "raisedPrices2", "worseStocks2"];
                
                case "resentment":
                    return ["magistrateCapital", "raisedPrices1", "worseStocks1"];
                
                case "indifference":
                    return ["magistrateCapital"];
                
                case "benevolence":
                    return ["magistrateCapital", "cityOfOpportunities", "betterStocks1"];
                
                case "amity":
                    return ["magistrateCapital", "cityOfOpportunities", "betterStocks2", "favorablePrices1"];
                
                case "respect":
                    return ["magistrateCapital", "cityOfOpportunities", "betterStocks3", "favorablePrices1", "specialtyGoods"];
            }
            
            break;
    }
    
    return [];
}
