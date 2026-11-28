scr_enemy_create(1155, 1082, 3904, false);
scr_enemy_create(1047, 1108, 3893, false);
scr_enemy_create(1104, 1159, 3909, false);
var _leader = scr_enemy_create(1025, 1135, 3923, false);

with (_leader)
{
    loot_script = function()
    {
        var range = random_range(26, 70);
        
        with (scr_weapon_loot(choose("Footman Sword", "Guard Blade", "Guild Blade", "Brigand Blade"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
        
        scr_loot(choose(4363), x, y, 6);
        scr_loot(choose(4362), x, y, 3);
        
        if (scr_chance_value(15, 1))
            scr_loot(choose(4452, 4451, 4446, 4447, 4218, 4129, 4473, 4224, 4156, 4162), x, y, 100);
        
        with (scr_loot(choose(4260), x, y, 100))
            scr_container_add_gold(10 + irandom(25));
    };
}

with (_leader)
{
    avatar = 7172;
    scr_dialogue_start("npc_sergeant_hammer_ambush");
    scr_camera_set_target(id);
    scr_setside(5376);
}

instance_destroy();

enum UnknownEnum
{
    Value_1 = 1
}
