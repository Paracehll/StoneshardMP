function scr_settlementSituationsGet(arg0)
{
    switch (arg0)
    {
        case "Osbrook":
        case "Mannshire":
        case "Denbrie":
            return ["fair", "bloom", "rut", "competition", "pilgrimage", "reinforcements"];
        
        case "RottenWillow":
            return ["fleaMarket", "bloom", "rut", "competition", "occultConsilium", "gathering"];
        
        default:
            return [];
    }
}
