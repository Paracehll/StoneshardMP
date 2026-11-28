scr_guiContainerSpaceUpdate(paramsContainer, 2, 2, 2, 2);
scr_guiLayoutOffsetUpdate(paramsContainer, paramsContainerOffsetLeft);
var _textsListSize = ds_list_size(textsList);

for (var _i = 0; _i < _textsListSize; _i++)
{
    var _valueKey = ds_list_find_value(valuesList, _i);
    
    if (_valueKey == "HEADER")
    {
        with (scr_guiCreateSimple(paramsContainer, 1585))
        {
            text = ds_list_find_value(other.textsList, _i);
            image_xscale = other.paramsWidth;
            image_yscale = 26;
            scr_guiSizeUpdate(id, image_xscale, image_yscale);
        }
    }
    else if (_valueKey == "SPACE")
    {
        with (scr_guiCreateSimple(paramsContainer, 931))
            scr_guiSizeUpdate(id, other.paramsWidth, 6);
    }
    else
    {
        with (scr_guiCreateInteractive(paramsContainer, 5874))
        {
            number = _i;
            image_xscale = other.paramsWidth;
            image_yscale = 12;
            scr_guiSizeUpdate(id, image_xscale, image_yscale);
        }
    }
}
