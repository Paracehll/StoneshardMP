scr_enemy_choose_sprite([15959, 10796, 11217]);
shadow_spr_shift = [0, 1];
event_inherited();
scr_param("Proselyte Liturgist");

with (scr_onUnitEffectCreate(id, 1648, -1, 0, 0, true, true))
{
    spriteIndexDraw = false;
    spriteIndexStart = other.sprite_index;
    spriteIndexLoop = other.sprite_index;
    spriteIndexEnd = other.sprite_index;
    scr_onUnitEffectStateUpdate(id, 1, true);
}

ds_list_add(sound_animation_list, 2398);
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
isIdleAnimation = true;
image_speed = 1;
scr_create_skill_map("Sickening_Vapours");
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Power_Kick");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(8277);

loot_script = function()
{
    if (default_sprite == 15959)
    {
        var range = random_range(20, 60);
        
        with (scr_weapon_loot(choose("Long Flail", "Woodsman Heavy Flail"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    
    if (default_sprite == 10796)
        scr_loot(1292, x, y, 100);
    
    if (default_sprite == 11217)
    {
        var range = random_range(20, 60);
        
        with (scr_weapon_loot(choose("Militia Flail", "Recruit Flail"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327), x, y, 9);
};
