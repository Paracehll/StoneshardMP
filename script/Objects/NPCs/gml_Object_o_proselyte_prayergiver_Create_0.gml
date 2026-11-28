scr_enemy_choose_sprite([15379, 13856, 16566]);
event_inherited();
sprite_index = sprite_get_index(sprite_get_name(default_sprite) + choose("_idle01", "_idle02"));
spr = sprite_index;
scr_param("Proselyte Prayergiver");
ds_list_add(sound_animation_list, 209, 207, 317, 428);
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
shadow_spr = 9502;
isIdleAnimation = true;
image_speed = 1;
is_life = false;
set_default_sprite = false;
ds_list_add(lock_turn, 1);
ds_list_add(lock_attack, 1);
scr_create_skill_map("Worship");
scr_create_skill_passive(9145);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 6);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327), x, y, 12);
};
