function scr_enemy_ally_corpse_is_visible()
{
    var _is_alarm = false;
    
    with (o_corpse)
    {
        if (faction_key == other.faction_key && scr_tile_distance(id, other.id) <= other.VSN && is_player(last_attacker))
        {
            _is_alarm = true;
            break;
        }
    }
    
    return _is_alarm;
}
