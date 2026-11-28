function scr_bs_rich_wrap(arg0, arg1, arg2, arg3)
{
    var txt = string(arg0);
    var maxW = max(10, arg1);
    var scale = arg2;
    var defCol = arg3;
    var colMap = -1;
    
    if (variable_global_exists("colorTextMap") && scr_bs_is_map(global.colorTextMap))
        colMap = global.colorTextMap;
    
    var words = [];
    var pieces = [];
    var pieceText = "";
    var pieceCol = defCol;
    var len = string_length(txt);
    
    for (var i = 1; i <= len; i++)
    {
        var ch = string_char_at(txt, i);
        
        if (ch == "~")
        {
            var rest = string_copy(txt, i + 1, 6);
            var closePos = string_pos("~", rest);
            
            if (closePos > 0 && closePos <= 5)
            {
                var tag = "~" + string_copy(rest, 1, closePos);
                var newCol = defCol;
                
                if (tag != "~/~" && colMap != -1)
                {
                    var mapped = ds_map_find_value(colMap, tag);
                    
                    if (is_numeric(mapped))
                        newCol = mapped;
                }
                
                if (newCol != pieceCol)
                {
                    if (pieceText != "")
                    {
                        array_push(pieces, [pieceText, pieceCol]);
                        pieceText = "";
                    }
                    
                    pieceCol = newCol;
                }
                
                i += closePos;
            }
        }
        else if (ch == " " || ch == "\n" || ch == "\r")
        {
            if (pieceText != "")
            {
                array_push(pieces, [pieceText, pieceCol]);
                pieceText = "";
            }
            
            if (array_length(pieces) > 0)
            {
                array_push(words, pieces);
                pieces = [];
            }
            
            if (ch == "\n")
                array_push(words, -1);
        }
        else
        {
            pieceText += ch;
        }
    }
    
    if (pieceText != "")
        array_push(pieces, [pieceText, pieceCol]);
    
    if (array_length(pieces) > 0)
        array_push(words, pieces);
    
    var lines = [];
    var linePieces = [];
    var lineW = 0;
    var spaceW = string_width(" ") * scale;
    var wordCount = array_length(words);
    
    for (var w = 0; w < wordCount; w++)
    {
        var word = words[w];
        
        if (!is_array(word))
        {
            array_push(lines, [linePieces, lineW]);
            linePieces = [];
            lineW = 0;
        }
        else
        {
            var partCount = array_length(word);
            var wordW = 0;
            
            for (var p = 0; p < partCount; p++)
                wordW += (string_width(scr_bs_at(scr_bs_at(word, p, []), 0, "")) * scale);
            
            if (wordW > maxW)
            {
                var cx = (array_length(linePieces) > 0) ? (lineW + spaceW) : 0;
                
                for (var bp = 0; bp < partCount; bp++)
                {
                    var bPart = scr_bs_at(word, bp, []);
                    var bText = string(scr_bs_at(bPart, 0, ""));
                    var bCol = scr_bs_at(bPart, 1, defCol);
                    var runText = "";
                    var runX = cx;
                    var bLen = string_length(bText);
                    
                    for (var bc = 1; bc <= bLen; bc++)
                    {
                        var bCh = string_char_at(bText, bc);
                        var chW = string_width(bCh) * scale;
                        
                        if (cx > 0 && (cx + chW) > maxW)
                        {
                            if (runText != "")
                                array_push(linePieces, [runText, bCol, runX]);
                            
                            array_push(lines, [linePieces, cx]);
                            linePieces = [];
                            runText = "";
                            cx = 0;
                            runX = 0;
                        }
                        
                        runText += bCh;
                        cx += chW;
                    }
                    
                    if (runText != "")
                        array_push(linePieces, [runText, bCol, runX]);
                }
                
                lineW = cx;
            }
            else
            {
                if (array_length(linePieces) > 0 && (lineW + spaceW + wordW) > maxW)
                {
                    array_push(lines, [linePieces, lineW]);
                    linePieces = [];
                    lineW = 0;
                }
                
                var xOff = (array_length(linePieces) > 0) ? (lineW + spaceW) : 0;
                
                for (var q = 0; q < partCount; q++)
                {
                    var part = scr_bs_at(word, q, []);
                    var partText = string(scr_bs_at(part, 0, ""));
                    array_push(linePieces, [partText, scr_bs_at(part, 1, defCol), xOff]);
                    xOff += (string_width(partText) * scale);
                }
                
                lineW = xOff;
            }
        }
    }
    
    if (array_length(linePieces) > 0 || array_length(lines) == 0)
        array_push(lines, [linePieces, lineW]);
    
    return lines;
}
