if (alarm[1])
    exit;

scr_allturn();

with (o_player)
{
    var dir = point_direction(x, y, other.x, other.y);
    drawdir = dir + 180;
    diss = -90;
}

alarm[1] = 10;

with (scr_guiAnimation(2045))
{
    position_update = false;
    x += random_range(6.5, -6.5);
    y += random_range(13, -13);
    depth_update = false;
    depth = other.depth;
    scr_audio_play_at(choose(1721, 1722, 1723), 780);
}

var _shovelID = scr_player_equipped_get(5240);

if (_shovelID == -4)
{
    if (scr_chance_value(33))
    {
        scr_injuryChange(5376, "rhand", irandom_range(-1, -3));
        scr_injuryChange(5376, "lhand", irandom_range(-1, -3));
    }
    
    if (scr_chance_value(33))
    {
        var _hand = choose("rhand", "lhand");
        scr_injuryChange(5376, _hand, irandom_range(-1, -3));
    }
    
    scr_psy_change("MoraleSituational", -0.6, "hand_digging");
    scr_actionsLog("dig", [scr_actionsLogGetName(5376)]);
    scr_random_speech("player_dig_hands", 100);
}
else
{
    scr_actionsLog("digShovel", [scr_actionsLogGetName(5376)]);
    
    with (_shovelID)
    {
        if (scr_inv_atr("Duration") > 1)
            scr_duration_decrese_simple(1, id);
        else
            scr_item_destroy();
    }
}

HP -= (irandom_range(5, 15) + ((_shovelID != -4) ? 35 : 0));

if (HP <= 0)
{
    scr_actionsLog("digFinish", [scr_actionsLogGetName(5376)]);
    
    if (stats_change)
    {
        scr_psy_change("SanitySituational", -2, "interactive_grave");
        scr_random_speech("player_grave_dig", 100);
        scr_characterStatsUpdateAdd("gravesDug", 1);
        achivmentTombRaider("TombRaiderGraves");
    }
    
    event_user(2);
}

if (HP < (max_hp * 0.8) && scr_isSafeLocation())
{
    var _owner = scr_glmap_getOwnerLocation();
    var _spottedByTheGuards = false;
    var _guardDistance = infinity;
    var _guardInstance = -4;
    
    with (o_npc_guard)
    {
        if (!is_player_enemy && visible && scr_enemy_vision_check(5376))
        {
            with (o_player)
            {
                var _distance = scr_tile_distance_xy(x, y, other.x, other.y);
                
                if (_distance < _guardDistance)
                {
                    _guardDistance = _distance;
                    _guardInstance = other.id;
                }
            }
            
            _spottedByTheGuards = true;
        }
    }
    
    if (!__is_undefined(_owner) && _spottedByTheGuards)
    {
        if (room == r_TrollTowerMid_After && scr_globaltile_get("jail") == -4)
        {
            var _mannshire = scr_glmap_getLocation("Mannshire");
            scr_globaltile_set("jail", scr_globaltile_get("jail", _mannshire.x, _mannshire.y));
            scr_globaltile_set("Owner", "Mannshire");
        }
        
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 1, -100, 100, "gravedigging");
        
        with (_guardInstance)
            scr_dialogue_start("npc_guard_crime");
    }
}
