event_inherited();
var _spr = choose("s_guard1", "s_guard2", "s_guard3", "s_guard4", "s_guard5", "s_guard6", "s_guard7");
sprite_index = __asset_get_index(_spr + "_noweapon");
spr = sprite_index;
idle_spr = sprite_index;
default_sprite = idle_spr;
fight_sprite = -4;
avatar = __asset_get_index(_spr + "P");
corpse_sprite = __asset_get_index(_spr + "_dead");
head_sprite = __asset_get_index(_spr + "_head");
ko_sprite = __asset_get_index(_spr + "_ko");
jailed_spr = __asset_get_index(_spr + "_jailed");
can_trade_array = [0, 0, 0, 0];
npc_target = instance_create_depth(x, y, 0, o_NPC_target);
target_array = [npc_target, npc_target, npc_target, npc_target];
bVSN = 10;
VSN = bVSN;
time_period_night = time_period_day;
show_town = false;
have_news = false;
chat = false;
ai_script = scr_enemy_choose_state_npc_prey;

loot_script = function()
{
    scr_loot(69, x, y, 100);
};
