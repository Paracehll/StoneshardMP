with (o_vampire_archont)
    alarm[0] = -1;

var _liveStatueExists = false;

with (o_statueofsacrifice)
{
    if (HP > 0)
        _liveStatueExists = true;
}

if (instance_exists(o_vampire_archont))
{
    if (_liveStatueExists)
    {
        with (100292)
        {
            scr_dialogue_start("prologue_archont_2", 
            {
                npc_Archont: id
            });
            scr_camera_set_target(id);
        }
    }
    else
    {
        with (o_player)
        {
            scr_dialogue_start("prologue_archont_3", 
            {
                npc_Archont: 100292
            });
        }
    }
}

scr_audio_play_at(1905);
