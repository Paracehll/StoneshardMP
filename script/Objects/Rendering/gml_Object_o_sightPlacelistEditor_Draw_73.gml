var _alpha = (sin(current_time / 250) + 1) * 0.5;

if (sight != -4)
{
    var _borderLeft = global.cameraX;
    var _borderTop = global.cameraY;
    var _borderRight = _borderLeft + global.cameraWidth;
    var _borderBottom = _borderTop + global.cameraHeight;
    var _cellsX = room_width div 26;
    var _cellsY = room_height div 26;
    var _previousColor = draw_get_color();
    var _previousAlpha = draw_get_alpha();
    draw_set_color(c_white);
    draw_set_alpha(0.25);
    
    for (var _i = 0; _i < _cellsX; _i++)
    {
        for (var _j = 0; _j < _cellsY; _j++)
        {
            var _x = _i * 26;
            var _y = _j * 26;
            
            if (scr_isInBounds(_x, _y, 26, 26, _borderLeft, _borderTop, _borderRight, _borderBottom))
                draw_rectangle(_x, _y, (_x + 26) - 1, (_y + 26) - 1, true);
        }
    }
    
    draw_set_alpha(_previousAlpha);
    draw_set_color(_previousColor);
}

with (o_sight)
{
    if (other.sight == id)
    {
        var _placelistLength = array_length(placelist);
        
        for (var _i = 0; _i < _placelistLength; _i += 2)
            draw_sprite_ext(s_point, 0, (grid_x + placelist[_i]) * 26, (grid_y + placelist[_i + 1]) * 26, 26, 26, 0, c_blue, 0.5);
        
        scr_drawSpriteHighlight(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, 255, 1, 0.3);
    }
    else
    {
        scr_drawSpriteHighlight(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, make_colour_rgb(114, 222, 142), 1 * _alpha, 0.3 * _alpha);
    }
    
    scr_drawText(x, y - 20, object_get_name(object_index) + "\n" + text, 16777215, 1, 2);
}

var _hint = "Наведение на достопримечательность + ПКМ - активирует редактирование \nАктивированная достопримечательность + ЛКМ - добавление / удаление ячейки \nСтрелки влево-вправо - выбор текста\n\nКаждое изменение обновляет код в буфере обмена";
var _hintHeight = scr_stringGetHeight(_hint);
var _textX = global.cameraX + (global.cameraWidth / 2);
var _textY = (global.cameraY + global.cameraHeight) - _hintHeight - 10;
scr_drawText(_textX, _textY, _hint, 16777215, 1, 0, global.f_dmg, 0.5, 0.5 + (0.5 * (sight == -4)));
