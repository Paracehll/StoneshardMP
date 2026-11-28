event_inherited();
name = ds_list_find_value(global.npc_constant_name, 4);
name_index = 1;
scr_set_hl();
id_name = "mannshire_elder";
avatar = 7130;
contract = -4;
town = "Mannshire";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "H1", "H1", "H2");
myfloor = "S1";
village_index = 2;
idle_state = false;
work_sound_1 = __dsDebuggerListCreate();
ds_list_add(work_sound_1, 769, 770, 771);
spr_work = 7126;

do_elder_work = function()
{
    if (is_life)
    {
        scr_npc_animation_sound(work_sound_1);
        scr_npc_change_animation(spr_work);
    }
    
    depth_add = 0;
    idle_state = true;
};

do_elder_work1 = function()
{
    scr_npc_change_animation_idle(choose(7125, 7123));
    idle_state = false;
};

time_period_morning = do_elder_work;
time_period_day = do_elder_work1;
ai_script = scr_enemy_choose_state;
rumors = true;
dialog_id = "mannshire_elder";
