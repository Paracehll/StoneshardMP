event_inherited();

with (owner)
{
    if (scr_enemy_vision_check(other.target))
        scr_effect_create(1975, -1, id, id);
}
