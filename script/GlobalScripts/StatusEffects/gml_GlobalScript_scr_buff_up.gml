function scr_buff_up()
{
    var inst = scr_instance_in_list(argument[0], target.buffs);
    
    if (inst[0] != 0)
    {
        if (inst[0] >= argument[2])
        {
            var mass = inst[1];
            
            for (i = 0; i < array_length(mass); i++)
            {
                with (mass[i])
                    instance_destroy();
            }
            
            if (argument_count > 3)
                scr_effect_create(argument[1], argument[3], target, owner);
            else
                scr_effect_create(argument[1], 1, target, owner);
            
            return true;
        }
    }
    
    return false;
}
