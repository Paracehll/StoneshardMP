dialog_id = undefined;
topic = undefined;
string_counter = 0;
text_col = make_color_rgb(154, 154, 154);

with (o_cutscene_controller)
    event_user(0);

snd = -4;
script = -4;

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
