var _count = clamp(turnsPassed - 40, 0, 200);

if (_count)
{
    with (o_unit)
    {
        repeat (_count)
        {
            scr_states_duration_dec(id, false);
            scr_states_duration_dec(id, true);
        }
    }
    
    with (c_tile_mark)
    {
        repeat (_count)
            event_user(0);
    }
}

var _absoluteDifference = absoluteDifference;

with (o_unit)
{
    scr_selfcell_swap(0);
    scr_stateExitFromRewind(_absoluteDifference);
}

instance_destroy();
global.Upspeed = false;
room_speed = 40;
audio_group_set_gain(4, global.gain_sfx, 0);
scr_unit_push_from_tile(x, y);
scr_createPlayer();
var _sleepAmbushSeed = scr_globaltile_get("sleepAmbushSeed");

if (_sleepAmbushSeed != -4)
{
    scr_globaltile_delete("sleepAmbushSeed");
    
    with (o_biome_controller)
    {
        random_set_seed(_sleepAmbushSeed);
        event_perform(ev_alarm, 3);
        randomize();
    }
}

with (o_NPC)
    alarm[7] = 2;
