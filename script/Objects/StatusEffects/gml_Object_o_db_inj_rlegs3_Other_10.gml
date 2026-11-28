event_inherited();

if (scr_chance_value(10) && turn_left == 0)
{
    if (instance_exists(target) && !target.Knockback_Immunity)
        scr_effect_create(5922, 2, target, owner);
    
    turn_left++;
}

if (turn_left > 0)
    turn_left--;
