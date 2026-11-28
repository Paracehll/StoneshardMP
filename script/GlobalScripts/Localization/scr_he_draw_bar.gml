function scr_he_draw_bar()
{
    if (gml_Script_scr_he_mode() != 1 || !instance_exists(o_player))
    {
        gml_Script_scr_he_hover_end();
        exit;
    }
    
    var _left = x + 162;
    var _right = x + 497;
    var _top = y;
    var _children = guiChildrenList;
    var _childCount = ds_list_size(_children);
    
    for (var _c = 0; _c < _childCount; _c++)
    {
        var _ch = ds_list_find_value(_children, _c);
        
        if (instance_exists(_ch) && _ch.visible && sprite_exists(_ch.sprite_index))
        {
            var _ct = _ch.y - _ch.sprite_yoffset;
            var _cl = _ch.x - _ch.sprite_xoffset;
            var _cr = _cl + _ch.sprite_width;
            
            if (_ct < _top && _ct > (y - 200) && _cr > _left && _cl < _right)
                _top = _ct;
        }
    }
    
    var _perRow = max(1, floor(((_right - _left) + 4) / 20));
    var _buffs = o_player.buffs;
    var _size = ds_list_size(_buffs);
    var _shown = 0;
    var _hovered = -4;
    var _hx = 0;
    var _hy = 0;
    var _hspr = -1;
    var _hn = 1;
    
    for (var _i = 0; _i < _size; _i++)
    {
        var _b = ds_list_find_value(_buffs, _i);
        var _n = gml_Script_scr_he_group(_b, _buffs, true);
        
        if (_n > 0)
        {
            var _spr = ds_map_find_value(global.he_small, gml_Script_scr_he_key(_b, true));
            
            if (sprite_exists(_spr))
            {
                var _ix = _left + ((_shown % _perRow) * 20);
                var _iy = _top - 20 - ((_shown div _perRow) * 20);
                draw_sprite(_spr, 0, _ix + sprite_get_xoffset(_spr), _iy + sprite_get_yoffset(_spr));
                var _ss = _b.stage_sprite;
                
                if (_n > 1 && sprite_exists(_ss))
                    draw_sprite(_ss, min(_n, sprite_get_number(_ss)) - 1, _ix + 16, _iy + 2);
                
                if (point_in_rectangle(global.guiMouseX, global.guiMouseY, _ix, _iy, _ix + 15, _iy + 15))
                {
                    _hovered = _b;
                    _hx = _ix;
                    _hy = _iy;
                    _hspr = _spr;
                    _hn = _n;
                }
                
                _shown++;
            }
        }
    }
    
    if (_hovered == -4)
    {
        gml_Script_scr_he_hover_end();
        exit;
    }
    
    gml_Script_scr_he_label(_hovered, _hn);
    
    with (_hovered)
    {
        visible = false;
        sprite_index = _hspr;
        image_index = 0;
        x = _hx + sprite_get_xoffset(_hspr);
        y = _hy + sprite_get_yoffset(_hspr);
    }
    
    if (!variable_global_exists("he_hover_owner") || global.he_hover_owner != _hovered || !instance_exists(global.he_hover))
    {
        gml_Script_scr_he_hover_end();
        global.he_hover = scr_hoverCreate(_hovered, _hovered, 4740, [1, 0, 0, -5, 1, 2, 0, 5]);
        global.he_hover_owner = _hovered;
    }
}
