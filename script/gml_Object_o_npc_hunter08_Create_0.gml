event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "H1", "H1");
target = -4;
name = ds_list_find_value(global.npc_constant_name, 157);
town = "RottenWillow";
town_faction = "RottenWillow";
show_faction = false;
dialog_id = "hunterRW";
scr_create_skill_map("Sweep");
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_passive(6573, UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_passive(494, UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_map("Net_Throw");
scr_create_skill_map("Nail_Down", UnknownEnum.Value_2);
scr_create_skill_passive(6624, UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 20, choose(1, 2));

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
