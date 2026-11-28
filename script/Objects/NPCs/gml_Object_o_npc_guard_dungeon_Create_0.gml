event_inherited();
can_trade_array = [1, 1, 1, 1];

with (o_controller)
{
    if (guard_id_point < array_length(guard_id_array))
    {
        other.id_name = guard_id_array[guard_id_point];
        guard_id_point++;
    }
    else
    {
        guard_id_point = 0;
        other.id_name = guard_id_array[guard_id_point];
        guard_id_point++;
    }
}

npc_target = instance_create_depth(x, y, 0, o_NPC_target);
target_array = [npc_target, npc_target, npc_target, npc_target];
bVSN = 10;
VSN = bVSN;
time_period_night = time_period_day;
