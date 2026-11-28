function scr_bs_wrap(arg0, arg1, arg2)
{
    var txt = string(arg0);
    var maxW = max(10, arg1);
    var scale = arg2;
    var tagPos = string_pos("~", txt);
    var guard = 0;
    
    while (tagPos > 0 && guard < 200)
    {
        guard++;
        var rest = string_delete(txt, 1, tagPos);
        var closePos = string_pos("~", rest);
        
        if (closePos > 0 && closePos <= 4)
            txt = string_delete(txt, tagPos, closePos + 1);
        else
            txt = string_delete(txt, tagPos, 1);
        
        tagPos = string_pos("~", txt);
    }
    
    var out = [];
    var outCount = 0;
    var paras = scr_bs_split(txt, "\n", false);
    var paraCount = array_length(paras);
    
    for (var p = 0; p < paraCount; p++)
    {
        var words = scr_bs_split(string(paras[p]), " ", true);
        var wordCount = array_length(words);
        var line = "";
        
        for (var w = 0; w < wordCount; w++)
        {
            var word = string(words[w]);
            var test = (line == "") ? word : (line + " " + word);
            
            if ((string_width(test) * scale) <= maxW)
            {
                line = test;
            }
            else
            {
                if (line != "")
                {
                    out[outCount] = line;
                    outCount++;
                    line = "";
                }
                
                if ((string_width(word) * scale) <= maxW)
                {
                    line = word;
                }
                else
                {
                    var charCount = string_length(word);
                    
                    for (var c = 1; c <= charCount; c++)
                    {
                        var ch = string_char_at(word, c);
                        
                        if (line != "" && (string_width(line + ch) * scale) > maxW)
                        {
                            out[outCount] = line;
                            outCount++;
                            line = "";
                        }
                        
                        line += ch;
                    }
                }
            }
        }
        
        out[outCount] = line;
        outCount++;
    }
    
    return out;
}
