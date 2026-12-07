event_inherited();

if (is_open && save_counter)
{
    save_counter = 0;
    
    if (scr_is_ammo_exist() || scr_crossbow_is_armed())
        scr_effect_create(6091, 1);
}
