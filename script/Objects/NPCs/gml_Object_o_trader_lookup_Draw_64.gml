if (!tl_open)
    exit;

if (tl_pending_view >= 0)
{
    tl_view = tl_pending_view;
    tl_pending_view = -1;
    tl_scroll = 0;
    tl_cache_town_sig = "";
    tl_cache_list_sig = "";
    
    if (tl_sort >= 10)
        tl_sort = 0;
    
    ini_open("trader_lookup.ini");
    ini_write_real("ui", "view", tl_view);
    ini_close();
}

var gw = display_get_gui_width();
var gh = display_get_gui_height();

if (global.displayMode == "fullscreenBorderless" || global.displayMode == "fullscreenExclusive")
{
    gw = global.window_width;
    gh = global.window_height;
}

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var click = mouse_check_button_pressed(mb_left);
var wheel = mouse_wheel_down() - mouse_wheel_up();
var tl_key_name = "F6";

if (tl_hotkey >= 112 && tl_hotkey <= 123)
    tl_key_name = "F" + string((tl_hotkey - 112) + 1);
else
    tl_key_name = scr_tl_t("hotkey");

var colBg = make_color_rgb(22, 20, 18);
var colPanel = make_color_rgb(38, 34, 30);
var colLine = make_color_rgb(92, 80, 64);
var colText = make_color_rgb(226, 218, 200);
var colDim = make_color_rgb(140, 132, 118);
var colGold = make_color_rgb(230, 196, 92);
var colGood = make_color_rgb(110, 200, 100);
var colWarn = make_color_rgb(230, 170, 70);
var colSel = make_color_rgb(70, 60, 44);
var prevFont = draw_get_font();
var prevColor = draw_get_color();
var prevAlpha = draw_get_alpha();
var prevHalign = draw_get_halign();
var prevValign = draw_get_valign();
draw_set_font(global.f_dmg);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
var baseH = max(8, string_height("Ag"));
var sc = clamp(gh / 1080, 0.75, 3) * tl_zoom;
var u = baseH * sc;
var lh = u + (4 * sc);
var pad = u * 0.6;
var valIndex = (tl_view == 0) ? 8 : ((tl_view == 1) ? 10 : 15);
var flagIndex = (tl_view == 0) ? 9 : ((tl_view == 1) ? 11 : 16);
var valNames = (tl_view == 1) ? tl_cat_names : tl_comm_names;
var commCount = (tl_view == 1) ? array_length(tl_cats) : array_length(tl_comms);
commCount = min(commCount, array_length(valNames));

if (tl_sort >= (10 + commCount) || tl_sort < 0 || (tl_sort > 3 && tl_sort < 10))
    tl_sort = 0;

var wTown = 7 * u;
var wTrader = 11 * u;
var wPlace = 6 * u;
var wGold = 6 * u;
var wRestock = 5 * u;
var wComm = ((tl_view == 0) ? 4.2 : ((tl_view == 1) ? 4 : 5)) * u;
var pw = min(gw - (2 * pad), max(wTown + wTrader + wPlace + wGold + wRestock + (commCount * wComm) + (4 * pad), 66 * u));
var ph = min(gh - (4 * pad), 36 * lh);
var px = floor((gw - pw) / 2);
var py = floor((gh - ph) / 2);
draw_set_alpha(0.94);
draw_set_color(colBg);
draw_rectangle(px, py, px + pw, py + ph, false);
draw_set_alpha(1);
draw_set_color(colLine);
draw_rectangle(px, py, px + pw, py + ph, true);
var hy = py + pad;
draw_set_color(colGold);
draw_text_transformed(px + pad, hy, scr_tl_t("title"), sc * 1.2, sc * 1.2, 0);
var tabLabels = [scr_tl_game_term("Commodity_BP", "tab_comm"), scr_tl_t("tab_sellers"), scr_tl_t("tab_cats"), scr_tl_t("tab_towns"), scr_tl_t("tab_sit")];
var tabViews = [0, 2, 1, 3, 4];
var tabRowY = hy + lh + (pad * 0.5);
var tabX = px + pad;

for (var tb = 0; tb < 5; tb++)
{
    var tabW = (string_width(tabLabels[tb]) * sc) + pad;
    var hoverTab = mx >= tabX && mx <= (tabX + tabW) && my >= tabRowY && my <= (tabRowY + lh);
    
    if (tl_view == tabViews[tb])
    {
        draw_set_color(colSel);
        draw_rectangle(tabX, tabRowY, tabX + tabW, tabRowY + lh, false);
    }
    
    draw_set_color((tl_view == tabViews[tb]) ? colGold : (hoverTab ? colText : colDim));
    draw_text_transformed(tabX + (pad * 0.5), tabRowY + (2 * sc), tabLabels[tb], sc, sc, 0);
    
    if (hoverTab && click && tl_view != tabViews[tb])
    {
        tl_pending_view = tabViews[tb];
        click = false;
    }
    
    tabX += (tabW + (pad * 0.5));
}

var bw = 1.6 * u;
var closeX = (px + pw) - pad - bw;
var plusX = closeX - pad - bw;
var minusX = plusX - (0.4 * pad) - bw;
var searchW = 16 * u;
var searchX = minusX - pad - searchW;
var searchY = hy;
var searchH = lh;

if (tl_view < 3)
{
    var toggleLabel = scr_tl_fit((tl_only_comm ? "[x] " : "[ ] ") + scr_tl_t("hide_nonbuyers"), max(pad, (px + pw) - pad - tabX - (1.5 * pad)), sc);
    var toggleW = (string_width(toggleLabel) * sc) + pad;
    var toggleX = (px + pw) - pad - toggleW;
    var hoverToggle = mx >= toggleX && mx <= (toggleX + toggleW) && my >= tabRowY && my <= (tabRowY + lh);
    draw_set_color(hoverToggle ? colText : colDim);
    draw_text_transformed(toggleX + (pad * 0.5), tabRowY + (2 * sc), toggleLabel, sc, sc, 0);
    
    if (hoverToggle && click)
    {
        tl_only_comm = !tl_only_comm;
        tl_scroll = 0;
        ini_open("trader_lookup.ini");
        ini_write_real("ui", "only_commodity_buyers", tl_only_comm);
        ini_close();
        click = false;
    }
}

draw_set_color(colPanel);
draw_rectangle(searchX, searchY, searchX + searchW, searchY + searchH, false);
draw_set_color(tl_focus ? colGold : colLine);
draw_rectangle(searchX, searchY, searchX + searchW, searchY + searchH, true);
var shown = tl_search;

if (tl_focus && ((current_time div 500) % 2) == 0)
    shown += "|";

if (tl_search == "" && !tl_focus)
{
    draw_set_color(colDim);
    draw_text_transformed(searchX + (pad * 0.5), searchY + (2 * sc), scr_tl_fit(scr_tl_t("search_hint"), searchW - pad, sc), sc, sc, 0);
}
else
{
    draw_set_color(colText);
    draw_text_transformed(searchX + (pad * 0.5), searchY + (2 * sc), scr_tl_fit(shown, searchW - pad, sc), sc, sc, 0);
}

var btnLabels = ["-", "+", "x"];
var btnXs = [minusX, plusX, closeX];

for (var b = 0; b < 3; b++)
{
    var bx = btnXs[b];
    var hover = mx >= bx && mx <= (bx + bw) && my >= hy && my <= (hy + lh);
    draw_set_color(hover ? colSel : colPanel);
    draw_rectangle(bx, hy, bx + bw, hy + lh, false);
    draw_set_color(colLine);
    draw_rectangle(bx, hy, bx + bw, hy + lh, true);
    draw_set_color(colText);
    draw_set_halign(fa_center);
    draw_text_transformed(bx + (bw / 2), hy + (2 * sc), btnLabels[b], sc, sc, 0);
    draw_set_halign(fa_left);
    
    if (hover && click)
    {
        if (b == 0)
        {
            tl_zoom = max(0.6, tl_zoom - 0.1);
        }
        else if (b == 1)
        {
            tl_zoom = min(2.5, tl_zoom + 0.1);
        }
        else
        {
            tl_open = false;
            tl_focus = false;
            global.consoleEnabled = tl_prev_console;
        }
        
        if (b < 2)
        {
            ini_open("trader_lookup.ini");
            ini_write_real("ui", "zoom", tl_zoom);
            ini_close();
        }
        
        click = false;
    }
}

if (click)
{
    if (mx >= searchX && mx <= (searchX + searchW) && my >= searchY && my <= (searchY + searchH))
    {
        tl_focus = true;
        keyboard_string = tl_search;
        click = false;
    }
    else
    {
        tl_focus = false;
    }
}

var tipText = "";
var shownCount = 0;
var rowTotal = 0;
var footerH = lh * 2;

if (tl_view >= 3)
{
    tipText = scr_tl_draw_overview(tl_view, px, tabRowY + lh + pad, pw, (py + ph) - pad - footerH, sc, lh, pad, mx, my, wheel);
    rowTotal = array_length((tl_view == 3) ? tl_town_rows : tl_situation_rows);
    shownCount = rowTotal;
}
else
{
    var rows = tl_rows;
    rowTotal = array_length(rows);
    var listX = px + pad;
    var listY = tabRowY + lh + pad;
    footerH = lh * 2;
    var listBottom = (py + ph) - pad - footerH;
    var townSig = string(tl_view) + "|" + string(flagIndex) + "|" + string(tl_only_comm) + "|" + string(tl_rows_version);
    
    if (townSig != tl_cache_town_sig)
    {
        towns = [];
        townLabels = [];
        townCount = 0;
        
        for (var r = 0; r < rowTotal; r++)
        {
            var townRow = rows[r];
            
            if (!is_array(townRow) || array_length(townRow) < 23)
                continue;
            
            if (tl_only_comm && !townRow[flagIndex])
                continue;
            
            var townName = townRow[2];
            var known = false;
            
            for (var t = 0; t < townCount; t++)
            {
                if (towns[t] == townName)
                    known = true;
            }
            
            if (!known)
            {
                var townLabel = scr_tl_town(townName);
                var pos;
                
                for (pos = townCount; pos > 0 && townLabels[pos - 1] > townLabel; pos--)
                {
                    towns[pos] = towns[pos - 1];
                    townLabels[pos] = townLabels[pos - 1];
                }
                
                towns[pos] = townName;
                townLabels[pos] = townLabel;
                townCount++;
            }
        }
        
        tl_cache_towns = towns;
        tl_cache_town_labels = townLabels;
        tl_cache_town_sig = townSig;
    }
    
    var towns = tl_cache_towns;
    var townLabels = tl_cache_town_labels;
    var townCount = min(array_length(towns), array_length(townLabels));
    var ty = listY;
    
    for (var t2 = -1; t2 < townCount; t2++)
    {
        if ((ty + lh) > listBottom)
            break;
        
        var label = (t2 == -1) ? scr_tl_t("all_towns") : townLabels[t2];
        var value = (t2 == -1) ? "" : towns[t2];
        var selected = tl_town == value;
        var hoverTown = mx >= listX && mx <= ((listX + wTown) - pad) && my >= ty && my < (ty + lh);
        
        if (selected || hoverTown)
        {
            draw_set_color(selected ? colSel : colPanel);
            draw_rectangle(listX, ty, (listX + wTown) - pad, (ty + lh) - 1, false);
        }
        
        draw_set_color(selected ? colGold : colText);
        var iconR = lh * 0.3;
        var iconX = (listX + wTown) - pad - iconR - (3 * sc);
        var iconY = ty + (lh / 2);
        var labelW = wTown - (1.5 * pad) - ((t2 == -1) ? 0 : ((2 * iconR) + (2 * sc)));
        draw_text_transformed(listX + (pad * 0.4), ty + (2 * sc), scr_tl_fit(label, labelW, sc), sc, sc, 0);
        
        if (t2 >= 0)
        {
            var hoverIcon = point_distance(mx, my, iconX, iconY) <= (iconR + (2 * sc));
            draw_set_color(hoverIcon ? colGold : colDim);
            draw_circle(iconX, iconY, iconR, true);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text_transformed(iconX, iconY, "i", sc * 0.8, sc * 0.8, 0);
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
            
            if (hoverIcon)
            {
                for (var tr = 0; tr < rowTotal; tr++)
                {
                    var townInfoRow = rows[tr];
                    
                    if (is_array(townInfoRow) && array_length(townInfoRow) >= 23 && townInfoRow[2] == value)
                    {
                        tipText = label + "\n" + scr_tl_town_info(townInfoRow[18], townInfoRow[19]);
                        break;
                    }
                }
                
                hoverTown = false;
            }
        }
        
        if (hoverTown && click)
        {
            tl_town = value;
            tl_scroll = 0;
            click = false;
        }
        
        ty += lh;
    }
    
    var listSig = string(tl_view) + "|" + string(commCount) + "|" + string(valIndex) + "|" + string(tl_only_comm) + "|" + string(tl_rows_version) + "|" + string(array_length(rows)) + "|" + tl_town + "|" + tl_search + "|" + string(tl_sort);
    
    if (listSig != tl_cache_list_sig)
    {
        var search = string_lower(tl_search);
        idx = [];
        shownCount = 0;
        
        for (var r2 = 0; r2 < rowTotal; r2++)
        {
            var rw = rows[r2];
            
            if (!is_array(rw) || array_length(rw) < 23)
                continue;
            
            if (tl_only_comm && !rw[flagIndex])
                continue;
            
            if (tl_town != "" && rw[2] != tl_town)
                continue;
            
            if (search != "" && string_pos(search, string_lower(string(rw[0]) + " " + string(rw[1]) + " " + scr_tl_occ(rw[1]) + " " + string(rw[2]) + " " + scr_tl_town(rw[2]))) == 0)
                continue;
            
            idx[shownCount] = r2;
            shownCount++;
        }
        
        for (var s1 = 1; s1 < shownCount; s1++)
        {
            var cur = idx[s1];
            var s2 = s1 - 1;
            
            while (s2 >= 0)
            {
                var a = rows[idx[s2]];
                var bRow = rows[cur];
                var swap = false;
                
                if (tl_sort == 0)
                {
                    swap = a[0] > bRow[0];
                }
                else if (tl_sort == 1)
                {
                    swap = a[2] > bRow[2] || (a[2] == bRow[2] && a[0] > bRow[0]);
                }
                else if (tl_sort == 2)
                {
                    swap = a[3] < bRow[3];
                }
                else if (tl_sort == 3)
                {
                    swap = a[7] > bRow[7];
                }
                else
                {
                    var pc = tl_sort - 10;
                    var pa = a[valIndex];
                    var pb = bRow[valIndex];
                    var va = scr_tl_at(pa, pc, -1);
                    var vb = scr_tl_at(pb, pc, -1);
                    
                    if (tl_view == 2)
                        swap = vb >= 0 && (va < 0 || va > vb);
                    else
                        swap = va < vb;
                }
                
                if (!swap)
                    break;
                
                idx[s2 + 1] = idx[s2];
                s2--;
            }
            
            idx[s2 + 1] = cur;
        }
        
        best = array_create(commCount, 0);
        
        for (var r3 = 0; r3 < shownCount; r3++)
        {
            var bestRow = rows[idx[r3]];
            var pr = bestRow[valIndex];
            
            for (var c3 = 0; c3 < commCount; c3++)
            {
                var bestCat = scr_tl_at(tl_cats, c3, "");
                
                if (tl_view == 1 && bestRow[12] && bestCat != "food" && bestCat != "alcohol" && bestCat != "medicine")
                    continue;
                
                var pv = scr_tl_at(pr, c3, -1);
                
                if (tl_view == 2)
                {
                    if (pv > 0 && (best[c3] <= 0 || pv < best[c3]))
                        best[c3] = pv;
                }
                else if (pv > best[c3])
                {
                    best[c3] = pv;
                }
            }
        }
        
        tl_cache_idx = idx;
        tl_cache_best = best;
        tl_cache_list_sig = listSig;
    }
    
    var idx = tl_cache_idx;
    shownCount = array_length(idx);
    var best = tl_cache_best;
    var tx = px + pad + wTown;
    var tableY = listY + (lh * 0.8);
    var colX = [tx, tx + wTrader, tx + wTrader + wPlace, tx + wTrader + wPlace + wGold];
    var headLabels = [scr_tl_t("col_trader"), scr_tl_t("col_town"), scr_tl_t("col_gold"), scr_tl_t("col_restock")];
    var headSort = [0, 1, 2, 3];
    var headW = [wTrader, wPlace, wGold, wRestock];
    var commX = tx + wTrader + wPlace + wGold + wRestock;
    draw_set_color(colLine);
    draw_line_width(tx, tableY + lh, (px + pw) - pad, tableY + lh, 1);
    var groupW = (commCount * wComm) - (pad * 0.5);
    draw_set_color(colDim);
    draw_set_halign(fa_center);
    draw_text_transformed(commX + (groupW / 2), listY - (2 * sc), scr_tl_fit(scr_tl_t((tl_view == 0) ? "grp_comm" : ((tl_view == 1) ? "grp_cats" : "grp_sellers")), groupW, sc * 0.8), sc * 0.8, sc * 0.8, 0);
    draw_set_halign(fa_left);
    draw_set_color(colLine);
    draw_line_width(commX, tableY - (2 * sc), commX + groupW, tableY - (2 * sc), 1);
    
    for (var h = 0; h < (4 + commCount); h++)
    {
        var hx = 0;
        var hw = 0;
        var hl = "";
        var hs = 0;
        
        if (h < 4)
        {
            hx = colX[h];
            hw = headW[h];
            hl = headLabels[h];
            hs = headSort[h];
        }
        else
        {
            hx = commX + ((h - 4) * wComm);
            hw = wComm;
            hl = string(scr_tl_at(valNames, h - 4, ""));
            hs = 10 + (h - 4);
        }
        
        var hoverHead = mx >= hx && mx < (hx + hw) && my >= tableY && my < (tableY + lh);
        draw_set_color((tl_sort == hs) ? colGold : (hoverHead ? colText : colDim));
        draw_text_transformed(hx, tableY + (2 * sc), scr_tl_fit(hl, hw - (pad * 0.5), sc), sc, sc, 0);
        
        if (hoverHead && click)
        {
            tl_sort = hs;
            tl_scroll = 0;
            click = false;
        }
    }
    
    var rowsTop = tableY + lh + (2 * sc);
    var visibleRows = max(1, floor((listBottom - rowsTop) / lh));
    var maxScroll = max(0, shownCount - visibleRows);
    
    if (wheel != 0 && mx >= tx && mx <= (px + pw) && my >= rowsTop && my <= listBottom)
        tl_scroll += (wheel * 3);
    
    tl_scroll = clamp(tl_scroll, 0, maxScroll);
    
    if (shownCount == 0)
    {
        draw_set_color(colDim);
        var emptyText = scr_tl_t((rowTotal == 0) ? "no_traders" : "no_match");
        draw_text_transformed(tx, rowsTop + lh, emptyText, sc, sc, 0);
    }
    
    var ry = rowsTop;
    
    for (var v = 0; v < visibleRows; v++)
    {
        var vi = tl_scroll + v;
        
        if (vi >= shownCount)
            break;
        
        var row = scr_tl_at(rows, scr_tl_at(idx, vi, -1), -1);
        
        if (!is_array(row) || array_length(row) < 23)
            continue;
        
        if ((vi % 2) == 1)
        {
            draw_set_alpha(0.5);
            draw_set_color(colPanel);
            draw_rectangle(tx, ry, (px + pw) - pad, (ry + lh) - 1, false);
            draw_set_alpha(1);
        }
        
        var occ = scr_tl_occ(row[1]);
        var nameText = string(row[0]);
        draw_set_color(colText);
        draw_text_transformed(colX[0], ry + (2 * sc), scr_tl_fit(nameText, wTrader * 0.55, sc), sc, sc, 0);
        var nameW = min(wTrader * 0.55, string_width(scr_tl_fit(nameText, wTrader * 0.55, sc)) * sc);
        draw_set_color(colDim);
        draw_text_transformed(colX[0] + nameW + (pad * 0.5), ry + (2 * sc), scr_tl_fit(occ, wTrader - nameW - pad, sc), sc, sc, 0);
        draw_set_color(colText);
        draw_text_transformed(colX[1], ry + (2 * sc), scr_tl_fit(scr_tl_town(row[2]), wPlace - (pad * 0.5), sc), sc, sc, 0);
        var goldText = "?";
        
        if (row[6])
        {
            goldText = string(row[4]) + "-" + string(row[5]) + "*";
            draw_set_color(colWarn);
        }
        else
        {
            goldText = string(row[3]);
            draw_set_color(colGold);
        }
        
        draw_text_transformed(colX[2], ry + (2 * sc), scr_tl_fit(goldText, wGold - (pad * 0.5), sc), sc, sc, 0);
        
        if (mx >= colX[2] && mx < (colX[2] + wGold) && my >= ry && my < (ry + lh))
        {
            var goldOdds = scr_tl_gold_odds(row[21], row[22], row[20]);
            
            if (row[6])
                tipText = scr_tl_tf("gold_next", goldOdds, "", "");
            else
                tipText = scr_tl_tf("gold_now", row[3], goldOdds, "");
        }
        
        var hrs = row[7];
        var restockText = "-";
        draw_set_color(colText);
        
        if (hrs >= 9999999)
        {
            restockText = "-";
            draw_set_color(colDim);
        }
        else if (hrs <= 0)
        {
            restockText = scr_tl_t("due");
            draw_set_color(colWarn);
        }
        else
        {
            restockText = scr_tl_tf("dur_dh", hrs div 24, hrs % 24, "");
        }
        
        draw_text_transformed(colX[3], ry + (2 * sc), scr_tl_fit(restockText, wRestock - (pad * 0.5), sc), sc, sc, 0);
        var prices = row[valIndex];
        var cellCount = min(commCount, array_length(prices));
        
        for (var c4 = 0; c4 < cellCount; c4++)
        {
            var price = scr_tl_at(prices, c4, -1);
            
            if (!is_real(price))
                price = -1;
            
            var cx = commX + (c4 * wComm);
            
            if (price < 0)
            {
                draw_set_color(colDim);
                draw_text_transformed(cx, ry + (2 * sc), "-", sc, sc, 0);
            }
            else
            {
                var cellRestricted = false;
                var cellText = string(price);
                
                if (tl_view == 2)
                {
                    cellText = string(scr_tl_at(row[14], c4, "?")) + "x" + string(price);
                    
                    if (mx >= cx && mx < (cx + wComm) && my >= ry && my < (ry + lh))
                    {
                        var oddsList = row[17];
                        var cellOdds = scr_tl_at(oddsList, c4, -1);
                        
                        if (is_array(cellOdds) && array_length(cellOdds) >= 7)
                        {
                            var oddsText = scr_tl_stock_odds(cellOdds);
                            
                            if (cellOdds[5])
                                tipText = scr_tl_tf("stock_now", cellOdds[6], oddsText, "");
                            else
                                tipText = scr_tl_tf("stock_next", oddsText, "", "");
                            
                            if (cellOdds[2] > 1)
                                tipText += ("\n" + scr_tl_tf("stock_one_of", cellOdds[2], "", ""));
                        }
                    }
                }
                
                if (tl_view == 1)
                {
                    cellText = string(round(price * 100)) + "%";
                    var catName = scr_tl_at(tl_cats, c4, "");
                    
                    if (row[12] && catName != "food" && catName != "alcohol" && catName != "medicine")
                    {
                        cellText += "~";
                        cellRestricted = true;
                        
                        if (mx >= cx && mx < (cx + wComm) && my >= ry && my < (ry + lh))
                            tipText = scr_tl_tf("only_buys", row[13], "", "");
                    }
                }
                
                draw_set_color((!cellRestricted && price == scr_tl_at(best, c4, -2) && price > 0) ? colGood : colText);
                draw_text_transformed(cx, ry + (2 * sc), cellText, sc, sc, 0);
            }
        }
        
        ry += lh;
    }
    
    if (maxScroll > 0)
    {
        var barX = (px + pw) - (pad * 0.6);
        var barH = listBottom - rowsTop;
        var knobH = max(lh, (barH * visibleRows) / shownCount);
        var knobY = rowsTop + (((barH - knobH) * tl_scroll) / maxScroll);
        draw_set_color(colLine);
        draw_rectangle(barX, knobY, barX + (3 * sc), knobY + knobH, false);
    }
}

if (tipText != "")
{
    var tipWrap = min(pw * 0.6, 60 * (lh - (4 * sc))) / sc;
    var tipKey = tipText + "|" + string(tipWrap);
    
    if (tipKey != tl_tip_src)
    {
        tl_tip_src = tipKey;
        tl_tip_out = scr_stringInsertLineBreaks(tipText, tipWrap, global.f_dmg, 1);
    }
    
    tipText = tl_tip_out;
    var tipW = (string_width_ext(tipText, -1, tipWrap) * sc) + pad;
    var tipH = (string_height_ext(tipText, -1, tipWrap) * sc) + (4 * sc);
    var tipX = max(px, min(mx + (12 * sc), (px + pw) - tipW - (pad * 0.5)));
    var tipY = min(my + (16 * sc), (py + ph) - tipH - (pad * 0.5));
    draw_set_color(colPanel);
    draw_rectangle(tipX, tipY, tipX + tipW, tipY + tipH, false);
    draw_set_color(colLine);
    draw_rectangle(tipX, tipY, tipX + tipW, tipY + tipH, true);
    draw_set_color(colText);
    draw_text_ext_transformed(tipX + (pad * 0.5), tipY + (2 * sc), tipText, -1, tipWrap, sc, sc, 0);
}

var fy = (py + ph) - pad - footerH;
draw_set_color(colLine);
draw_line_width(px + pad, fy, (px + pw) - pad, fy, 1);
draw_set_color(colDim);
draw_text_transformed(px + pad, fy + (4 * sc), scr_tl_fit(scr_tl_t((tl_view == 3) ? "help_towns" : ((tl_view == 4) ? "help_sit" : ((tl_view == 0) ? "help_comm" : ((tl_view == 1) ? "help_cats" : "help_sellers")))), pw - (2 * pad), sc * 0.9), sc * 0.9, sc * 0.9, 0);
draw_text_transformed(px + pad, fy + (4 * sc) + (lh * 0.9), scr_tl_fit((tl_view >= 3) ? scr_tl_tf((tl_view == 3) ? "foot_towns" : "foot_sit", rowTotal, tl_key_name, "") : scr_tl_tf("foot_traders", shownCount, rowTotal, tl_key_name), pw - (2 * pad), sc * 0.9), sc * 0.9, sc * 0.9, 0);
draw_set_font(prevFont);
draw_set_color(prevColor);
draw_set_alpha(prevAlpha);
draw_set_halign(prevHalign);
draw_set_valign(prevValign);
