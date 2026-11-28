function scr_bounty_enemydestroy()
{
    if (!is_full_destroy)
        exit;
    
    if (!instance_exists(o_player))
        exit;
    
    var _is_player_attacker = is_player(last_attacker);
    
    if (!_is_player_attacker)
    {
        if (instance_is(last_attacker, 5293) && is_player(last_attacker.owner))
            _is_player_attacker = true;
    }
    
    var _player_did_something = scr_tile_distance(id, 5376) <= 20 && (ds_map_find_value(Received_Damage_Priority, string(o_player.id)) || _is_player_attacker);
    
    if (!_player_did_something)
        exit;
    
    if (asset_get_index("scr_bounty_hunt_reward") != -1)
        script_execute(asset_get_index("scr_bounty_hunt_reward"), id);
}
