event_inherited();
id_name = "mannshire_drunkard";
work_KD = 0;
target = -4;
town = "Mannshire";
name = ds_list_find_value(global.npc_constant_name, 22);
occupation = "drunkard";
scr_buying_loot_category("alcohol");
idle_state = false;
scr_npc_gold_init(1, 50);
spr_work = sprite_index;
animation_CD = 0;
working_array = array_create(0);
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");
voice_tag = "npc_drunkard";
avatar = 7581;
point = 0;
ds_map_add(questions_close_map, "aboutmannshire", true);
work_spr = 7577;

do_point_move = function()
{
    if (array_length(working_array) > 0)
    {
        if (scr_tile_distance(id, target) == 0)
        {
            if (scr_npc_change_animation(work_spr))
                scr_audio_play_at(2113, 130);
        }
        else
        {
            scr_turn_npc(target.x, target.y);
        }
    }
};

time_period_morning = do_point_move;
time_period_day = do_point_move;
time_period_evening = do_point_move;
ai_script = scr_enemy_choose_state;
rumors = false;
chat = false;
