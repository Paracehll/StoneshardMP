function scr_bs_tf()
{
    var txt = scr_bs_t(argument[0]);
    
    for (var i = 1; i < argument_count; i++)
        txt = string_replace_all(txt, "{" + string(i - 1) + "}", string(argument[i]));
    
    return txt;
}
