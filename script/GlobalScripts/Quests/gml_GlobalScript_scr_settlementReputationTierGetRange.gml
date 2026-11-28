function scr_settlementReputationTierGetRange(arg0)
{
    switch (arg0)
    {
        case "hatred":
            return [0, 999];
        
        case "resentment":
            return [1000, 1999];
        
        case "indifference":
            return [2000, 2999];
        
        case "benevolence":
            return [3000, 3999];
        
        case "amity":
            return [4000, 4999];
        
        case "respect":
            return [5000, 6000];
    }
    
    return [-1, -1];
}
