var dir = point_direction(x, y, other.x, other.y);
other.diss = 200;
other.drawdir = dir;

if (scr_chance_value(100 - other.EVS))
{
    target = other.id;
    owner = 3879;
    
    if (instance_exists(owner))
        name = ds_map_find_value_ext(global.skill_name_text, skill, skill);
    
    is_crit = false;
    scr_skill_damage();
    scr_skill_create_impact(other.x, other.y, 12096);
}
else
{
    scr_dodge_effect_create(other.x - 17, other.y);
}

audio_play_sound(choose(snd_prologue_statue_shot), 3, 0);
instance_destroy();
