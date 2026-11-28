event_inherited();
highsign = -4;
is_lock = false;
is_visisble_lock = false;

if (object_index != o_bastonfoodbarrels)
{
    if (object_index != o_smallcupboard2)
    {
        if (is_random_index)
            image_index = irandom(image_number - 1);
    }
}

image_speed = 0;
alarm[0] = 2;
particles = array_create(0);
name = ds_list_find_value(global.inv_text, 8);
HP = 50;
max_hp = HP;
alarm[3] = 1;
death_sound = -4;
highsign = -4;
loot_script = scr_loot_from_tables;
loot_script_key = "";
loot_script_tier = 0;
loot_list = __dsDebuggerListCreate();
scr_set_hl();
scr_spriteTransformInit();

if (scr_globaltile_get("reputation") != -4)
    hasOwner = true;
else
    hasOwner = false;

try
{
    room_type = __asset_get_index(scr_globaltile_get("room_type"));
}
catch (_error)
{
    room_type = -4;
}

open_skill = 6396;
isQuest = false;
is_tomb = false;
placelist = [0, 0];
scr_cursorInteractionSpriteContainer(true);
