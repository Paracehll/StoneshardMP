var _can_drop_loot = can_drop_loot;
can_drop_loot = false;
event_inherited();

if (is_full_destroy && _can_drop_loot && loot_script != -4)
{
    if (((image_index == 0 || image_index == 1 || image_index == 4 || image_index == 5) && !is_two_hand_drop) || (is_two_hand_drop && (image_index == 0 || image_index == 4)))
        script_execute(loot_script);
}
