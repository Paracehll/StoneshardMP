function scr_charReplaceUnicode(arg0, arg1 = false)
{
    if (arg1)
    {
        if (arg0 >= 97 && arg0 <= 122)
            arg0 -= 32;
        else if (arg0 >= 1072 && arg0 <= 1103)
            arg0 -= 32;
        else if (arg0 == 1105)
            arg0 = 1025;
        else if (arg0 == 261)
            arg0 = 260;
        else if (arg0 == 263)
            arg0 = 262;
        else if (arg0 == 281)
            arg0 = 280;
        else if (arg0 == 322)
            arg0 = 321;
        else if (arg0 == 324)
            arg0 = 323;
        else if (arg0 == 243)
            arg0 = 211;
        else if (arg0 == 347)
            arg0 = 346;
        else if (arg0 == 378)
            arg0 = 377;
        else if (arg0 == 380)
            arg0 = 379;
        else if (arg0 == 228)
            arg0 = 196;
        else if (arg0 == 246)
            arg0 = 214;
        else if (arg0 == 252)
            arg0 = 220;
        else if (arg0 == 223)
            arg0 = 7838;
        else if (arg0 == 231)
            arg0 = 199;
        else if (arg0 == 287)
            arg0 = 296;
        else if (arg0 == 246)
            arg0 = 214;
        else if (arg0 == 351)
            arg0 = 350;
        else if (arg0 == 252)
            arg0 = 220;
        
        if (global.language == 10)
        {
            if (arg0 == 305)
                arg0 = 73;
            else if (arg0 == 73)
                arg0 = 304;
        }
    }
    else
    {
        if (arg0 >= 65 && arg0 <= 90)
            arg0 += 32;
        else if (arg0 >= 1040 && arg0 <= 1071)
            arg0 += 32;
        else if (arg0 == 1025)
            arg0 = 1105;
        else if (arg0 == 260)
            arg0 = 261;
        else if (arg0 == 262)
            arg0 = 261;
        else if (arg0 == 280)
            arg0 = 281;
        else if (arg0 == 321)
            arg0 = 322;
        else if (arg0 == 323)
            arg0 = 324;
        else if (arg0 == 211)
            arg0 = 243;
        else if (arg0 == 346)
            arg0 = 347;
        else if (arg0 == 377)
            arg0 = 378;
        else if (arg0 == 379)
            arg0 = 380;
        else if (arg0 == 196)
            arg0 = 228;
        else if (arg0 == 214)
            arg0 = 246;
        else if (arg0 == 220)
            arg0 = 252;
        else if (arg0 == 7838)
            arg0 = 223;
        else if (arg0 == 199)
            arg0 = 231;
        else if (arg0 == 296)
            arg0 = 287;
        else if (arg0 == 214)
            arg0 = 246;
        else if (arg0 == 350)
            arg0 = 351;
        else if (arg0 == 220)
            arg0 = 252;
        
        if (global.language == 10)
        {
            if (arg0 == 304)
                arg0 = 105;
            else if (arg0 == 105)
                arg0 = 305;
        }
    }
    
    return arg0;
}
