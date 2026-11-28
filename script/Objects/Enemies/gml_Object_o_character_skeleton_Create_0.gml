event_inherited();
var _bodyPartsArray = [[57, 16, 5888], [57, 59, 5889], [8, 89, 5891], [104, 89, 5890], [8, 145, 5894], [104, 145, 5893]];
var _bodyPartsArrayLength = array_length(_bodyPartsArray);

for (var _i = 0; _i < _bodyPartsArrayLength; _i++)
{
    var _container = scr_guiCreateContainer(id, 85, depth, _bodyPartsArray[_i][0], _bodyPartsArray[_i][1]);
    var _progressbar = scr_guiCreateInteractive(_container, _bodyPartsArray[_i][2], depth - 1);
    var _modificatorsContainer = scr_guiCreateContainer(_container, 85, depth - 1, 0, 10, 1);
    var _injuryModificator = scr_guiCreateInteractive(_modificatorsContainer, 5886, depth - 2);
    var _bleedingModificator = scr_guiCreateInteractive(_modificatorsContainer, 5882, depth - 2);
    var _leechModificator = scr_guiCreateInteractive(_modificatorsContainer, 5883, depth - 2);
    var _modificatorOffsetX = sprite_get_xoffset(s_character_skeleton_leech);
    var _modificatorOffsetY = sprite_get_yoffset(s_character_skeleton_leech);
    scr_guiContainerChildrenSpaceUpdate(_modificatorsContainer, 1);
    scr_guiLayoutOffsetUpdate(_injuryModificator, _modificatorOffsetX, _modificatorOffsetY);
    scr_guiLayoutOffsetUpdate(_bleedingModificator, _modificatorOffsetX, _modificatorOffsetY);
    scr_guiLayoutOffsetUpdate(_leechModificator, _modificatorOffsetX, _modificatorOffsetY);
    
    with (_progressbar)
    {
        skeleton = other.id;
        injuryModificator = _injuryModificator;
        bleedingModificator = _bleedingModificator;
        leechModificator = _leechModificator;
        event_user(0);
    }
}
