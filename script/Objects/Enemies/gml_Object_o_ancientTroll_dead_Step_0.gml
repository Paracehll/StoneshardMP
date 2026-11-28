event_inherited();
var _scale_x = sign(image_xscale);

if (placelist_scale != _scale_x)
{
    var _count = array_length(placelist);
    
    for (var i = 0; i < _count; i += 2)
        placelist[i] = -placelist[i];
    
    placelist_scale = _scale_x;
}
