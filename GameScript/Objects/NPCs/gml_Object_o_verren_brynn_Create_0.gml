event_inherited();
depth_add = 0;
time_period_night = time_period_day;
name = ds_list_find_value(global.prologue_text, 1);
id_name = "verren_cart";
occupation = "seeker";
avatar = 6773;
show_town = false;
come_to_mannshire = false;
idle_state = false;
ai_script = scr_enemy_choose_state;
dialog_move_key = "";
is_follower = true;
Restock_Time = 12;
scr_create_skill_map("Cleave");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Against_the_Odds");
scr_create_skill_map("Fencer_Stance");
scr_create_skill_map("Fire_Barrage");
dialog_id = "gwynell_answers_verren_found";

if (room == r_GuinnelLab)
    dialog_id = "gwynell_answers_secret_door";
else if (room == r_GuinnelHouse)
    dialog_id = "gwynell_answers_house";
else if (!string_starts_with(room_get_name(room), "r_Brynn"))
    dialog_id = "verren_caravan";

caravan_comm_dialog_id = undefined;
caravan_comm_dialog_rewards = undefined;
xx = xstart;
yy = ystart;
is_quest = true;
x = xx;
y = yy;
draw_x = x;
draw_y = y;
sprite_index = s_VerrenNPC;
idle_spr = sprite_index;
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
