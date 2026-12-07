function scr_tl_draw_overview(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    var view = arg0;
    var ox = arg1;
    var oy = arg2;
    var ow = arg3;
    var bottom = arg4;
    var sc = arg5;
    var lh = arg6;
    var pad = arg7;
    var mx = arg8;
    var my = arg9;
    var wheel = arg10;
    var u = lh - (4 * sc);
    var colText = make_color_rgb(226, 218, 200);
    var colDim = make_color_rgb(140, 132, 118);
    var colGold = make_color_rgb(230, 196, 92);
    var colGood = make_color_rgb(110, 200, 100);
    var colBad = make_color_rgb(214, 90, 80);
    var colPanel = make_color_rgb(38, 34, 30);
    var colLine = make_color_rgb(92, 80, 64);
    var tip = "";
    var rows = (view == 3) ? tl_town_rows : tl_situation_rows;
    var labels = [];
    var widths = [];
    
    if (view == 3)
    {
        labels = [scr_tl_t("col_town"), scr_tl_t("ov_conditions"), scr_tl_game_term("BP_Fluctuation", "ov_buying"), scr_tl_game_term("SP_Fluctuation", "ov_selling"), scr_tl_t("ov_favor"), scr_tl_t("ov_stock"), scr_tl_t("col_gold"), scr_tl_t("ov_town_restock")];
        widths = [8, 15, 5, 5, 6, 5, 5, 6];
    }
    else
    {
        labels = [scr_tl_t("ov_situation"), scr_tl_t("ov_type"), scr_tl_t("ov_effects"), scr_tl_t("ov_active"), scr_tl_t("ov_can_occur")];
        widths = [9, 6, 25, 9, 9];
    }
    
    var colCount = array_length(labels);
    var totalUnits = 0;
    
    for (var c = 0; c < colCount; c++)
        totalUnits += widths[c];
    
    var unitW = max(u * 0.6, (ow - (2 * pad)) / totalUnits);
    var cols = array_create(colCount, 0);
    var x0 = ox + pad;
    
    for (var c2 = 0; c2 < colCount; c2++)
    {
        cols[c2] = x0;
        x0 += (widths[c2] * unitW);
    }
    
    draw_set_color(colDim);
    
    for (var h = 0; h < colCount; h++)
        draw_text_transformed(cols[h], oy + (2 * sc), scr_tl_fit(labels[h], (widths[h] * unitW) - (pad * 0.5), sc), sc, sc, 0);
    
    draw_set_color(colLine);
    draw_line_width(ox + pad, oy + lh, (ox + ow) - pad, oy + lh, 1);
    var search = string_lower(tl_search);
    var shown = [];
    var shownCount = 0;
    var rowTotal = array_length(rows);
    
    for (var r = 0; r < rowTotal; r++)
    {
        var rr = rows[r];
        
        if (!is_array(rr) || array_length(rr) < ((view == 3) ? 11 : 7))
            continue;
        
        var hay = (view == 3) ? (string(rr[0]) + " " + string(rr[3])) : (string(rr[0]) + " " + scr_tl_t("type_" + string_lower(string(rr[1]))) + " " + string(rr[2]) + " " + string(rr[3]));
        
        if (search != "" && string_pos(search, string_lower(hay)) == 0)
            continue;
        
        shown[shownCount] = rr;
        shownCount++;
    }
    
    var top = oy + lh + (2 * sc);
    var visibleRows = max(1, floor((bottom - top) / lh));
    var maxScroll = max(0, shownCount - visibleRows);
    
    if (wheel != 0 && mx >= ox && mx <= (ox + ow) && my >= top && my <= bottom)
        tl_scroll += (wheel * 3);
    
    tl_scroll = clamp(tl_scroll, 0, maxScroll);
    var ry = top;
    
    for (var v = 0; v < visibleRows; v++)
    {
        var vi = tl_scroll + v;
        
        if (vi >= shownCount)
            break;
        
        var row = shown[vi];
        
        if ((vi % 2) == 1)
        {
            draw_set_alpha(0.5);
            draw_set_color(colPanel);
            draw_rectangle(ox + pad, ry, (ox + ow) - pad, (ry + lh) - 1, false);
            draw_set_alpha(1);
        }
        
        var hoverRow = mx >= (ox + pad) && mx <= ((ox + ow) - pad) && my >= ry && my < (ry + lh);
        
        if (view == 3)
        {
            draw_set_color(colText);
            draw_text_transformed(cols[0], ry + (2 * sc), scr_tl_fit(row[0], (widths[0] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            draw_set_color((row[3] == "") ? colDim : colGold);
            draw_text_transformed(cols[1], ry + (2 * sc), scr_tl_fit((row[3] == "") ? scr_tl_t("none") : row[3], (widths[1] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            var values = [row[4], row[5], row[6], row[7], row[8] / 100];
            var goodWhenUp = [true, false, true, true, true];
            
            for (var k = 0; k < 5; k++)
            {
                var val = values[k];
                draw_set_color((abs(val) < 0.005) ? colDim : (((val > 0) == goodWhenUp[k]) ? colGood : colBad));
                draw_text_transformed(cols[2 + k], ry + (2 * sc), ((val >= 0) ? "+" : "") + string(round(val * 100)) + "%", sc, sc, 0);
            }
            
            var hrs = row[9];
            draw_set_color((hrs <= 0) ? colGold : colText);
            draw_text_transformed(cols[7], ry + (2 * sc), scr_tl_fit((hrs >= 9999999) ? "-" : ((hrs <= 0) ? scr_tl_t("due") : scr_tl_tf("dur_dh", hrs div 24, hrs % 24, "")), (widths[7] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            
            if (hoverRow)
                tip = row[0] + "\n" + row[10];
        }
        else
        {
            draw_set_color(colText);
            draw_text_transformed(cols[0], ry + (2 * sc), scr_tl_fit(row[0], (widths[0] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            var typeColor = colDim;
            
            if (row[1] == "Positive")
                typeColor = colGood;
            else if (row[1] == "Negative" || row[1] == "Economic")
                typeColor = colBad;
            
            draw_set_color(typeColor);
            var typeText = scr_tl_t("type_" + string_lower(string(row[1])));
            draw_text_transformed(cols[1], ry + (2 * sc), scr_tl_fit(typeText, (widths[1] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            draw_set_color(colText);
            draw_text_transformed(cols[2], ry + (2 * sc), scr_tl_fit(row[2], (widths[2] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            draw_set_color((row[3] == "") ? colDim : colGold);
            draw_text_transformed(cols[3], ry + (2 * sc), scr_tl_fit((row[3] == "") ? "-" : row[3], (widths[3] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            draw_set_color(colDim);
            draw_text_transformed(cols[4], ry + (2 * sc), scr_tl_fit(row[4], (widths[4] * unitW) - (pad * 0.5), sc), sc, sc, 0);
            
            if (hoverRow)
            {
                tip = scr_tl_tf("paren", row[0], typeText, "");
                
                if (row[5] != "")
                    tip += ("\n" + row[5]);
                
                tip += ("\n" + scr_tl_tf("tip_effects", string_replace_all(row[2], ", ", "\n  "), "", ""));
                
                if (row[6] != "")
                    tip += ("\n" + row[6]);
                
                tip += ("\n" + scr_tl_tf("tip_active", (row[3] == "") ? "-" : row[3], "", ""));
                tip += ("\n" + scr_tl_tf("tip_can_occur", row[4], "", ""));
            }
        }
        
        ry += lh;
    }
    
    if (shownCount == 0)
    {
        draw_set_color(colDim);
        draw_text_transformed(ox + pad, top + lh, scr_tl_t("nothing_found"), sc, sc, 0);
    }
    
    return tip;
}
