function scr_enemy_flee_unmark()
{
    if (is_o_NPC_ancestor)
        exit;
    
    var _id = id;
    var _faction = faction_key;
    
    with (o_unit)
    {
        if (id == _id || faction_key == _faction || is_dummy_ancestor)
            continue;
        
        if (scr_tile_distance(id, other.id) <= 10)
            scr_enemy_unit_return_around(id, 2);
    }
}
