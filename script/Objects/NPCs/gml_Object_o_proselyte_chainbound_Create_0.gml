event_inherited();
scr_param("Proselyte Chainbound");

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
change_mob = false;
scr_unit_astar_type_data_set(astar_grid_path_chainbound, global.astar_type_unit_data_chainbound);
ds_list_add(sound_animation_list, 2566);
scr_create_skill_map("Series_of_Strikes");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Swipe");
scr_create_skill_map("Dash");
scr_create_skill_passive(3988);
scr_create_skill_passive(9145);
scr_create_skill_passive(6194);

loot_script = function()
{
    var range = random_range(20, 60);
    
    with (scr_weapon_loot(choose("Chain"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, choose("Ring", "Amulet")), x, y, 6);
};

enum UnknownEnum
{
    Value_1 = 1
}
