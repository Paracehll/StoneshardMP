is_turn = false;
player_position_max = 10;
player_x = __dsDebuggerListCreate();
player_y = __dsDebuggerListCreate();

for (var i = 0; i < player_position_max; i++)
{
    ds_list_add(player_x, 0);
    ds_list_add(player_y, 0);
}

player_move_value = 0;
