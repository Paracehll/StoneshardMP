function scr_caravanFollowersDataCompatibility()
{
    var _caravanFollowerListSize = ds_list_size(global.caravanFollowersList);
    
    for (var _i = 0; _i < _caravanFollowerListSize; _i++)
    {
        var _followerDataMap = ds_list_find_value(global.caravanFollowersList, _i);
        var _followerKey = ds_map_find_value_ext(_followerDataMap, "npc_key", "N/A");
        var _nameIndex = ds_map_find_value_ext(_followerDataMap, "name_index", -1);
        var _occupationKey = ds_map_find_value_ext(_followerDataMap, "occupation_key", "N/A");
        var _avatarName = ds_map_find_value_ext(_followerDataMap, "avatar_name", "N/A");
        
        switch (_followerKey)
        {
            case "o_npc_darrel_caravan":
                if (_nameIndex == -1)
                    ds_map_set(_followerDataMap, "name_index", 84);
                
                if (_occupationKey == "N/A")
                    ds_map_set(_followerDataMap, "occupation_key", "darrel");
                
                if (_avatarName == "N/A")
                    ds_map_set(_followerDataMap, "avatar_name", sprite_get_name(s_npc_DarrelBrynngq_P));
                
                break;
            
            case "o_npc_alda_caravan":
                if (_nameIndex == -1)
                    ds_map_set(_followerDataMap, "name_index", 119);
                
                if (_occupationKey == "N/A")
                    ds_map_set(_followerDataMap, "occupation_key", "huntress");
                
                if (_avatarName == "N/A")
                    ds_map_set(_followerDataMap, "avatar_name", sprite_get_name(s_npc_Alda_P));
                
                break;
            
            case "o_npc_leif_caravan":
                if (_nameIndex == -1)
                    ds_map_set(_followerDataMap, "name_index", 118);
                
                if (_occupationKey == "N/A")
                    ds_map_set(_followerDataMap, "occupation_key", "intendant");
                
                if (_avatarName == "N/A")
                    ds_map_set(_followerDataMap, "avatar_name", sprite_get_name(s_npc_Leif_P));
                
                break;
        }
    }
}
