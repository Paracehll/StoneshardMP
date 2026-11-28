event_inherited();
depth = -12100;

with (o_player)
{
    context_target_id = -4;
    scr_stop_player();
    scr_unitTurnBreak();
}

name = "N/A";
avatar = 6785;
item_in_backpack = false;
story_text = "";
is_npc_save = false;
is_activate = true;
result = -1;
dungeon_name = "";
set_line_story = -4;
snd = -4;
text = "N/A";
full_text = text;
is_text_changed = false;
text_fragment = "";
dialogue_voice = -1;
current_speaker = -4;
claim_reward = false;
previous_text = "";
is_cutscene = false;
dungeon_map = -4;
reward_script = -4;
story_map = -4;
story_key = "";
line_story = 1;
line_story_previous = 1;
line_story_previos_real = 1;
text_array = [];
number = 0;
answer_number = 0;
answer_fragment = "";
text_wrap_number = 0;
text_wrap_max_number = 0;
item = -4;
image_speed = 0;
shift_x = 0;
shift_y = 0;
is_return = false;
previous_answer = "";
is_monologue = false;
block_event = false;
blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);

with (blockGUI)
    show_ui = false;

skill_branch_array = [];
is_rumor_paid = false;
settlement = "";
npc_lines = -4;
cutscene_script = -4;
dialog_id = undefined;
dialog_context_stack = [];
owner = -4;
speaker_instance = -4;
camera_target = -4;
cutscene_sequences = [];
dialogue_ended = false;
is_chat = false;
text_wrap_options = undefined;
text_wrap_npctalk = false;
text_wrap_continue = false;
line_options_extra = [];
options_blocked = {};
options_aliases = {};
text_variables = {};
contract_refs = {};
contract_current = undefined;
contract_dungeon_x = -4;
contract_dungeon_y = -4;
contract_reward = 0;
contract_reward_inc1 = 0;
contract_reward_inc2 = 0;

if (global.inv_select)
{
    with (o_inv_slot)
    {
        if (select)
        {
            scr_item_select(false);
            
            if (!scr_inventory_add(4748))
            {
                event_user(5);
                
                if (equipped && equipped_id)
                    depth = equipped_id.depth - 1;
            }
            
            break;
        }
    }
    
    global.inv_select = false;
}

instance_destroy(o_gui_context);
instance_destroy(o_unit_text);

with (o_open_book)
    event_user(15);

scr_characterMenuClose(true);

with (o_inventory)
    event_user(2);

with (o_stash_inventory)
    event_user(2);

with (o_skillmenu)
    event_user(2);

with (o_skill)
{
    alarm[10] = -1;
    is_activate = false;
}

global.skill_can_cast = false;
global.skill_select = false;
global.skill_activate = false;
