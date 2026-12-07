event_inherited();

if (!is_attack)
{
    if (scr_tile_distance_min(owner, target) == 1)
    {
        scr_two_hands_attack(target, true);
        
        with (c_hit_parent)
            visible = false;
        
        with (owner)
            scr_skill_hit(1204);
        
        is_attack = true;
    }
}
