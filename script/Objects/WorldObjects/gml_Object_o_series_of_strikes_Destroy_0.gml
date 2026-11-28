with (mainhand_debuff)
    instance_destroy();

with (offhand_defuff)
    instance_destroy();

event_inherited();

if (is_player(owner))
{
    with (o_player)
    {
        scr_temp_effect_duration(other.object_index, id, "Mainhand_Efficiency", 2);
        scr_temp_effect_duration(other.object_index, id, "Offhand_Efficiency", 2);
    }
}
