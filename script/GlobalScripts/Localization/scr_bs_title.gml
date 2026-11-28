function scr_bs_title(arg0)
{
    var src = string_lower(string(arg0));
    var out = "";
    var up = true;
    var len = string_length(src);
    
    for (var i = 1; i <= len; i++)
    {
        var ch = string_char_at(src, i);
        
        if (up)
            out += string_upper(ch);
        else
            out += ch;
        
        up = ch == " " || ch == "-" || ch == "(";
    }
    
    return out;
}
