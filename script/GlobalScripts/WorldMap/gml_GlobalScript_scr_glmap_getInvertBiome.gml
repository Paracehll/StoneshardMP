function scr_glmap_getInvertBiome(arg0)
{
    var invertBiome = "Middle";
    
    switch (arg0)
    {
        case "Middle":
        case "Pine":
            invertBiome = "Steppe";
            break;
        
        case "Steppe":
            invertBiome = "Middle";
            break;
    }
    
    return invertBiome;
}
