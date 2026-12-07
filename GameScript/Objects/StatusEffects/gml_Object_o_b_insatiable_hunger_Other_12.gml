event_inherited();

if (attack_result != "miss")
{
    scr_temp_incr_atr("Lifesteal", 3, 9, target, target);
    scr_temp_incr_atr("Healing_Received", 3, 9, target, target);
    scr_temp_incr_atr("Bleeding_Chance", 3, 9, target, target);
    
    with (owner)
    {
        if (scr_enemy_vision_check(other.target))
        {
            scr_temp_incr_atr("Lifesteal", 3, 9, id, id);
            scr_temp_incr_atr("Healing_Received", 3, 9, id, id);
            scr_temp_incr_atr("Bleeding_Chance", 3, 9, id, id);
        }
    }
}
