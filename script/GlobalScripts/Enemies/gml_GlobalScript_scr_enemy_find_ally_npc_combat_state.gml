function scr_enemy_find_ally_npc_combat_state()
{
    var _target = -4;
    
    with (o_unit)
    {
        if (faction_key == other.faction_key && state == "npc combat")
        {
            var _dist = scr_tile_distance(id, other.id);
            
            if ((other.visible && _dist <= other.VSN) || _dist <= 3)
            {
                if (id != other.id && !scr_bresenhams_line_check_instance(x, y, other.x, other.y, 4064))
                {
                    _target = id;
                    break;
                }
            }
        }
    }
    
    return _target;
}
