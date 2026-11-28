event_inherited();

with (owner)
{
    if (!is_player())
        scr_skill_category_change_KD_enemy(id, -3);
}

instance_destroy();
