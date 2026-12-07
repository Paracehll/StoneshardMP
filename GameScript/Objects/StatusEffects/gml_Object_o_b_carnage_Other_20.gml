event_inherited();

if (scr_is_weapon_type_any_hand(weapon) || !is_player(target))
{
    attack_count++;
    
    if (attack_count == 3)
    {
        attack_count = 0;
        
        with (target)
            Daze_Chance += 100;
        
        with (owner)
            scr_guiAnimation_ext(x, y, 423, 1, 1);
    }
}

if (global.hitcount == 1)
    image_index = attack_count + 1;
else
    image_index = 0;
