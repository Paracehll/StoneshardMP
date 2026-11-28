with (npc)
{
    other.avatar = avatar;
    other.name = name;
    other.occupation = ds_map_find_value_ext(global.npc_info, occupation, "N/A");
    
    if (show_town)
    {
        other.town = ds_map_find_value_ext(global.location_titles, town, town);
        
        if (show_faction)
            other.faction = ds_map_find_value_ext(global.enemy_faction, faction_key, faction_key);
    }
}
