event_inherited();

if (instance_exists(target) && is_open)
{
    if (scr_instance_exists_in_list(8768, target.buffs))
    {
        if (is_player(owner))
            scr_skill_category_change_KD(5843, 3);
        else
            scr_skill_category_change_KD_enemy(owner, -3, "electromancy");
    }
}
