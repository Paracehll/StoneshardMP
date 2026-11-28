owner = 3879;

if (!instance_exists(owner))
    exit;

name = ds_map_find_value_ext(global.skill_name_text, skill, skill);
Unholy_Damage = 13;
Caustic_Damage = 13;
Bodypart_Target = choose("rlegs", "legs");
event_inherited();
