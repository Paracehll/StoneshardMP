function scr_add_sign_in_array(arg0)
{
    for (var i = 0; i < array_height_2d(arg0); i++)
    {
        if (abs(arg0[i][0]) < 2)
        {
            arg0[i][1] = "%";
            arg0[i][0] *= 100;
        }
        else
        {
            arg0[i][1] = "";
        }
        
        if (sign(arg0[i][0]) == -1)
            arg0[i][2] = "";
        else
            arg0[i][2] = "+";
    }
    
    return arg0;
}
