event_inherited();

if (skill == "Wicked_Hunt")
{
    wicked_hunt_use_count++;
    
    if (wicked_hunt_use_count < 3)
        scr_set_kd(skill, "KD", 0);
    else
        wicked_hunt_use_count = 0;
}
