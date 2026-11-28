function scr_bs_pic_of(arg0)
{
    var objName = arg0;
    
    if (!is_string(objName) || objName == "")
        return [];
    
    if (!scr_bs_is_map(bs_sprdata))
        bs_sprdata = scr_bs_pair_map(scr_bs_sprite_data());
    
    var line = ds_map_find_value(bs_sprdata, objName);
    
    if (is_string(line))
    {
        var bar = string_pos("|", line);
        var sprName = (bar > 1) ? string_copy(line, 1, bar - 1) : line;
        var spr = asset_get_index(sprName);
        
        if (sprite_exists(spr) && sprite_get_name(spr) == sprName)
        {
            var sw = sprite_get_width(spr);
            var sh = sprite_get_height(spr);
            var nums = scr_bs_split(string_delete(line, 1, bar), ",", false);
            var vals = [];
            var valid = array_length(nums) == 6;
            
            for (var i = 0; i < 6 && valid; i++)
            {
                var txt = string_trim(string(nums[i]));
                
                if (txt == "" || string_digits(txt) != txt)
                    valid = false;
                else
                    vals[i] = real(txt);
            }
            
            if (valid && vals[0] == sw && vals[1] == sh && vals[2] <= vals[4] && vals[3] <= vals[5] && vals[4] < sw && vals[5] < sh)
                return [spr, vals[2], vals[3], (vals[4] - vals[2]) + 1, (vals[5] - vals[3]) + 1];
            
            if (sw >= 4 && sh >= 4)
                return [spr, 0, 0, sw, sh];
        }
    }
    
    var obj = asset_get_index(objName);
    
    if (object_exists(obj) && object_get_name(obj) == objName)
    {
        var objSpr = object_get_sprite(obj);
        
        if (sprite_exists(objSpr))
        {
            var ow = sprite_get_width(objSpr);
            var oh = sprite_get_height(objSpr);
            
            if (ow >= 4 && oh >= 4)
                return [objSpr, 0, 0, ow, oh];
        }
    }
    
    return [];
}
