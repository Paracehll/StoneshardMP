function scr_blood_emit(arg0, arg1, arg2, arg3)
{
    if (!visible)
        return -4;
    
    if (variable_instance_exists(id, "blood_counter") && blood_counter == 0)
        return -4;
    
    if (object_is_ancestor(object_index, o_NPC))
    {
        if (state == "KO")
            return -4;
    }
    
    var k = 1;
    var _offsetArray = scr_findMaskCenter(id);
    
    repeat (arg0 * k)
    {
        var dir = random(arg3);
        var inst = instance_create_depth(_offsetArray[0] + irandom_range(3, -3), _offsetArray[1] + irandom_range(3, -3), 0, inside_particles);
        
        with (inst)
        {
            direction = arg2 + random_range(-7, 7) + dir;
            speed = (arg1 / 2) + random(arg1 / 2);
        }
        
        with (inst)
        {
            var direct = arg2 > 90 && arg2 < 270;
            direction = (direct * 90) + 40 + random_range(-10, 10);
            rotation_x = sign(vspeed);
        }
    }
}
