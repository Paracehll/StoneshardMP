fillSurfaceMobs = true;
var _biome = scr_globaltile_get("Biome");
var _forest = scr_globaltile_get("Forest");

switch (_biome)
{
    case "Middle":
        if (_forest)
            instance_create_depth(x, y, 0, o_forestGenerationController);
        else
            instance_create_depth(x, y, 0, o_fieldGenerationController);
        
        break;
    
    case "Pine":
        if (_forest)
            instance_create_depth(x, y, 0, o_pineforestGenerationController);
        else
            instance_create_depth(x, y, 0, o_pinefieldGenerationController);
        
        break;
    
    case "Steppe":
        instance_create_depth(x, y, 0, o_prairieGenerationController);
        break;
    
    case "Tundra":
        if (_forest)
            instance_create_depth(x, y, 0, o_tundraforestGenerationController);
        else
            instance_create_depth(x, y, 0, o_tundrafieldGenerationController);
        
        break;
    
    default:
        instance_create_depth(x, y, 0, o_forestGenerationController);
        break;
}

alarm[0] = 1;
