event_inherited();

with (owner)
{
    if (faction_key == "Undead" || faction_key == "Vampire")
        other.name = ds_map_find_value_ext(global.skill_name_text, "dark_vision", "dark_vision");
}
