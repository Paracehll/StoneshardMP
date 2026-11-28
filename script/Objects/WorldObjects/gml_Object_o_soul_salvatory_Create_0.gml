event_inherited();
scr_param("Soul Well");
image_index = 0;
image_speed = 1;
scr_set_hl();
is_life = false;
shadow_spr = 9502;
isIdleAnimation = true;
blood_ext = false;
blood_emit = false;
blood_counter = 0;
light = scr_light_constructor(x, y - 8, 0, 5290, 4294308287, 0.7);

with (light)
    lumFrame = 2;

scr_create_skill_passive(3285);
soulAnimation = -4;
snd = -4;
ds_map_replace(data, "is_quest_item", true);
__dsDebuggerListClear(impact_sound);
__dsDebuggerListClear(blood_sound);
ds_list_add(impact_sound, 1382, 1383, 1384, 1385);
death_sound = 1696;
callerId = "soul_salvatory_" + string(x) + "_" + string(y);
