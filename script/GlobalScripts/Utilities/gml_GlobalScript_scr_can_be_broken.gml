function scr_can_be_broken(arg0)
{
    with (arg0)
        return variable_instance_exists(id, "Damage_Received") && !__is_undefined(Damage_Received) && variable_instance_exists(id, "can_broke") && can_broke;
    
    return false;
}
