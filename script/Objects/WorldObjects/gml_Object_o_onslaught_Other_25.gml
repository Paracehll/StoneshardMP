if (hit_number == 2)
{
    var _daze = 20 + owner.STR + owner.PRC;
    
    with (owner)
        Daze_Chance += _daze;
}
else
{
    var _knockChance = 40 + (3 * owner.STR);
    
    with (owner)
        Knockback_Chance += _knockChance;
}
