sh_diss = 200;
scr_allturn();

if (text == "")
{
    text = ds_map_find_value_ext(global.book_content, idName, "N/A");
    
    if (string_trim(text) == "")
        text = "N/A";
    
    text = scr_stringInsertLineBreaks(text, start_width, font_type);
    draw_set_font(font_type);
    contentWidth = string_width_ext(text, -1, start_width * 2) / 2;
    var _delimeter = " ";
    
    if (start_width < 170)
    {
        if (!(global.language == 3 || global.language == 11))
        {
            var string_array = tmc_string_split(text, "\n");
            text = "";
            
            for (var i = 1; i <= string_array[0]; i++)
            {
                var _str = string_array[i];
                
                if (string_char_at(_str, 1) != " ")
                    string_insert(" ", _str, 1);
                
                if (string_char_at(_str, string_length(_str)) != " ")
                    _str += " ";
                
                if (i < string_array[0])
                    _str += "\n";
                
                text += _str;
            }
        }
        else
        {
            _delimeter = "\n";
        }
        
        text = scr_string_line_break_height(text, _delimeter, line_height);
        
        if ((array_length(text) % 2) != 0)
            text[array_length(text)] = "";
    }
    
    draw_set_font(global.f_dmg);
}

with (scr_guiCreateContainer(global.guiBaseContainerVisible, skill))
{
    text = other.text;
    font_type = other.font_type;
    parent = other.id;
    width = other.contentWidth;
    pages = array_length(text);
    image_array = other.image_array;
    over_sprite = other.over_sprite;
    
    if (other.skill_sprite != -4)
        sprite_index = other.skill_sprite;
    
    shift_x = other.shift_x;
    buttonOffsetLeft = other.buttonOffsetLeft;
    buttonOffsetRight = other.buttonOffsetRight;
    line_height = other.line_height;
    event_user(14);
}

var _xp = -4;

if (__is_undefined(ds_map_find_value(data, "is_execute")))
{
    if (gain_xp > 0)
        _xp = scr_get_XP(gain_xp);
    
    if (scr_psy_get("BookTime") == 0)
    {
        scr_psy_set("BookTime", 1, "chat");
        scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "book");
    }
}

scr_actionsLogXP("read", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)], _xp);
