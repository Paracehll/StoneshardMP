function scr_consum_spices_add(arg0, arg1 = "", arg2 = 0, arg3 = 0)
{
    if (arg1 == "")
    {
        switch (arg0)
        {
            case 2038:
                scr_consum_char_add("Spoiling_Duration", 100, arg3);
                break;
            
            case 4491:
                scr_consum_char_add("Immunity", 10, arg3);
                break;
            
            case 6467:
                scr_consum_char_add("Sanity", 10, arg3);
                break;
            
            case 5612:
                scr_consum_char_add("Morale", 10, arg3);
                break;
            
            case 1107:
                scr_consum_char_add("Food_Effects_Duration", 100, arg3);
                break;
            
            case 3454:
                scr_consum_char_add("Hunger_Resistance", 30, arg3);
                break;
        }
    }
    else
    {
        scr_consum_char_add(arg1, arg2, arg3);
    }
    
    return arg3 + 1;
}
