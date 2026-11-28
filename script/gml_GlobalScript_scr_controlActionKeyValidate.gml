function scr_controlActionKeyValidate(arg0)
{
    switch (arg0)
    {
        case 160:
        case 161:
            arg0 = 16;
            break;
        
        case 162:
        case 163:
            arg0 = 17;
            break;
        
        case 164:
        case 165:
            arg0 = 18;
            break;
    }
    
    return arg0;
}
