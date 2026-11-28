function scr_dodge_effect_create(arg0, arg1)
{
    if (!global.create_notes)
        return -4;
    
    return instance_create_depth(arg0, arg1, -11015, o_dodge);
}
