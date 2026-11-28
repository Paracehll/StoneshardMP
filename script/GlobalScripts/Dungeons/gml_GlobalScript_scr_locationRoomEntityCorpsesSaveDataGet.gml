function scr_locationRoomEntityCorpsesSaveDataGet(arg0 = id)
{
    var _corpseDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_corpseDataMap, "sprite_name", sprite_get_name(sprite_index));
        ds_map_add(_corpseDataMap, "image_index", image_index);
        ds_map_add(_corpseDataMap, "image_xscale", image_xscale);
        ds_map_add(_corpseDataMap, "can_resurrect", can_resurrect);
        ds_map_add(_corpseDataMap, "timestamp", timestamp);
        
        if (roomEntityType != "static")
        {
            ds_map_add(_corpseDataMap, "x", x);
            ds_map_add(_corpseDataMap, "y", y);
            ds_map_add(_corpseDataMap, "mobIndex", mobIndex);
            ds_map_add(_corpseDataMap, "object_name", object_get_name(object_index));
            ds_map_add(_corpseDataMap, "can_rot", can_rot);
            ds_map_add(_corpseDataMap, "rotten_sprite_name", sprite_get_name(rotten_sprite));
            ds_map_add(_corpseDataMap, "blood_spr", sprite_get_name(blood_spr));
            ds_map_add(_corpseDataMap, "blood_ext", blood_ext);
            ds_map_add(_corpseDataMap, "enemy_default_sprite_name", sprite_get_name(enemy_default_sprite));
            ds_map_add(_corpseDataMap, "enemy_object_name", object_get_name(enemy_object_index));
            ds_map_add(_corpseDataMap, "enemy_image_index", enemy_image_index);
            ds_map_add(_corpseDataMap, "ammoCount", ammoCount);
            ds_map_add(_corpseDataMap, "is_shoot", is_shoot);
            ds_map_add(_corpseDataMap, "typeID", typeID);
            ds_map_add(_corpseDataMap, "Rotten_Meat_Scale", Rotten_Meat_Scale);
            ds_map_add(_corpseDataMap, "Fried_Meat_Scale", Fried_Meat_Scale);
            ds_map_add(_corpseDataMap, "Pelt_Durability", Pelt_Durability);
            ds_map_add(_corpseDataMap, "hide_type", hide_type);
            ds_map_add(_corpseDataMap, "faction_key", faction_key);
            ds_map_add(_corpseDataMap, "unitParamName", unitParamName);
            ds_map_add(_corpseDataMap, "inside_particles", object_get_name(inside_particles));
            ds_map_add(_corpseDataMap, "is_quest_corpse", is_quest_corpse);
            ds_map_add_list(_corpseDataMap, "loot_list_meat", ds_list_clone(loot_list_meat));
            ds_map_add_list(_corpseDataMap, "loot_list_add", ds_list_clone(loot_list_add));
        }
    }
    
    return _corpseDataMap;
}
