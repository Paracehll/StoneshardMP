function bad_pt_harm()
{
    var dhp = ceil(random_range(0.05 * max_hp, 0.1 * max_hp));
    
    if (argument[0] == 1)
        dhp = ceil(random_range(0.05 * max_hp, 0.1 * max_hp));
    else if (argument[0] == 2)
        dhp = ceil(random_range(0.05 * max_hp, 0.1 * max_hp));
    else
        dhp = ceil(random_range(0.05 * max_hp, 0.1 * max_hp));
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    return math_round(dhp * _duration_coef);
}
