event_inherited();

if (instance_exists(bountyAbandonButton))
    instance_destroy(bountyAbandonButton);

bountyAbandonButton = -4;
var _buttons = [mapButton, mapButtonDebugFail, mapButtonDebugNext];
var _size = array_length(_buttons);

for (var i = 0; i < _size; i++)
{
    if (_buttons[i] != -4)
    {
        instance_destroy(_buttons[i]);
        _buttons[i] = -4;
    }
}
