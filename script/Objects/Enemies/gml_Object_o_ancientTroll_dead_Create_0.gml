event_inherited();
scr_steam_achivment("Don't_Feed_The_Troll");
grid_x = x;
grid_y = y;
can_resurrect = true;

if (room != r_test)
    scr_animation_blocker_create();

depth = -y + 18;
culling = 2;
ds_list_add(loot_list_add, "o_loot_tusks_troll", 100);
placelist = [0, 0, 1, 0, 2, 0];
placelist_scale = -1;
