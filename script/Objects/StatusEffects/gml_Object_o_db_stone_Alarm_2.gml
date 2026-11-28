event_inherited();

if (!is_load)
{
    if (is_crit)
        duration *= max(1, owner.Miracle_Power / 100);
    
    if (instance_exists(target) && instance_exists(owner))
    {
        if (target.id != owner.id)
        {
            with (owner)
                scr_temp_incr_atr("Geomantic_Power", 20, 3, id, id);
        }
    }
}
else
{
    can_deal_damage = true;
}

with (o_db_fire)
{
    if (target == other.target)
        instance_destroy();
}

with (o_db_bleed_parent)
{
    if (target == other.target)
        instance_destroy();
}

with (target)
{
    if (object_index == o_hornets)
        HP = 0;
    
    animation_state = "aIdle";
    scr_disable_lt();
    event_perform(ev_other, ev_animation_end);
    image_speed = 0;
}

event_user(5);
effectID = scr_onUnitEffectCreate(target, 2444, -53);
