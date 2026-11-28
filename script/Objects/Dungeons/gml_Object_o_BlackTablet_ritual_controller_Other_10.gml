var _max_waves = max_waves;
var _wave = scr_globaltile_get("blacktablet_spawn_wave");
var _priest = instance_find(o_npc_priest_RC, 0);
var _priest_target_priority_value = 50;

if (_wave < 1)
    _wave = 1;
else
    _wave++;

scr_globaltile_set("blacktablet_spawn_wave", _wave);
time_frozen_until = scr_timeGetTimestamp() + 80;

if (scr_npc_lines_black_tablet_is_ritual_failed())
{
    print_i("Ritual failure");
    instance_destroy();
    exit;
}

if (_wave > _max_waves)
{
    with (o_NPC)
        scr_states_off(false);
    
    scr_quest_set_progress("BlackTablet", "BlackTablet_ThirdWave", 1);
    scr_quest_set_progress("BlackTablet", "BlackTablet_CompleteRitual", 0);
    var _success = false;
    
    if (instance_exists(o_player))
    {
        with (o_npc_undertaker_RC)
        {
            if (state != "KO" && is_visible())
            {
                scr_dialogue_start("crossroad_gravedigger_wave_final_clear");
                _success = true;
            }
        }
    }
    
    if (!_success)
        scr_cutscene_black_tablet_ritual_end();
    
    instance_destroy();
    exit;
}
else
{
    scr_globaltile_set("blacktablet_spawn_wave_turn", 0);
    print_i("Start wave", _wave);
}

random_set_seed((global.seed + (_wave * 149)) & 2147483647);
var _spawn_area_count = instance_number(o_BlackTablet_ghoul_spawn_area);
var _spawn_area_index = (global.seed + (_wave * 43)) % _spawn_area_count;
var _spawn_wave_index = (global.seed + (_wave * 127)) % _max_waves;
var _spawn_area_instance = instance_find(o_BlackTablet_ghoul_spawn_area, _spawn_area_index);
var _spawn_pool = [];

switch (_spawn_wave_index)
{
    case 0:
        _spawn_pool = [3887, 3887, 3887, 3887];
        break;
    
    case 1:
        _spawn_pool = [3886, 3886, 3887, 3887];
        break;
    
    case 2:
        _spawn_pool = [3886, 3886, 3887, 3887];
        break;
    
    default:
        print_w(_wave);
}

with (_spawn_area_instance)
    print_i("side:", side);

while (array_length(_spawn_pool) != 0)
{
    var _object = array_pop(_spawn_pool);
    
    with (_spawn_area_instance)
    {
        repeat (100)
        {
            var _px = irandom_range(bbox_left, bbox_right) div 26;
            var _py = irandom_range(bbox_top, bbox_bottom) div 26;
            
            if ((!global.fog || scr_isInFog(_px * 26, _py * 26)) && astar_get_cell(o_controller.newgrid, _px, _py) != -1)
            {
                with (scr_enemy_create(_px * 26, _py * 26, _object))
                {
                    scr_enemy_target_priority_add(_priest, _priest_target_priority_value);
                    scr_stateNPCCombatAbs(true);
                    target = _priest;
                }
                
                break;
            }
        }
    }
}

randomize();

if (instance_exists(o_player))
    event_user(1);
