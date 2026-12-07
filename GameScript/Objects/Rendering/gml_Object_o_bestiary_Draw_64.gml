if (!bs_open)
    exit;

if (bs_pending_family >= 0)
{
    bs_family = clamp(bs_pending_family, 0, 5);
    bs_pending_family = -1;
    bs_list_scroll = 0;
    bs_list_sig = "";
}

if (bs_pending_sel >= 0)
{
    bs_sel = bs_pending_sel;
    bs_pending_sel = -1;
    bs_variant = 0;
    bs_detail_scroll = 0;
    bs_detail_sig = "";
}

if (bs_pending_variant >= 0)
{
    bs_variant = bs_pending_variant;
    bs_pending_variant = -1;
    bs_detail_scroll = 0;
    bs_detail_sig = "";
}

if (bs_pending_empty >= 0)
{
    bs_show_empty = bs_pending_empty == 1;
    bs_pending_empty = -1;
    bs_detail_sig = "";
    ini_open("bestiary.ini");
    ini_write_real("ui", "show_empty", bs_show_empty);
    ini_close();
}

if (!bs_built)
    exit;

if (bs_count_ver != bs_data_ver)
{
    scr_bs_counts();
    bs_list_sig = "";
    bs_detail_sig = "";
}

var listSig = string(bs_family) + "|" + bs_search + "|" + string(bs_count_ver);

if (listSig != bs_list_sig)
{
    scr_bs_filter();
    bs_list_sig = listSig;
}

var entCount = array_length(bs_entries);
var items = bs_list;
var itemCount = array_length(items);

if (bs_sel >= entCount)
    bs_sel = -1;

if (bs_sel < 0)
{
    for (var a = 0; a < itemCount; a++)
    {
        if (items[a] >= 0)
        {
            bs_sel = items[a];
            bs_variant = 0;
            bs_detail_sig = "";
            break;
        }
    }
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
var tipKey = "";
var wheel = mouse_wheel_down() - mouse_wheel_up();
var keyName = scr_bs_t("hotkey");

if (bs_hotkey >= 112 && bs_hotkey <= 123)
    keyName = "F" + string((bs_hotkey - 112) + 1);

var colBg = make_color_rgb(22, 20, 18);
var colPanel = make_color_rgb(38, 34, 30);
var colLine = make_color_rgb(92, 80, 64);
var colText = make_color_rgb(226, 218, 200);
var colDim = make_color_rgb(140, 132, 118);
var colGold = make_color_rgb(230, 196, 92);
var colSel = make_color_rgb(70, 60, 44);
var colLocked = make_color_rgb(100, 94, 84);
var prevFont = draw_get_font();
var prevColor = draw_get_color();
var prevAlpha = draw_get_alpha();
var prevHalign = draw_get_halign();
var prevValign = draw_get_valign();
draw_set_font(global.f_dmg);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
var baseH = max(8, string_height("Ag"));
var sc = clamp(gh / 1080, 0.75, 3) * bs_zoom;
var u = baseH * sc;
var lh = u + (4 * sc);
var pad = u * 0.6;
var pw = min(gw - (2 * pad), 80 * u);
var ph = min(gh - (4 * pad), 40 * lh);
var px = floor((gw - pw) / 2);
var py = floor((gh - ph) / 2);
draw_set_alpha(0.95);
draw_set_color(colBg);
draw_rectangle(px, py, px + pw, py + ph, false);
draw_set_alpha(1);
draw_set_color(colLine);
draw_rectangle(px, py, px + pw, py + ph, true);
var hy = py + pad;
draw_set_color(colGold);
var titleText = scr_bs_t("title");
draw_text_transformed(px + pad, hy, titleText, sc * 1.2, sc * 1.2, 0);
var titleW = string_width(titleText) * sc * 1.2;
draw_set_color(colDim);
draw_text_transformed(px + pad + titleW + (pad * 1.5), hy + (2 * sc), scr_bs_tf("unlocked", bs_unlocked, entCount), sc, sc, 0);
var bw = 1.6 * u;
var closeX = (px + pw) - pad - bw;
var plusX = closeX - pad - bw;
var minusX = plusX - (0.4 * pad) - bw;
var searchW = 14 * u;
var searchX = minusX - pad - searchW;
var searchY = hy;
var searchH = lh;
var btnLabels = ["-", "+", "x"];
var btnXs = [minusX, plusX, closeX];

for (var b = 0; b < 3; b++)
{
    var bx = btnXs[b];
    var hoverBtn = mx >= bx && mx <= (bx + bw) && my >= hy && my <= (hy + lh);
    draw_set_color(hoverBtn ? colSel : colPanel);
    draw_rectangle(bx, hy, bx + bw, hy + lh, false);
    draw_set_color(colLine);
    draw_rectangle(bx, hy, bx + bw, hy + lh, true);
    draw_set_color(colText);
    draw_set_halign(fa_center);
    draw_text_transformed(bx + (bw / 2), hy + (2 * sc), btnLabels[b], sc, sc, 0);
    draw_set_halign(fa_left);
    
    if (hoverBtn && click)
    {
        if (b == 0)
        {
            bs_zoom = max(0.6, bs_zoom - 0.1);
        }
        else if (b == 1)
        {
            bs_zoom = min(2.5, bs_zoom + 0.1);
        }
        else
        {
            bs_open = false;
            bs_focus = false;
            global.consoleEnabled = bs_prev_console;
        }
        
        if (b < 2)
        {
            ini_open("bestiary.ini");
            ini_write_real("ui", "zoom", bs_zoom);
            ini_close();
        }
        
        click = false;
    }
}

draw_set_color(colPanel);
draw_rectangle(searchX, searchY, searchX + searchW, searchY + searchH, false);
draw_set_color(bs_focus ? colGold : colLine);
draw_rectangle(searchX, searchY, searchX + searchW, searchY + searchH, true);
var shownSearch = bs_search;

if (bs_focus && ((current_time div 500) % 2) == 0)
    shownSearch += "|";

if (bs_search == "" && !bs_focus)
{
    draw_set_color(colDim);
    draw_text_transformed(searchX + (pad * 0.5), searchY + (2 * sc), scr_bs_fit(scr_bs_t("search"), searchW - pad, sc), sc, sc, 0);
}
else
{
    draw_set_color(colText);
    draw_text_transformed(searchX + (pad * 0.5), searchY + (2 * sc), scr_bs_fit(shownSearch, searchW - pad, sc), sc, sc, 0);
}

if (click)
{
    if (mx >= searchX && mx <= (searchX + searchW) && my >= searchY && my <= (searchY + searchH))
    {
        bs_focus = true;
        keyboard_string = bs_search;
        click = false;
    }
    else
    {
        bs_focus = false;
    }
}

var tabRowY = hy + lh + (pad * 0.5);
var tabX = px + pad;

for (var t = 0; t < 6; t++)
{
    if (t > 0 && scr_bs_at(bs_fam_total, t, 0) == 0)
        continue;
    
    var tabLabel = bs_fam_names[t] + " " + string(scr_bs_at(bs_fam_unl, t, 0)) + "/" + string(scr_bs_at(bs_fam_total, t, 0));
    var tabW = (string_width(tabLabel) * sc) + pad;
    var hoverTab = mx >= tabX && mx <= (tabX + tabW) && my >= tabRowY && my <= (tabRowY + lh);
    
    if (bs_family == t)
    {
        draw_set_color(colSel);
        draw_rectangle(tabX, tabRowY, tabX + tabW, tabRowY + lh, false);
    }
    
    draw_set_color((bs_family == t) ? colGold : (hoverTab ? colText : colDim));
    draw_text_transformed(tabX + (pad * 0.5), tabRowY + (2 * sc), tabLabel, sc, sc, 0);
    
    if (hoverTab && click)
    {
        if (bs_family != t)
            bs_pending_family = t;
        
        click = false;
    }
    
    tabX += (tabW + (pad * 0.4));
}

var toggleLabel = (bs_show_empty ? "[x] " : "[ ] ") + scr_bs_t("show_empty");
var toggleW = (string_width(toggleLabel) * sc) + pad;
var toggleX = (px + pw) - pad - toggleW;

if (toggleX > tabX)
{
    var hoverToggle = mx >= toggleX && mx <= (toggleX + toggleW) && my >= tabRowY && my <= (tabRowY + lh);
    draw_set_color(hoverToggle ? colText : colDim);
    draw_text_transformed(toggleX + (pad * 0.5), tabRowY + (2 * sc), toggleLabel, sc, sc, 0);
    
    if (hoverToggle && click)
    {
        bs_pending_empty = bs_show_empty ? 0 : 1;
        click = false;
    }
}

var bodyTop = tabRowY + lh + (pad * 0.6);
var footerH = lh * 1.2;
var bodyBottom = (py + ph) - pad - footerH;
draw_set_color(colLine);
draw_rectangle(px + pad, bodyTop - (pad * 0.3), (px + pw) - pad, bodyTop - (pad * 0.3), false);
var listX = px + pad;
var listW = clamp(pw * 0.34, 16 * u, 26 * u);
var listRows = max(1, floor((bodyBottom - bodyTop) / lh));
bs_list_rows = listRows;
var listMax = max(0, itemCount - listRows);

if (wheel != 0 && mx >= listX && mx <= (listX + listW) && my >= bodyTop && my <= bodyBottom)
    bs_list_scroll += (wheel * 3);

bs_list_scroll = clamp(bs_list_scroll, 0, listMax);
var tierW = 1.9 * u;

if (itemCount == 0)
{
    draw_set_color(colDim);
    draw_text_transformed(listX + (pad * 0.4), bodyTop + (2 * sc), scr_bs_fit((bs_search != "") ? scr_bs_t("no_match") : scr_bs_t("no_enemies"), listW - pad, sc), sc, sc, 0);
}

for (var v = 0; v < listRows; v++)
{
    var vi = bs_list_scroll + v;
    
    if (vi >= itemCount)
        break;
    
    var item = items[vi];
    var ry = bodyTop + (v * lh);
    
    if (item < 0)
    {
        var famIdx = clamp(-1 - item, 0, 5);
        draw_set_color(colGold);
        draw_text_transformed(listX + (pad * 0.2), ry + (2 * sc), bs_fam_names[famIdx], sc, sc, 0);
        draw_set_color(colDim);
        draw_set_halign(fa_right);
        draw_text_transformed((listX + listW) - pad, ry + (2 * sc), string(scr_bs_at(bs_fam_unl, famIdx, 0)) + "/" + string(scr_bs_at(bs_fam_total, famIdx, 0)), sc, sc, 0);
        draw_set_halign(fa_left);
        draw_set_color(colLine);
        draw_rectangle(listX, (ry + lh) - (2 * sc), (listX + listW) - (pad * 0.5), (ry + lh) - (2 * sc), false);
    }
    else
    {
        var ent = scr_bs_at(bs_entries, item, -1);
        
        if (!is_array(ent))
        {
        }
        else
        {
            var unl = scr_bs_at(bs_e_unl, item, false);
            var hoverRow = mx >= listX && mx <= ((listX + listW) - (pad * 0.5)) && my >= ry && my < (ry + lh);
            
            if (item == bs_sel || hoverRow)
            {
                draw_set_color((item == bs_sel) ? colSel : colPanel);
                draw_rectangle(listX, ry, (listX + listW) - (pad * 0.5), (ry + lh) - 1, false);
            }
            
            draw_set_color(colDim);
            draw_text_transformed(listX + (pad * 0.3), ry + (2 * sc), scr_bs_tf("tier_short", scr_bs_at(ent, 3, 0)), sc * 0.85, sc * 0.85, 0);
            var killText = "";
            var killW = 0;
            
            if (unl)
            {
                var kills = scr_bs_at(bs_e_kills, item, 0);
                var priorKill = scr_bs_at(bs_e_prior, item, false);
                
                if (kills > 0 || priorKill)
                {
                    killText = priorKill ? (string(kills + 1) + "+") : string(kills);
                    killW = (string_width(killText) * sc) + (pad * 0.5);
                    draw_set_color(colGold);
                    draw_set_halign(fa_right);
                    draw_text_transformed((listX + listW) - pad, ry + (2 * sc), killText, sc, sc, 0);
                    draw_set_halign(fa_left);
                }
                
                draw_set_color((item == bs_sel) ? colGold : colText);
                draw_text_transformed(listX + tierW, ry + (2 * sc), scr_bs_fit(scr_bs_at(ent, 0, "?"), listW - tierW - killW - pad, sc), sc, sc, 0);
            }
            else
            {
                draw_set_color(colLocked);
                draw_text_transformed(listX + tierW, ry + (2 * sc), "???", sc, sc, 0);
            }
            
            if (hoverRow && click)
            {
                if (item != bs_sel)
                    bs_pending_sel = item;
                
                click = false;
            }
        }
    }
}

if (listMax > 0)
{
    var barH = bodyBottom - bodyTop;
    var knobH = max(lh, (barH * listRows) / itemCount);
    var knobY = bodyTop + (((barH - knobH) * bs_list_scroll) / listMax);
    draw_set_color(colLine);
    draw_rectangle((listX + listW) - (pad * 0.35), knobY, ((listX + listW) - (pad * 0.35)) + (3 * sc), knobY + knobH, false);
}

var detailX = listX + listW + pad;
var detailW = (px + pw) - pad - detailX;
draw_set_color(colLine);
draw_rectangle(detailX - (pad * 0.5), bodyTop, detailX - (pad * 0.5), bodyBottom, false);
var sel = scr_bs_at(bs_entries, bs_sel, -1);
var picSize = floor(max(0, min(6 * lh, detailW * 0.3)));
var picX = floor((detailX + detailW) - picSize);
var picY = floor(bodyTop);
var headW = max(4 * u, detailW - picSize - pad);

if (!is_array(sel))
{
    draw_set_color(colDim);
    draw_text_transformed(detailX, bodyTop + (2 * sc), scr_bs_fit(scr_bs_t("select"), detailW, sc), sc, sc, 0);
}
else
{
    var dy = bodyTop;
    var selFam = clamp(scr_bs_at(sel, 1, 5), 0, 5);
    var selSub = scr_bs_at(sel, 2, "");
    var selTier = scr_bs_at(sel, 3, 0);
    var famLine = bs_fam_names[selFam] + ((selSub != "" && selSub != bs_fam_names[selFam]) ? (" / " + selSub) : "") + "   " + scr_bs_tf("tier_n", selTier);
    
    if (!scr_bs_at(bs_e_unl, bs_sel, false))
    {
        if (picSize >= (2 * lh))
        {
            draw_set_color(colPanel);
            draw_rectangle(picX, picY, picX + picSize, picY + picSize, false);
            draw_set_color(colLine);
            draw_rectangle(picX, picY, picX + picSize, picY + picSize, true);
            draw_set_color(colLocked);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text_transformed(picX + (picSize / 2), picY + (picSize / 2), "?", sc * 2.5, sc * 2.5, 0);
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
        }
        
        draw_set_color(colLocked);
        draw_text_transformed(detailX, dy, "???", sc * 1.3, sc * 1.3, 0);
        dy += (lh * 1.5);
        draw_set_color(colDim);
        draw_text_transformed(detailX, dy, scr_bs_fit(bs_fam_names[selFam] + "   " + scr_bs_tf("tier_n", selTier), headW, sc), sc, sc, 0);
        dy += (lh * 1.5);
        draw_set_color(colText);
        draw_text_transformed(detailX, dy, scr_bs_fit(scr_bs_t("locked_title"), headW, sc), sc, sc, 0);
        dy += lh;
        draw_set_color(colDim);
        var lockLines = scr_bs_wrap(scr_bs_t("locked_text"), headW, sc);
        var lockCount = array_length(lockLines);
        
        for (var ll = 0; ll < lockCount; ll++)
        {
            draw_text_transformed(detailX, dy, lockLines[ll], sc, sc, 0);
            dy += lh;
        }
    }
    else
    {
        var forms = scr_bs_at(sel, 4, []);
        var formLabels = scr_bs_at(sel, 6, []);
        var formCount = array_length(forms);
        
        if (bs_variant >= formCount || bs_variant < 0)
        {
            bs_variant = 0;
            bs_detail_sig = "";
        }
        
        draw_set_color(colGold);
        draw_text_transformed(detailX, dy, scr_bs_fit(scr_bs_at(sel, 0, "?"), headW, sc * 1.3), sc * 1.3, sc * 1.3, 0);
        dy += (lh * 1.4);
        draw_set_color(colDim);
        draw_text_transformed(detailX, dy, scr_bs_fit(famLine, headW, sc), sc, sc, 0);
        dy += lh;
        var selKills = scr_bs_at(bs_e_kills, bs_sel, 0);
        var killLine = scr_bs_tf("killed", selKills);
        
        if (scr_bs_at(bs_e_prior, bs_sel, false))
            killLine = scr_bs_tf("killed_prior", selKills + 1);
        
        if (formCount > 1)
        {
            var formKills = ds_map_find_value(bs_kills, scr_bs_at(forms, bs_variant, ""));
            killLine += ("   " + (is_numeric(formKills) ? scr_bs_tf("form_kills", formKills) : scr_bs_t("form_unseen")));
        }
        
        draw_set_color(colText);
        draw_text_transformed(detailX, dy, scr_bs_fit(killLine, headW, sc), sc, sc, 0);
        dy += lh;
        
        if (formCount > 1)
        {
            draw_set_color(colDim);
            var formsText = scr_bs_t("forms");
            draw_text_transformed(detailX, dy + (2 * sc), formsText, sc, sc, 0);
            var formIndent = string_width(formsText + " ") * sc;
            var fx = detailX + formIndent;
            
            for (var f = 0; f < formCount; f++)
            {
                var fLabel = string(scr_bs_at(formLabels, f, scr_bs_tf("form_n", f + 1)));
                var fw = min((string_width(fLabel) * sc) + pad, headW - formIndent);
                
                if ((fx + fw) > (detailX + headW) && fx > (detailX + formIndent))
                {
                    fx = detailX + formIndent;
                    dy += (lh + (2 * sc));
                }
                
                var hoverForm = mx >= fx && mx <= (fx + fw) && my >= dy && my <= (dy + lh);
                var formSeen = ds_map_exists(bs_kills, scr_bs_at(forms, f, ""));
                draw_set_color((f == bs_variant) ? colSel : (hoverForm ? colPanel : colBg));
                draw_rectangle(fx, dy, fx + fw, dy + lh, false);
                draw_set_color(colLine);
                draw_rectangle(fx, dy, fx + fw, dy + lh, true);
                draw_set_color((f == bs_variant) ? colGold : (formSeen ? colText : colDim));
                draw_text_transformed(fx + (pad * 0.5), dy + (2 * sc), scr_bs_fit(fLabel, fw - pad, sc), sc, sc, 0);
                
                if (hoverForm && click)
                {
                    if (f != bs_variant)
                        bs_pending_variant = f;
                    
                    click = false;
                }
                
                fx += (fw + (pad * 0.4));
            }
            
            dy += (lh + (pad * 0.5));
        }
        
        if (picSize >= (2 * lh))
        {
            draw_set_color(colPanel);
            draw_rectangle(picX, picY, picX + picSize, picY + picSize, false);
            draw_set_color(colLine);
            draw_rectangle(picX, picY, picX + picSize, picY + picSize, true);
            var pic = scr_bs_pic(bs_sel, bs_variant);
            var picSpr = scr_bs_at(pic, 0, -1);
            
            if (array_length(pic) == 5 && sprite_exists(picSpr))
            {
                var picW = scr_bs_at(pic, 3, 1);
                var picH = scr_bs_at(pic, 4, 1);
                var picInner = picSize - (6 * sc);
                var picScale = scr_bs_pic_scale(picW, picH, picInner, picInner, 6);
                var picDx = floor(picX + ((picSize - (picW * picScale)) / 2));
                var picDy = floor(picY + ((picSize - (picH * picScale)) / 2));
                gpu_set_tex_filter(false);
                scr_bs_draw_part(picSpr, 0, scr_bs_at(pic, 1, 0), scr_bs_at(pic, 2, 0), picW, picH, picDx, picDy, picScale, picX + 1, picY + 1, picX + picSize, picY + picSize);
            }
            else
            {
                draw_set_color(colDim);
                draw_set_halign(fa_center);
                draw_set_valign(fa_middle);
                draw_text_transformed(picX + (picSize / 2), picY + (picSize / 2), scr_bs_fit(scr_bs_t("no_picture"), picSize - (4 * sc), sc), sc, sc, 0);
                draw_set_halign(fa_left);
                draw_set_valign(fa_top);
            }
            
            dy = max(dy, picY + picSize + (pad * 0.5));
        }
        
        draw_set_color(colLine);
        draw_rectangle(detailX, dy, detailX + detailW, dy, false);
        dy += (pad * 0.5);
        var detailSig = string(bs_sel) + "|" + string(bs_variant) + "|" + string(bs_show_empty) + "|" + string(bs_count_ver) + "|" + string(round(detailW)) + "|" + string(bs_zoom);
        
        if (detailSig != bs_detail_sig)
        {
            bs_detail = scr_bs_detail(bs_sel, bs_variant, bs_show_empty, detailW - pad, sc);
            bs_detail_sig = detailSig;
        }
        
        var lines = bs_detail;
        var lineCount = array_length(lines);
        var detailRows = max(1, floor((bodyBottom - dy) / lh));
        var detailMax = max(0, lineCount - detailRows);
        
        if (wheel != 0 && mx >= detailX && mx <= (detailX + detailW) && my >= dy && my <= bodyBottom)
            bs_detail_scroll += (wheel * 3);
        
        bs_detail_scroll = clamp(bs_detail_scroll, 0, detailMax);
        var labelW = min(detailW * 0.55, 20 * u);
        var abIcon = (2 * lh) - (4 * sc);
        
        if (mx >= detailX && mx <= ((detailX + detailW) - pad) && my >= dy && my < bodyBottom)
        {
            var hoverRowIdx = floor((my - dy) / lh);
            var hoverLine = scr_bs_at(lines, bs_detail_scroll + hoverRowIdx, -1);
            
            if (hoverRowIdx < detailRows && is_array(hoverLine))
            {
                var hoverKind = scr_bs_at(hoverLine, 0, 2);
                
                if (hoverKind == 4 || hoverKind == 5)
                    tipKey = string(scr_bs_at(hoverLine, 2, ""));
            }
        }
        
        for (var dl = 0; dl < detailRows; dl++)
        {
            var li = bs_detail_scroll + dl;
            
            if (li >= lineCount)
                break;
            
            var line = lines[li];
            
            if (!is_array(line))
                continue;
            
            var kind = scr_bs_at(line, 0, 2);
            var ly = dy + (dl * lh);
            
            if (kind == 0)
            {
                draw_set_color(colGold);
                draw_text_transformed(detailX, ly + (2 * sc), scr_bs_fit(scr_bs_at(line, 1, ""), detailW, sc), sc, sc, 0);
                draw_set_color(colLine);
                draw_rectangle(detailX, (ly + lh) - (2 * sc), (detailX + detailW) - pad, (ly + lh) - (2 * sc), false);
            }
            else if (kind == 1)
            {
                draw_set_color(colDim);
                draw_text_transformed(detailX + (pad * 0.5), ly + (2 * sc), scr_bs_fit(scr_bs_at(line, 1, ""), labelW - pad, sc), sc, sc, 0);
                draw_set_color(colText);
                draw_text_transformed(detailX + labelW, ly + (2 * sc), scr_bs_fit(scr_bs_at(line, 2, ""), detailW - labelW - pad, sc), sc, sc, 0);
            }
            else if (kind == 4 || kind == 5)
            {
                var abKey = string(scr_bs_at(line, 2, ""));
                
                if (abKey != "" && abKey == tipKey && (kind == 4 || dl == 0))
                {
                    draw_set_color(colPanel);
                    draw_rectangle(detailX, ly, (detailX + detailW) - pad, min(ly + (((kind == 4) ? 2 : 1) * lh), bodyBottom) - 1, false);
                }
                
                var iconX = floor(detailX + (pad * 0.5));
                var textX = iconX + abIcon + (pad * 0.5);
                
                if (kind == 4 || dl == 0)
                {
                    var iconTop = floor((kind == 4) ? (ly + (2 * sc)) : ((ly - lh) + (2 * sc)));
                    var frameTop = max(iconTop, dy);
                    var frameBottom = min(iconTop + abIcon, bodyBottom);
                    
                    if (frameBottom > frameTop)
                    {
                        draw_set_color(colBg);
                        draw_rectangle(iconX, frameTop, iconX + abIcon, frameBottom, false);
                        draw_set_color(colLine);
                        draw_rectangle(iconX, frameTop, iconX + abIcon, frameBottom, true);
                    }
                    
                    var abSpr = scr_bs_at(scr_bs_skill_info(abKey, ""), 0, -1);
                    
                    if (sprite_exists(abSpr))
                    {
                        var iconW = sprite_get_width(abSpr);
                        var iconH = sprite_get_height(abSpr);
                        var iconScale = scr_bs_pic_scale(iconW, iconH, abIcon - (2 * sc), abIcon - (2 * sc), 8);
                        gpu_set_tex_filter(false);
                        scr_bs_draw_part(abSpr, 0, 0, 0, iconW, iconH, floor(iconX + ((abIcon - (iconW * iconScale)) / 2)), floor(iconTop + ((abIcon - (iconH * iconScale)) / 2)), iconScale, iconX + 1, max(dy, iconTop + 1), iconX + abIcon, min(bodyBottom, iconTop + abIcon));
                    }
                }
                
                draw_set_color((kind == 4) ? colText : colDim);
                draw_text_transformed(textX, ly + (2 * sc), scr_bs_fit(scr_bs_at(line, 1, ""), (detailX + detailW) - pad - textX, sc), sc, sc, 0);
            }
            else
            {
                draw_set_color((kind == 3) ? colDim : colText);
                draw_text_transformed(detailX + ((kind == 2) ? (pad * 0.5) : 0), ly + (2 * sc), scr_bs_fit(scr_bs_at(line, 1, ""), detailW - pad, sc), sc, sc, 0);
            }
        }
        
        if (detailMax > 0)
        {
            var dBarH = bodyBottom - dy;
            var dKnobH = max(lh, (dBarH * detailRows) / lineCount);
            var dKnobY = dy + (((dBarH - dKnobH) * bs_detail_scroll) / detailMax);
            draw_set_color(colLine);
            draw_rectangle((detailX + detailW) - (pad * 0.4), dKnobY, ((detailX + detailW) - (pad * 0.4)) + (3 * sc), dKnobY + dKnobH, false);
        }
    }
}

var fy = (py + ph) - pad - footerH;
draw_set_color(colLine);
draw_rectangle(px + pad, fy, (px + pw) - pad, fy, false);
draw_set_color(colDim);
draw_text_transformed(px + pad, fy + (4 * sc), scr_bs_fit(scr_bs_tf("footer", keyName), pw - (2 * pad), sc * 0.9), sc * 0.9, sc * 0.9, 0);

if (tipKey != "")
{
    var tipForms = scr_bs_at(scr_bs_at(bs_entries, bs_sel, []), 4, []);
    var tipFormCount = is_array(tipForms) ? array_length(tipForms) : 0;
    var tipForm = (tipFormCount > 0) ? string(scr_bs_at(tipForms, clamp(bs_variant, 0, tipFormCount - 1), "")) : "";
    var tip = scr_bs_skill_info(tipKey, tipForm);
    var tipPad = pad * 0.6;
    var tipInner = max(8 * u, min(30 * u, gw * 0.5) - (2 * tipPad));
    var tipSig = tipForm + ">" + tipKey + "|" + string(round(tipInner)) + "|" + string(sc);
    
    if (tipSig != bs_tip_sig)
    {
        var tipDesc = string(scr_bs_at(tip, 2, ""));
        
        if (tipDesc == "")
            tipDesc = scr_bs_t("no_desc");
        
        bs_tip_lines = scr_bs_rich_wrap(tipDesc, tipInner, sc, colText);
        bs_tip_sig = tipSig;
    }
    
    var tipLines = bs_tip_lines;
    var tipCount = is_array(tipLines) ? array_length(tipLines) : 0;
    var tipName = string(scr_bs_at(tip, 1, tipKey));
    var tipKind = string(scr_bs_at(tip, 3, ""));
    var tipNote = (scr_bs_at(tip, 4, 0) > 0) ? scr_bs_t("tip_x") : "";
    var tipBase = (scr_bs_at(tip, 5, 0) > 0) ? scr_bs_t("tip_base") : "";
    var contentW = max(string_width(tipName) * sc * 1.1, string_width(tipKind) * sc, string_width(tipNote) * sc * 0.9, string_width(tipBase) * sc * 0.9);
    
    for (var tl = 0; tl < tipCount; tl++)
        contentW = max(contentW, scr_bs_at(scr_bs_at(tipLines, tl, []), 1, 0));
    
    contentW = min(contentW, tipInner);
    var tipW = contentW + (2 * tipPad);
    var tipH = (2 * tipPad) + (lh * 1.2) + ((tipKind != "") ? lh : 0) + (pad * 0.4) + (tipCount * lh) + ((tipBase != "") ? lh : 0) + ((tipNote != "") ? lh : 0);
    var tipX = mx + (16 * sc);
    
    if ((tipX + tipW) > (gw - 4))
        tipX = mx - (12 * sc) - tipW;
    
    tipX = floor(clamp(tipX, 4, max(4, gw - tipW - 4)));
    var tipY = my + (16 * sc);
    
    if ((tipY + tipH) > (gh - 4))
        tipY = gh - 4 - tipH;
    
    tipY = floor(max(4, tipY));
    draw_set_alpha(0.97);
    draw_set_color(colBg);
    draw_rectangle(tipX, tipY, tipX + tipW, tipY + tipH, false);
    draw_set_alpha(1);
    draw_set_color(colGold);
    draw_rectangle(tipX, tipY, tipX + tipW, tipY + tipH, true);
    var ty = tipY + tipPad;
    draw_text_transformed(tipX + tipPad, ty, scr_bs_fit(tipName, contentW, sc * 1.1), sc * 1.1, sc * 1.1, 0);
    ty += (lh * 1.2);
    
    if (tipKind != "")
    {
        draw_set_color(colDim);
        draw_text_transformed(tipX + tipPad, ty, scr_bs_fit(tipKind, contentW, sc), sc, sc, 0);
        ty += lh;
    }
    
    draw_set_color(colLine);
    draw_rectangle(tipX + tipPad, ty + (pad * 0.15), (tipX + tipW) - tipPad, ty + (pad * 0.15), false);
    ty += (pad * 0.4);
    
    for (var tl2 = 0; tl2 < tipCount; tl2++)
    {
        if ((ty + lh) > gh)
            break;
        
        var tipPieces = scr_bs_at(scr_bs_at(tipLines, tl2, []), 0, []);
        var pieceCount = is_array(tipPieces) ? array_length(tipPieces) : 0;
        
        for (var tp = 0; tp < pieceCount; tp++)
        {
            var piece = tipPieces[tp];
            
            if (!is_array(piece))
                continue;
            
            draw_set_color(scr_bs_at(piece, 1, colText));
            draw_text_transformed(tipX + tipPad + scr_bs_at(piece, 2, 0), ty, string(scr_bs_at(piece, 0, "")), sc, sc, 0);
        }
        
        ty += lh;
    }
    
    if (tipBase != "" && (ty + lh) <= gh)
    {
        draw_set_color(colDim);
        draw_text_transformed(tipX + tipPad, ty + (2 * sc), scr_bs_fit(tipBase, contentW, sc * 0.9), sc * 0.9, sc * 0.9, 0);
        ty += lh;
    }
    
    if (tipNote != "" && (ty + lh) <= gh)
    {
        draw_set_color(colDim);
        draw_text_transformed(tipX + tipPad, ty + (2 * sc), scr_bs_fit(tipNote, contentW, sc * 0.9), sc * 0.9, sc * 0.9, 0);
    }
}

draw_set_font(prevFont);
draw_set_color(prevColor);
draw_set_alpha(prevAlpha);
draw_set_halign(prevHalign);
draw_set_valign(prevValign);
