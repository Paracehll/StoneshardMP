if (instance_exists(owner) && instance_exists(target) && attack_count < 3)
{
    var _target = target;
    
    with (owner)
    {
        scr_hit_deformation(_target, 5660);
        scr_skill_hit(choose(16002, 1813, 15575));
        scr_skill_attack();
    }
    
    attack_count++;
    
    with (_target)
    {
        var _wound = scr_instance_exists_in_list(5964);
        var _bleed = scr_instance_exists_in_list(6043);
        var _magical_debuff = scr_instance_exists_in_list(5904);
        var _physical_debuff = scr_instance_exists_in_list(5903);
        
        if (_wound || _bleed || _magical_debuff || _physical_debuff)
            other.alarm[0] = 6;
    }
    
    if (!alarm[0])
        event_inherited();
}
else
{
    event_inherited();
}
