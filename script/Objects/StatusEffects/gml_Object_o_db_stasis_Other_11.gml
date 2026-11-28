event_inherited();
save_counter += damage;

with (effect_id2)
    spriteIndexEnd = 16347;

with (target)
{
    var _hp = max(1, max_hp * 0.01);
    
    if (HP < _hp)
        HP = _hp;
    
    if (morale_value <= 0)
        morale_value = 1;
}
