event_inherited();

if (place_meeting(x, y, o_snake_trap))
    instance_destroy();

depth = -y + 18;
dmg = 10;
debuff_chance = 90;
debuff_duration = 12;
disarm_chance = 50;
name = ds_list_find_value(global.inv_text, 26);
is_spawner = true;
