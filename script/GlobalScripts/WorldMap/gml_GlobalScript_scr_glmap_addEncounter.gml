function scr_glmap_addEncounter(arg0, arg1, arg2, arg3 = 1, arg4 = 1)
{
    var count = 0;
    
    for (var _y = 0; _y < arg4; _y++)
    {
        for (var _x = 0; _x < arg3; _x++)
        {
            var gridX = (arg0 div 52) + _x;
            var gridY = (arg1 div 52) + _y;
            var newGlobalX = gridX * 52;
            var newGlobalY = gridY * 52;
            var gTile = ds_grid_get(global.terrainGrid, gridX, gridY);
            
            if (variable_struct_exists(arg2, "class"))
                ds_map_set(gTile, "Class", arg2.class);
            
            if (variable_struct_exists(arg2, "_room"))
            {
                var _room;
                
                if (!is_array(arg2._room))
                    _room = array_create(1, arg2._room);
                else
                    _room = arg2._room;
                
                ds_map_set(gTile, "room_type", room_get_name(_room[count]));
            }
            
            var _roadConnector;
            
            if (variable_struct_exists(arg2, "roadConnector"))
            {
                if (!is_array(arg2.roadConnector[0]))
                    _roadConnector = array_create(1, arg2.roadConnector);
                else
                    _roadConnector = arg2.roadConnector;
                
                array_set(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_3, _roadConnector[count]);
                
                for (var i = 0; i <= UnknownEnum.Value_3; i++)
                {
                    if (_roadConnector[count][i])
                        scr_glmap_openConnector(gridX, gridY, i);
                    else
                        scr_glmap_deleteConnector(gridX, gridY, i);
                }
            }
            
            if (variable_struct_exists(arg2, "type") && variable_struct_exists(arg2, "location"))
            {
                if (arg2.location == "DecrepitManor")
                    exit;
                
                if (arg2.type == "Settlement" || arg2.location == "Abbey" || arg2.location == "LootedHomestead" || arg2.location == "AbandonedHomestead" || arg2.location == "RoadsideCemetery" || arg2.location == "PlagueVillage")
                {
                    if (_roadConnector[count][UnknownEnum.Value_2] || _roadConnector[count][UnknownEnum.Value_1] || _roadConnector[count][UnknownEnum.Value_0] || _roadConnector[count][UnknownEnum.Value_3])
                        array_set(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_0, "Road");
                }
                
                ds_map_set(gTile, "Type", arg2.type);
                ds_map_set(gTile, "Location", arg2.location);
            }
            
            if (variable_struct_exists(arg2, "owner") && arg2.owner != "None")
                ds_map_add(gTile, "Owner", arg2.owner);
            
            var imageIndex;
            
            if (variable_struct_exists(arg2, "imageIndex") && variable_struct_exists(arg2, "spriteIndex") && arg2.spriteIndex != -4)
            {
                imageIndex = (arg3 == 1 && arg4 == 1) ? arg2.imageIndex : count;
                scr_glmap_addSprite(newGlobalX, newGlobalY, arg2.spriteIndex, UnknownEnum.Value_8, imageIndex);
            }
            
            if (variable_struct_exists(arg2, "type"))
            {
                if (arg2.type == "Settlement")
                {
                    var indexOffset = (arg3 == 1 && arg4 == 1) ? 1 : round(image_number / 2);
                    scr_glmap_addSprite(newGlobalX, newGlobalY, arg2.spriteIndex, UnknownEnum.Value_9, imageIndex + indexOffset);
                }
                
                if (arg2.type == "Dungeon" && arg2.owner == "None")
                {
                    for (var i = 0; i <= UnknownEnum.Value_3; i++)
                        scr_glmap_deleteConnector(gridX, gridY, i);
                    
                    array_set(ds_map_find_value(gTile, "Road"), UnknownEnum.Value_0, "None");
                }
            }
            
            if (variable_struct_exists(arg2, "subtype"))
                ds_map_set(gTile, "Subtype", arg2.subtype);
            
            if (variable_struct_exists(arg2, "preset") && arg2.preset != -4)
                ds_map_set(gTile, "Preset", room_get_name(arg2.preset));
            
            count++;
            ds_map_set(ds_map_find_value(gTile, "SpawnerSettings"), "AmbushChance", 0);
        }
    }
    
    var obj;
    
    if (variable_struct_exists(arg2, "object"))
    {
        if (global.globalMapInit)
            obj = instance_create_depth(arg0, arg1, 0, arg2.object);
        else
            scr_glmap_addObject(arg0, arg1, arg2.object);
    }
    
    if (variable_struct_exists(arg2, "remoteDungeon"))
        obj.owner = "None";
    
    if (variable_struct_exists(arg2, "type") && arg2.type == "Dungeon")
    {
        with (obj)
        {
            tier = arg2.tier;
            owner = arg2.owner;
            mobTier = arg2.mobTier;
            su = arg2.su;
            event_user(1);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_8 = 8,
    Value_9
}
