scr_enemy_poly_cell_clear();
event_inherited();

if (is_full_destroy)
{
    scr_psy_change("MoraleSituational", 50, "manticore_death");
    scr_globaltile_set("isClear", true);
}

scr_perkTriggerCall(UnknownEnum.Value_6, id);

with (instance_create_depth(x, y, -y + 18, manticoreDeathType))
{
    name = other.name;
    image_xscale = other.image_xscale;
}

audio_sound_gain(snd_boss3_combat_loop, 0, 3000);

with (instance_create_depth(x, y, 0, o_audio_stopper))
    snd = 218;

destroy_instances();
scr_characterStatsUpdateAdd("killsBosses", 1);

enum UnknownEnum
{
    Value_6 = 6
}
