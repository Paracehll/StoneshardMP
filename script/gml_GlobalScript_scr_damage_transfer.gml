function scr_damage_transfer()
{
    for (var i = 1; i < argument_count; i += 2)
        variable_instance_set(argument[0], argument[i], argument[i + 1]);
}
