function scr_actionsLogGetName(arg0, arg1 = "N/A", arg2 = -1, arg3 = "N/A", arg4 = true)
{
    with (arg0)
    {
        if (arg2 == -1)
            arg2 = object_index;
        
        if (object_is(arg2, 3804))
        {
            arg1 = scr_actionsLogGetNameUnit(arg0, arg1, arg2, arg3, arg4);
            break;
        }
        
        if (object_is(arg2, 5899))
        {
            arg1 = scr_actionsLogGetNameModifier(arg0, arg1, arg2, arg3, arg4);
            break;
        }
        
        if (object_is(arg2, 4100) || object_is(arg2, 8074))
        {
            arg1 = scr_actionsLogGetNameItem(arg0, arg1, arg2, arg3, arg4);
            break;
        }
        
        if (object_is(arg2, 6199) || object_is(arg2, 6423))
        {
            arg1 = scr_actionsLogGetNameSkill(arg0, arg1, arg2, arg3, arg4);
            break;
        }
        
        arg1 = scr_actionsLogGetNameVariable(arg0, arg1, arg2, arg3, arg4);
    }
    
    return arg1;
}
