function scr_bs_variant_labels(arg0)
{
    var keys = arg0;
    var count = array_length(keys);
    var labels = array_create(count, "");
    
    if (count < 2)
        return labels;
    
    var words = array_create(count, 0);
    var minLen = 999;
    
    for (var i = 0; i < count; i++)
    {
        words[i] = scr_bs_split(string(keys[i]), " ", true);
        minLen = min(minLen, array_length(words[i]));
    }
    
    var common = 0;
    var same = true;
    
    while (same && common < minLen)
    {
        var first = words[0];
        var w = first[common];
        
        for (var j = 1; j < count; j++)
        {
            var otherWords = words[j];
            
            if (otherWords[common] != w)
                same = false;
        }
        
        if (same)
            common++;
    }
    
    for (var k = 0; k < count; k++)
    {
        var parts = words[k];
        var partCount = array_length(parts);
        var tag = "";
        var last = partCount;
        
        if (partCount > common)
        {
            var tail = parts[partCount - 1];
            
            if (tail == "NH")
                tag = "tag_disarmed";
            else if (tail == "Melee")
                tag = "tag_melee";
            else if (tail == "Torch")
                tag = "tag_torch";
            
            if (tag != "")
                last = partCount - 1;
        }
        
        var text = "";
        
        for (var p = common; p < last; p++)
            text += (((text == "") ? "" : " ") + string(parts[p]));
        
        if (text != "")
        {
            var whole = scr_bs_t_or("form_" + text, "");
            
            if (whole != "")
            {
                text = whole;
            }
            else
            {
                var shownText = "";
                
                for (var q = common; q < last; q++)
                    shownText += (((shownText == "") ? "" : " ") + scr_bs_t_or("form_" + string(parts[q]), string(parts[q])));
                
                text = shownText;
            }
        }
        
        if (text == "" && tag == "")
            text = scr_bs_t("form_standard");
        else if (text == "")
            text = scr_bs_t(tag + "_alone");
        else if (tag != "")
            text = scr_bs_tf("form_with_tag", text, scr_bs_t(tag));
        
        labels[k] = text;
    }
    
    return labels;
}
