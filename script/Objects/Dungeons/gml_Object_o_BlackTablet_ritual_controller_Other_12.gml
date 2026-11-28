if (!is_activate || !instance_exists(o_player) || scr_is_cutscene())
    exit;

event_perform(ev_alarm, 0);
var _zombie_spawn_delay_turns = 3;
var _wave_turn = max(1, scr_globaltile_get("blacktablet_spawn_wave_turn"));
scr_globaltile_set("blacktablet_spawn_wave_turn", _wave_turn + 1);

if (!scr_npc_lines_black_tablet_is_enemy_present())
{
    var _can = false;
    
    with (o_player)
    {
        if (scr_tile_distance(id, 3274) > 7)
        {
            if (!other.wave_start_delay_active)
            {
                other.wave_start_delay_active = true;
                other.wave_start_delay_turns = 20;
            }
            
            _can = other.wave_start_delay_turns <= 0;
        }
        else
        {
            _can = true;
        }
    }
    
    if (_can)
    {
        wave_start_delay_turns = 0;
        wave_start_delay_active = false;
        event_user(0);
    }
}

if (scr_globaltile_get("blacktablet_spawn_wave") == max_waves && !instance_exists(o_dialogue) && scr_globaltile_get("blacktablet_spawn_wave_turn") >= _zombie_spawn_delay_turns)
{
    if (!scr_globaltile_get("blacktablet_zombies_spawned"))
    {
        event_user(3);
        scr_globaltile_set("blacktablet_zombies_spawned", true);
    }
}

var _object_index = 3883;

repeat (2)
{
    with (_object_index)
    {
        if (morale_value < 100)
        {
            morale_value += 25;
            
            if (morale_value > 100)
                morale_value = 100;
        }
        
        if (_object_index == 3863 && !scr_is_cutscene())
        {
            if (sprite_index == s_RC_zombieSoldierMace_spawn || sprite_index == s_RC_zombieSoldierAxe_spawn || sprite_index == s_RC_zombieSoldierHalberd_spawn)
                scr_enemy_stop_animation();
        }
        
        if (!instance_exists(target) && instance_exists(o_npc_priest_RC))
        {
            target = instance_find(o_npc_priest_RC, 0);
            scr_enemy_priority_path_target(target.x, target.y);
            scr_stateNPCCombatAbs(true);
        }
    }
    
    _object_index = 3863;
}

with (o_BlackTablet_ghoul_grimms_bark_zone)
{
    if (turns > 0)
        turns--;
}

if (wave_start_delay_turns > 0)
    wave_start_delay_turns--;

var _priest = instance_find(o_npc_priest_RC, 0);

if (instance_exists(_priest))
{
    var _left = _priest.x - 52;
    var _right = _priest.x + 52;
    var _top = _priest.y - 26;
    var _bottom = _priest.y + 26;
    
    with (o_enemy)
    {
        if (faction_key == "Undead" && point_in_rectangle(x, y, _left, _top, _right, _bottom))
        {
            var _buff = scr_instance_exists_in_list(5941, buffs);
            
            if (!instance_exists(_buff))
                scr_effect_create(5941, 10, id, id);
            else
                _buff.duration = 10;
        }
    }
}

event_user(4);
