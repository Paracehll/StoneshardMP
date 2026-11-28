function scr_locationRoomEntityCorpsesSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        sprite_index = sprite_get_index(ds_map_find_value_ext(arg1, "sprite_name", "N/A"), sprite_index);
        image_index = ds_map_find_value_ext(arg1, "image_index", image_index);
        image_xscale = ds_map_find_value_ext(arg1, "image_xscale", image_xscale);
        can_resurrect = ds_map_find_value_ext(arg1, "can_resurrect", can_resurrect);
        timestamp = ds_map_find_value_ext(arg1, "timestamp", timestamp);
        
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
            mobIndex = ds_map_find_value_ext(arg1, "mobIndex", mobIndex);
            can_rot = ds_map_find_value_ext(arg1, "can_rot", can_rot);
            rotten_sprite = sprite_get_index(ds_map_find_value_ext(arg1, "rotten_sprite_name", "N/A"), rotten_sprite);
            blood_spr = sprite_get_index(ds_map_find_value_ext(arg1, "blood_spr", "N/A"), blood_spr);
            blood_ext = ds_map_find_value_ext(arg1, "blood_ext", blood_ext);
            enemy_default_sprite = sprite_get_index(ds_map_find_value_ext(arg1, "enemy_default_sprite_name", "N/A"), enemy_default_sprite);
            enemy_object_index = object_get_index(ds_map_find_value_ext(arg1, "enemy_object_name", "N/A"), enemy_object_index);
            enemy_image_index = ds_map_find_value_ext(arg1, "enemy_image_index", 0);
            ammoCount = ds_map_find_value_ext(arg1, "ammoCount", ammoCount);
            is_shoot = ds_map_find_value_ext(arg1, "is_shoot", is_shoot);
            typeID = ds_map_find_value_ext(arg1, "typeID", typeID);
            Rotten_Meat_Scale = ds_map_find_value_ext(arg1, "Rotten_Meat_Scale", Rotten_Meat_Scale);
            Fried_Meat_Scale = ds_map_find_value_ext(arg1, "Fried_Meat_Scale", Fried_Meat_Scale);
            Pelt_Durability = ds_map_find_value_ext(arg1, "Pelt_Durability", Pelt_Durability);
            hide_type = ds_map_find_value_ext(arg1, "hide_type", hide_type);
            faction_key = ds_map_find_value_ext(arg1, "faction_key", faction_key);
            unitParamName = ds_map_find_value_ext(arg1, "unitParamName", unitParamName);
            inside_particles = object_get_index(ds_map_find_value_ext(arg1, "inside_particles", "N/A"), inside_particles);
            is_quest_corpse = ds_map_find_value_ext(arg1, "is_quest_corpse", is_quest_corpse);
            var _loot_list_meat = ds_map_find_value_ext(arg1, "loot_list_meat", -1);
            var _loot_list_add = ds_map_find_value_ext(arg1, "loot_list_add", -1);
            
            if (_loot_list_meat != -1)
            {
                loot_list_meat = __dsDebuggerListDestroy(loot_list_meat);
                loot_list_meat = ds_list_clone(_loot_list_meat);
            }
            
            if (_loot_list_add != -1)
            {
                loot_list_add = __dsDebuggerListDestroy(loot_list_add);
                loot_list_add = ds_list_clone(_loot_list_add);
            }
        }
        
        event_user(0);
    }
}
