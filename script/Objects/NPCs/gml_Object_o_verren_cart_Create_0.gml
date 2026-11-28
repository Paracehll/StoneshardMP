sprite_index = s_VerrenNPC;
event_inherited();
depth_add = -30;
idle_spr = sprite_index;
name = ds_list_find_value(global.prologue_text, 1);
id_name = "verren_cart";
occupation = "seeker";
avatar = 6773;
show_town = false;
come_to_mannshire = false;
idle_state = false;
ai_script = scr_enemy_choose_state;
dialog_move_key = "";
xx = xstart;
yy = ystart;
x = xx;
y = yy;
draw_x = x;
draw_y = y;

with (npc_target)
    npc_sprite = 7160;

can_trade_array = [0, 0, 0, 0];
voice_tag_crimeKill = "";
voice_tag_admiration = "";
voice_tag_amity = "";
voice_tag_crimeAlarm = "";
voice_tag_crimeBrawl = "";
voice_tag_crimeGeneric = "";
voice_tag_crimeKill = "";
voice_tag_crimeTheft = "";
voice_tag_dislike = "";
voice_tag_hatred = "";
voice_tag_neutral = "";
voice_tag_respect = "";
dialog_id = "osbrook_verren_cart";
