event_inherited();

if (owner.object_index != o_harpy)
{
    sprite_index = s_skills_rapid_flight_cherub;
    name = ds_map_find_value_ext(global.skill_name_text, "Rapid_Flight_Cherub", name);
    desc = ds_map_find_value_ext(global.skill_desc, "Rapid_Flight_Cherub", desc);
}
