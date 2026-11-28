event_inherited();
instance_destroy(blockGUI);
instance_destroy(background);

with (o_floor_target)
    can_move = true;

with (o_modificatorsMenu)
{
    escMenuActive = false;
    event_user(1);
}

scr_escapeButtonListRemove();
