function scr_hit_deformation(arg0, arg1 = -4)
{
    if (!instance_exists(arg0))
        return -4;
    
    var _xx = arg0.x;
    var _yy = arg0.y;
    var hit = 5669;
    var dir = point_direction(x, y, _xx, _yy);
    
    if (object_is_ancestor(object_index, o_unit))
    {
        if (attack_result != "shoot" && attack_result != "throw")
            diss -= unitAttackDiss;
    }
    else
    {
        diss = clamp(diss - 250, -300, 300);
    }
    
    drawdir = dir + 180 + random_range(-20, 20);
    arg0.drawdir = dir;
    arg0.image_angle = random_range(-25, 25);
    arg0.diss = clamp(arg0.diss + 200, -300, 300);
    
    if (DamageType == "Rending_Damage")
        hit = 5664;
    
    if (DamageType == "Piercing_Damage")
        hit = 5671;
    
    if (DamageType == "Blunt_Damage")
        hit = 5670;
    
    if (arg1 != -4)
        hit = arg1;
    
    if (hit == -4)
        return -4;
    
    var _id = -4;
    
    if (scr_actionsLogVisible(arg0))
    {
        var _array = scr_findMaskCenter(arg0);
        _id = instance_create_depth(_array[0], _array[1], 0, hit);
        
        with (_id)
        {
            depth = arg0.depth - 30;
            direction = dir + 90;
            direct = dir;
            
            if (hit == 5671 || hit == 5672 || hit == 5660)
            {
                direction = dir + irandom_range(-2, 2);
            }
            else
            {
                if (_xx > other.x)
                    image_xscale = -1;
                
                if (_yy < other.y)
                    image_yscale = -1;
            }
        }
    }
    
    scr_setside(arg0);
    return _id;
}
