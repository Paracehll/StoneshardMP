function scr_bounty_get_chance()
{
    return clamp(argument[0] * gml_Script_scr_bounty_get_difficulty_multiplier(), 0, 1);
}
