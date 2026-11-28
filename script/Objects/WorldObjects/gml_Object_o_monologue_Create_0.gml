event_inherited();
depth = -12100;
sprite_index = s_dialogue_panel;
maxWidth = 700;
separation = 20;
xx = 0;
yy = 0;
owner = 5376;
dialog_voice = -4;
font_size = scr_stringGetHeight(" ");
string_counter = 0;
text_col = make_color_rgb(149, 121, 106);

with (o_cutscene_controller)
    event_user(0);

snd = -4;
script = -4;
shift_y = 0;
number = 0;
is_activate = true;

with (o_inventory)
    position = 0;

with (o_skillmenu)
    position = 0;

with (o_character_panel)
    position = 0;

with (o_skill)
    is_activate = false;

global.skill_select = false;
global.skill_activate = false;
history_list = __dsDebuggerListCreate();
xx = x;
yy = y;
scr_create_contract_button(scr_player_answer("continue"), "Prologue_Next");
