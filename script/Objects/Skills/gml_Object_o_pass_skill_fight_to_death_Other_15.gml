event_inherited();

if (!instance_exists(owner))
    exit;

if (is_enemy_skill || scr_is_weapon_type_any_hand("2hsword"))
{
    if (attack_result != "miss")
    {
        if (previous_target != target)
        {
            previous_target = target;
            var _buff = scr_instance_exists_in_list(6180, owner.buffs);
            
            if (!_buff)
            {
                scr_effect_create(6180, 5, owner, owner);
            }
            else
            {
                with (_buff)
                    instance_destroy();
            }
        }
        else
        {
            scr_effect_update(6180, owner, 5, 3);
        }
    }
}
else if (!is_enemy_skill)
{
    with (scr_instance_exists_in_list(6180, owner.buffs))
        instance_destroy();
}
