function scr_fontsUpdate()
{
    __show_debug_message("FONTS UPDATE LANG: " + string(global.language));
    font_add_enable_aa(false);
    global.charsLineStartExclusives = "";
    global.charsLineEndExclusives = "";
    
    if (global.language == 3 || global.language == 12)
    {
        __show_debug_message("langCH or langKOR selected");
        
        if (global.f_dmgCH == -4)
            global.f_dmgCH = scr_fontAdd("StoneshardFont_CH.ttf", 12);
        
        if (global.f_digitsCH == -4)
            global.f_digitsCH = scr_fontAdd("StoneshardFont_CH.ttf", 15);
        
        if (global.f_LocationNameCH == -4)
            global.f_LocationNameCH = scr_fontAdd("StoneshardFont_CH.ttf", 26);
        
        global.f_dmg = global.f_dmgCH;
        global.f_digits = global.f_digitsCH;
        global.f_LocationName = global.f_LocationNameCH;
        
        if (global.language == 3)
        {
            global.charsLineStartExclusives = "·、，。！？》”）：；…";
            global.charsLineEndExclusives = "—《“（";
        }
    }
    else if (global.language == 11)
    {
        __show_debug_message("langJP selected");
        
        if (global.f_dmgJP == -4)
            global.f_dmgJP = scr_fontAdd("StoneshardFont_JP.ttf", 12);
        
        if (global.f_digitsJP == -4)
            global.f_digitsJP = scr_fontAdd("StoneshardFont_JP.ttf", 15);
        
        if (global.f_LocationNameJP == -4)
            global.f_LocationNameJP = scr_fontAdd("StoneshardFont_JP.ttf", 26);
        
        global.f_dmg = global.f_dmgJP;
        global.f_digits = global.f_digitsJP;
        global.f_LocationName = global.f_LocationNameJP;
        global.charsLineStartExclusives = ")]｝〕〉》」』】〙〗〟'\"｠»‐゠–〜？！?!・、:;,。.";
        global.charsLineEndExclusives = "([｛〔〈《「『【〘〖〝'\"｟«—…‥";
    }
    else
    {
        __show_debug_message("langEU selected");
        global.f_dmg = 0;
        global.f_digits = 1;
        global.f_LocationName = 2;
    }
    
    global.f_dmg_height = scr_stringGetHeight(" ", global.f_dmg);
    global.f_digits_height = scr_stringGetHeight(" ", global.f_digits);
    global.f_LocationName_height = scr_stringGetHeight(" ", global.f_LocationName);
    draw_set_font(global.f_dmg);
}
