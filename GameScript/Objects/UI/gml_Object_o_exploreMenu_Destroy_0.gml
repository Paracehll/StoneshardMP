event_inherited();

with (o_inv_slot)
{
    can_pick = true;
    empty = false;
}

with (o_floor_target)
    can_move = true;

with (o_skill_ico)
    event_user(15);

with (o_modificatorsMenu)
{
    exploreMenuActive = false;
    event_user(1);
}

scr_escapeButtonListRemove();
instance_destroy(blockGUI);
instance_destroy(background);
