function tmc_string_number(arg0)
{
    var s = arg0;
    var r = "";
    var l = string_length(s);
    var didDec = false;
    
    for (var i = 1; i <= l; i++)
    {
        var c = string_char_at(s, i);
        var oc = ord(c);
        
        if (oc >= 48 && oc <= 57)
        {
            r += c;
        }
        else if (c == "." && didDec == false)
        {
            r += c;
            didDec = true;
        }
        else if ((c == "-" || c == "+") && r == "")
        {
            r += c;
        }
    }
    
    if (r == "")
        return "0";
    
    return r;
}
