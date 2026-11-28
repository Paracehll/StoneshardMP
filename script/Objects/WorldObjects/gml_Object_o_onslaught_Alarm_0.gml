var is_end = false;

if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6068, owner);
    var _xx = target.x;
    var _yy = target.y;
    var _stun_debuff = owner.AGL;
    
    with (target)
        scr_temp_effect_update(other.object_index, id, "Stun_Resistance", -_stun_debuff, 3);
    
    var hit;
    
    with (owner)
    {
        scr_skill_hit();
        hit = scr_skill_attack("mace");
    }
    
    if (instance_exists(target))
    {
        if (!target.is_take_knockback)
        {
            if (is_player(owner))
            {
                scr_skill_change_KD(6452, -3);
            }
            else
            {
                with (owner)
                    scr_skill_change_KD_enemy("Onslaught", -3);
            }
            
            is_end = true;
        }
        else if (hit)
        {
            if ((target.x != _xx || target.y != _yy) && target.HP > 0)
            {
                xx = _xx;
                yy = _yy;
                alarm[1] = 8;
            }
            else
            {
                is_end = true;
            }
        }
        else
        {
            is_end = true;
        }
    }
    else
    {
        is_end = true;
    }
}
else
{
    is_end = true;
}

if (is_end)
    event_inherited();
