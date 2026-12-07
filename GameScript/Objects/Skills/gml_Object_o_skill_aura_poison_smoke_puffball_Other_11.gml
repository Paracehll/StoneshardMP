event_inherited();

if (is_activate && duration)
{
    with (target)
    {
        if (scr_chance_value(80 - Stun_Resistance))
        {
            var _effect = choose(5930, 5917);
            var _duration = 4;
            
            if (_effect == 5917)
                _duration = 2;
            
            scr_effect_create(_effect, _duration, id, id);
        }
    }
}
