function tmc_string_format_number(arg0, arg1, arg2)
{
    var s = arg0;
    var thou = arg1;
    var dec = arg2;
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
            var dl = string_length(r);
            var rr = tmc_string_reverse(r);
            r = "";
            
            for (var j = 1; j <= dl; j++)
            {
                c = string_char_at(rr, j);
                
                if (!(c == "-" || c == "+") && j > 1 && ((j - 1) % 3) == 0)
                    r += thou;
                
                r += c;
            }
            
            r = tmc_string_reverse(r);
            r += dec;
            didDec = true;
        }
        else if ((c == "-" || c == "+") && r == "")
        {
            r += c;
        }
    }
    
    if (r == "")
        return "0";
    
    if (didDec == false)
    {
        var dl = string_length(r);
        var rr = tmc_string_reverse(r);
        r = "";
        
        for (var j = 1; j <= dl; j++)
        {
            var c = string_char_at(rr, j);
            
            if (!(c == "-" || c == "+") && j > 1 && ((j - 1) % 3) == 0)
                r += thou;
            
            r += c;
        }
        
        r = tmc_string_reverse(r);
    }
    
    return r;
}
