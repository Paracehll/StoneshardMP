function scr_settlementSituationGetModifiers(arg0)
{
    switch (arg0)
    {
        case "fair":
            return ["Alcohol_SP_Mod", -0.15, "Food_SP_Mod", -0.15, "Trade_Favorability", 0.1, "Stock_Size", 0.2];
        
        case "fleaMarket":
            return ["Valuable_BP_Mod", 0.1, "Trade_Favorability", 0.1, "Stock_Size", 0.3];
        
        case "bloom":
            return ["Medicine_SP_Mod", -0.2, "Herb_BP_Mod", 0.4, "Grow_Spawn", 50];
        
        case "rut":
            return ["Area_Wilderness", 50, "Spawn_Units", 2];
        
        case "competition":
            return ["Contract_Availability", -1, "Contract_Deadline", -33, "Contract_Reputation_Gain", 35, "Alcohol_SP_Mod", 0.3, "Alcohol_BP_Mod", 0.2, "Medicine_SP_Mod", 0.3, "Medicine_BP_Mod", 0.2];
        
        case "pilgrimage":
            return ["Contract_Reputation_Gain_Crypt", 25, "Contract_Reputation_Gain_Catacombs", 25, "Food_SP_Mod", 0.3, "Food_BP_Mod", 0.2, "Medicine_SP_Mod", 0.3, "Medicine_BP_Mod", 0.2];
        
        case "occultConsilium":
            return ["Contract_Reputation_Gain_Crypt", 33, "Contract_Reputation_Gain_Catacombs", 33, "Food_SP_Mod", 0.2, "Ingredient_BP_Mod", 0.6];
        
        case "reinforcements":
            return ["Area_Wilderness", -50, "Ambush_Chance", -100, "Alcohol_SP_Mod", 0.3, "Alcohol_BP_Mod", 0.2, "Food_SP_Mod", 0.3, "Food_BP_Mod", 0.2];
        
        case "gathering":
            return ["Area_Wilderness", -50, "Ambush_Chance", -100, "Alcohol_SP_Mod", 0.5, "Alcohol_BP_Mod", 0.3, "Food_SP_Mod", 0.5, "Food_BP_Mod", 0.3];
        
        case "dangerousRoads":
            return ["Contract_Reputation_Gain_Bastion", 50, "Trade_Favorability", -0.05, "Stock_Size", -0.25, "Commodity_SP_Mod", 0.1, "Ambush_Chance", 25, "Area_Wilderness", 33];
        
        case "pest":
            return ["Contract_Reputation_Gain_Catacombs", 50, "Medicine_SP_Mod", 0.4, "Medicine_BP_Mod", 0.2];
        
        case "nightmares":
            return ["Contract_Reputation_Gain_Crypt", 50, "Alcohol_SP_Mod", 0.4, "Alcohol_BP_Mod", 0.2];
        
        case "delayedSupplies":
            return ["Trade_Favorability", -0.05, "Gold_Amount", -10, "Settlement_Restock", 25, "Repair_Prices", 0.1, "Commodity_BP_Mod", 0.1];
        
        case "disruptedLogistics":
            return ["Trade_Favorability", -0.1, "Stock_Size", -0.2, "Gold_Amount", -20, "Settlement_Restock", 50, "Repair_Prices", 0.15, "Commodity_BP_Mod", 0.2];
        
        case "shortage":
            return ["Trade_Favorability", -0.15, "Stock_Size", -0.5, "Gold_Amount", -30, "Settlement_Restock", 75, "Repair_Prices", 0.25, "Commodity_BP_Mod", 0.3];
    }
    
    return [];
}
