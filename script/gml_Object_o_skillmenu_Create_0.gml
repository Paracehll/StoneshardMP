event_inherited();
depth = -12100;
alarm[0] = 5;
active = false;
alarm[0] = 5;
position = true;
leftContainerX = adaptiveOffsetX;
leftContainerY = adaptiveOffsetY;
leftContainerWidth = 86;
leftContainerHeight = 275;
rightContainerX = adaptiveOffsetX + 110;
rightContainerY = adaptiveOffsetY;
rightContainerWidth = 163;
rightContainerHeight = 257;
branchSprite = 9502;
branchName = "N/A";
mask = scr_guiCreateSimple(id, 5791, depth - 2);

with (mask)
{
    title = ds_list_find_value(global.skill_menu, 1);
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

if (global.resolution == "2560x1440")
{
    var _extraSize = 10;
    
    with (scr_guiCreateSimple(id, 931, depth + 1, 36, -_extraSize))
    {
        sprite_index = s_point;
        image_xscale = 357 + _extraSize;
        image_yscale = 720 + (_extraSize * 2);
    }
}

scrollbarContainer = scr_guiCreateContainer(id, 85, depth, 88 + adaptiveOffsetX, 13 + adaptiveOffsetY);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX, adaptiveOffsetY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 3);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 3, 89 + adaptiveOffsetX, 2 + adaptiveOffsetY);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 3, 89 + adaptiveOffsetX, 264 + adaptiveOffsetY);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 249;
}

with (scrollbarMask)
{
    image_xscale = 100;
    image_yscale = 275;
}

with (scrollbar)
{
    areaHeight = 275;
    trackHeight = 247;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

leftContainer = scr_guiCreateContainer(id, 85, depth, leftContainerX, leftContainerY, 2, -4, scrollbar);
scr_guiContainerSpaceUpdate(leftContainer, 2, 2, 2, 2);
scr_guiContainerVisibleAreaUpdate(leftContainer, leftContainerWidth, leftContainerHeight);
rightContainer = scr_guiCreateContainer(id, 85, depth, rightContainerX, rightContainerY);
var _metaCategoriesArray = [[5813, 5814, 5815, 5816, 5817, 5819, 5821, 5822, 5823, 5824, 5826, 5827], [5831, 5833, 5841, 5852, 5832, 5839, 5840, 5835, 5836], [5842, 5848, 5843, 5851, 5846, 5847, 5849, 5850]];
var _metaCategoriesArrayLength = array_length(_metaCategoriesArray);
var _metaCategoriesNamesArray = [ds_list_find_value(global.skill_menu, 7), ds_list_find_value(global.skill_menu, 8), ds_list_find_value(global.skill_menu, 9)];
var _categoryWidth = 82;
var _spaceSize = 5;

for (var _i = 0; _i < _metaCategoriesArrayLength; _i++)
{
    var _metaCategoryArray = _metaCategoriesArray[_i];
    var _metaCategoryArrayLength = array_length(_metaCategoryArray);
    var _metaCategoryName = _metaCategoriesNamesArray[_i];
    
    with (scr_guiCreateSimple(leftContainer, 5807, depth - 1))
    {
        name = _metaCategoryName;
        nameWidth = _categoryWidth - (nameOffsetX * 2);
        image_xscale = _categoryWidth;
        image_yscale = scr_stringGetHeightExt(name, nameWidth, global.f_digits) + lineHeight;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    for (var _j = 0; _j < _metaCategoryArrayLength; _j++)
    {
        var _category = _metaCategoryArray[_j];
        
        with (scr_guiCreateInteractive(leftContainer, _category, depth - 1))
        {
            name = ds_map_find_value(global.tier_name, text);
            nameWidth = _categoryWidth - (nameOffsetX * 2);
            image_xscale = _categoryWidth;
            image_yscale = scr_stringGetHeightExt(name, nameWidth) + (nameOffsetY * 2);
            scr_guiSizeUpdate(id, image_xscale, image_yscale);
        }
    }
    
    if ((_i + 1) != _metaCategoriesArrayLength)
    {
        with (scr_guiCreateSimple(leftContainer, 931, depth - 1))
            scr_guiSizeUpdate(id, _categoryWidth, _spaceSize);
    }
}

closeButton = scr_adaptiveCloseButtonCreate(id, depth - 3, 318, 3);
sp = scr_guiCreateInteractive(id, 5856, 0, 112 + adaptiveOffsetX, 260 + adaptiveOffsetY);
