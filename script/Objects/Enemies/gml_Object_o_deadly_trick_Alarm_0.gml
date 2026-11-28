if (instance_exists(owner) && instance_exists(target))
{
    var xx = owner.x;
    var yy = owner.y;
    var _hp = target.HP;
    scr_skill_call_buff(6069, owner);
    audio_play_sound(snd_trim_the_tendors, 2, 0);
    
    if (!target.Knockback_Immunity && scr_chance_value((100 + (2 * owner.AGL)) - target.Knockback_Resistance))
    {
        with (owner)
        {
            if (object_is_ancestor(other.target.object_index, o_unit))
                scr_change_coordinat(other.target.x, other.target.y);
            
            scr_temp_incr_atr("Bleeding_Chance", 25, 2, id, id);
            scr_temp_incr_atr("CTA", 15, 2, id, id);
        }
        
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit))
                scr_change_coordinat(xx, yy);
        }
        
        with (o_player)
            event_user(5);
    }
    
    with (owner)
    {
        scr_skill_attack("dagger");
        
        if (is_player())
        {
            scr_skill_call_buff(6102);
            scr_skill_call_buff(8012);
            scr_skill_call_buff(1663);
        }
    }
    
    if (instance_exists(target) && instance_exists(owner))
    {
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit))
                scr_setside(other.owner);
        }
        
        with (owner)
            scr_setside(other.target);
    }
}

event_inherited();
