var _debuff_count = 0;

with (target)
{
    if (object_is_ancestor(object_index, o_unit))
    {
        Body_Part_target = scr_choose_body_part("head");
        _debuff_count = scr_instance_in_list(5902, buffs, false);
        scr_guiAnimation_ext(x, y, 14364);
        scr_audio_play_at(158);
    }
}

if (instance_exists(owner))
{
    Unholy_Damage = 6 + (3 * _debuff_count);
    Psionic_Damage = 6;
}

scr_skill_damage();

with (owner)
    scr_temp_incr_atr("Magic_Power", 6, -4, id, id);

instance_destroy();
