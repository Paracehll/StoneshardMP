event_inherited();

if (scr_is_weapon_type_any_hand(weapon) || !is_player(target))
{
    with (target)
    {
        if (!force_attack)
            scr_guiAnimation_ext(x, y, 963, 1, 1, 1, 16777215, 0);
    }
    
    attack_count++;
    
    if (attack_count == 3)
    {
        attack_count = 0;
        
        with (target)
            Knockback_Chance += 100;
    }
}

if (global.hitcount == 1)
    image_index = attack_count + 1;
else
    image_index = 0;
