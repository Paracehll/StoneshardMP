function scr_glmap_addDungeon(arg0, arg1, arg2 = 0)
{
    function GetCoord(arg0, arg1, arg2)
    {
        var rndCoord = undefined;
        
        while (__is_undefined(rndCoord))
        {
            var locationCoord = scr_glmap_getLocation(arg0);
            var _x = locationCoord.x;
            var _y = locationCoord.y;
            
            if (arg0 == "Mannshire")
                _y -= 2;
            
            rndCoord = scr_glmap_getRandomPosition(_x, _y, arg1, arg2, 2, 3);
            arg1++;
        }
        
        var glTile = ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y);
        glBiome = ds_map_find_value(glTile, "Biome");
        return rndCoord;
    }
    
    var _imageIndex = -4;
    var filter = scr_glmap_createFilter(-3, 0, 2, 0, 0, 1, 0);
    
    if (arg0 != "Brynn" && (arg1 == "Bastion" || arg1 == "Catacombs"))
        filter = scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 2, 0, 0, 1, 0);
    
    if (arg0 == "Brynn" && (arg1 == "Bastion" || arg1 == "Catacombs"))
        filter = scr_glmap_createFilter([["Steppe", -3]], 0, 2, 0, 0, 1, 0);
    
    if (arg0 == "Mannshire" && arg1 == "Catacombs")
        filter = scr_glmap_createFilter([["Steppe", -3]], 0, 2, 0, 0, 1, 0);
    
    if (arg0 == "Mannshire" && arg1 == "Crypt")
        filter = scr_glmap_createFilter([["Steppe", -3]], 0, 2, 0, 0, 1, 0);
    
    var dungeonStruct;
    
    switch (arg1)
    {
        case "Bastion":
            switch (arg0)
            {
                case "Osbrook":
                    dungeonStruct = Bastion03;
                    break;
                
                case "Mannshire":
                    dungeonStruct = Bastion02;
                    break;
                
                case "Brynn":
                    dungeonStruct = Bastion04;
                    break;
            }
            
            break;
        
        case "Crypt":
            switch (arg0)
            {
                case "Osbrook":
                    dungeonStruct = Crypt03;
                    break;
                
                case "Mannshire":
                    dungeonStruct = Crypt02;
                    break;
                
                case "Brynn":
                    dungeonStruct = Crypt01;
                    break;
            }
            
            break;
        
        case "Catacombs":
            switch (arg0)
            {
                case "Osbrook":
                    dungeonStruct = Catacombs01;
                    break;
                
                case "Mannshire":
                    dungeonStruct = Catacombs04;
                    break;
                
                case "Brynn":
                    dungeonStruct = Catacombs03;
                    break;
            }
            
            break;
    }
    
    var rndCoord = GetCoord(arg0, arg2, filter);
    var dungeonBiom;
    
    switch (glBiome)
    {
        case "Steppe":
            dungeonBiom = UnknownEnum.Value_2;
            break;
        
        case "Pine":
            dungeonBiom = UnknownEnum.Value_1;
            break;
        
        case "Middle":
            dungeonBiom = UnknownEnum.Value_0;
            break;
    }
    
    dungeonStruct[dungeonBiom].owner = arg0;
    scr_glmap_addEncounter(rndCoord.x * 52, rndCoord.y * 52, dungeonStruct[dungeonBiom]);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
