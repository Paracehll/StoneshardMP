event_inherited();

if (is_open && instance_exists(owner))
{
    if (!save_counter)
    {
        if (is_player(owner))
        {
            scr_skill_change_KD(2647, -100);
        }
        else
        {
            with (owner)
                scr_skill_change_KD_enemy("Mana_Crystal", -100);
        }
        
        scr_effect_create(3479, -1, owner, owner);
        save_counter = 10;
    }
}
