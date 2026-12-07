event_inherited();
var _snd = audio_play_sound(snd_rope_climb_1, 3, 0);
scr_steam_achivment("Watch_Me_Rise");
scr_classInit("tiers");

with (c_buff)
    instance_destroy();

with (o_player)
{
    HP = max_hp;
    MP = max_mp;
    scr_bodyPartsConditionChange(id, 100);
}

scr_quest_complete_until("Escape the Dungeon", "Search the Shelves");
