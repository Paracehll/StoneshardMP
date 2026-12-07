event_inherited();

if (is_load)
    scr_crossbow_reject_bolt();
else
    scr_crossbow_insert_bolt();

with (object_index)
    is_activate = false;

with (o_aoe_range)
    is_change = false;
