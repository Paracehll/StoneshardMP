event_inherited();
key = 18;
was_active = false;
text = "Meditative";
scr_attitude_atr(2);
conditions = true;
conditions_text = ds_list_find_value(global.other_hover, 21);
control_button = 18;
alarm[4] = 1;
escape_button_control = true;
show_log = true;
info = 1;
first_turn = true;
VSN = 1;

with (o_player)
    other.VSN = floor(0.7 * bVSN);

torches_equipped_array = -1;
