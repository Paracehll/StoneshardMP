event_inherited();

if (save_counter && instance_exists(owner))
{
    save_counter--;
    
    if (save_counter == 1)
    {
        with (owner)
        {
            scr_npc_change_animation(deathSprite);
            is_life = true;
            audio_stop_sound(idle_sound);
            scr_audio_play_at(choose(1773, 1774, 1775));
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
                    sprite_index = owner.deathSprite;
                    name = other.name;
                    xx = _xx;
                    yy = _yy;
                    Caustic_Damage = math_round((18 * owner.max_hp) / 100);
                    Unholy_Damage = math_round((9 * owner.max_hp) / 100);
                }
            }
        }
    }
}
