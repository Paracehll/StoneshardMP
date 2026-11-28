event_inherited();

if (instance_exists(owner))
{
    if (owner.is_deal_damage && owner.shoot_attack)
    {
        with (attacker_target)
        {
            var _exist = false;
            
            with (scr_instance_exists_in_list(5910))
            {
                stage++;
                _exist = true;
                event_user(5);
            }
            
            if (!_exist)
            {
                scr_effect_create(5910, 15, id, other.owner);
                
                with (other.id)
                {
                    stage++;
                    event_user(5);
                }
            }
        }
    }
}
