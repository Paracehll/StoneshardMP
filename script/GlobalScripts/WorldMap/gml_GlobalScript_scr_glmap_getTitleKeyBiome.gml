function scr_glmap_getTitleKeyBiome(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _tileBiome = scr_globaltile_get("Biome", arg0, arg1, "N/A");
    var _titleKey = "N/A";
    
    switch (_tileBiome)
    {
        case "Pine":
        case "Middle":
        case "Steppe":
            if (scr_globaltile_get("ShoreDirection", arg0, arg1, "N/A") != "N/A")
                _titleKey = "Shore";
            else if (scr_glmap_hasForest(arg0, arg1))
                _titleKey = (_tileBiome == "Pine") ? "ForestPine" : "Forest";
            else
                _titleKey = (_tileBiome == "Steppe") ? "Steppe" : "Field";
            
            break;
        
        case "Mount":
        case "Sea":
            _titleKey = _tileBiome;
            break;
    }
    
    return _titleKey;
}
