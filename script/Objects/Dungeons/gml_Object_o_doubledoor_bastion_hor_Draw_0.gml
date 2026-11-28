sprite_index = !is_execute ? s_doubledoor02_pic : s_doubledoor01_pic_zone;
var _isMeet = position_meeting(mouse_x, mouse_y, id) && alarm[1] <= 0 && is_allow_actions();

with (childDoorIdUp)
{
    diss = other.diss;
    isHiglight = _isMeet;
}

with (childDoorIdDown)
{
    diss = other.diss;
    isHiglight = _isMeet;
}
