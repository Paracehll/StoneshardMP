event_inherited();

if (save_counter >= 3)
{
    save_counter++;
    
    if (save_counter == 5)
    {
        with (owner)
        {
            scr_npc_change_animation(3023);
            is_life = true;
            scr_audio_play_at(choose(539, 107, 181));
            audio_stop_sound(idle_sound);
        }
        
        for (var i = -1; i <= 1; i += 1)
        {
            for (var j = -1; j <= 1; j += 1)
            {
                if (i == 0 && j == 0)
                    continue;
                
                var _xx = owner.x + (26 * j);
                var _yy = owner.y + (26 * i);
                
                with (instance_create_depth(_xx, _yy, 0, o_flesh_explosion_impact))
                {
                    owner = other.owner;
                    name = other.name;
                    create_blood_pudle = true;
                    Caustic_Damage = (9 * owner.HP) / 100;
                    Unholy_Damage = (13 * owner.HP) / 100;
                    death_sprite = owner.deathSprite;
                }
            }
        }
    }
}
