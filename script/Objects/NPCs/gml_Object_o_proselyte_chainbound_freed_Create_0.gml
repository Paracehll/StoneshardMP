event_inherited();
scr_param("Proselyte Unchained");

with (scr_onUnitEffectCreate(id, 1648, -1, 0, 0, true, true))
{
    spriteIndexDraw = false;
    spriteIndexStart = other.sprite_index;
    spriteIndexLoop = other.sprite_index;
    spriteIndexEnd = other.sprite_index;
    scr_onUnitEffectStateUpdate(id, 1, true);
}

isIdleAnimation = true;
image_speed = 1;
shadow_spr_shift = [0, 2];
scr_unit_astar_type_data_set(astar_grid_path_chainbound, global.astar_type_unit_data_chainbound);
scr_light_grid_set(x div 26, y div 26, 0);
ds_list_add(sound_animation_list, 2566);
scr_create_skill_map("Flame_Wave");
scr_create_skill_map("Series_of_Strikes");
scr_create_skill_map("Swipe");
scr_create_skill_map("Dash");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(1454);
scr_create_skill_passive(2921);
scr_create_skill_passive(6560);
scr_create_skill_passive(9145);
scr_create_skill_passive(6194);
