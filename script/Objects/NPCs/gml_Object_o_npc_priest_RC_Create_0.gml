event_inherited();
var _is_melee = scr_dialogue_complete("__blacktablet_priestgavecrossbow_flag");
scr_param("Priest Roadside Chapel");
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
id_name = "roadsidecemetry_priest";
name = ds_list_find_value(global.npc_constant_name, 147);
occupation = "priest_RC";
can_trade_array = [1, 1, 0, 0];
chat = false;
show_faction = false;
show_town = false;
cutscene_shot_crossbow = false;
ai_script = scr_enemy_choose_state;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "H1", "H1", "H2");
myfloor = "H1";
myfloor_counter = "H1";
dialog_id = "crossroad_chapel_priest";
extra_dialogue_available = false;
prayer_speech_cooldown = 0;
ritual_tabula_visible = false;

postTakeDamage = function(arg0)
{
    if (scr_npc_get_global_info("ritual_active"))
    {
        if (is_player(arg0) || instance_is(arg0, 4563))
            exit;
        
        scr_random_speech("blackTabletRitualAttacked", -4, id);
        prayer_speech_cooldown = 5;
    }
};

ammoCount = 40;
scr_enemy_range_define();
reload = true;
crossbowIsLoaded = false;
isCrossbowmanEnemy = true;
arrowTypeSprite = 4789;
arrowTypeUsed = 5302;
arrowTypeDrop = 4552;
var _melee_skill_set = _is_melee ? UnknownEnum.Value_0 : UnknownEnum.Value_2;
scr_create_skill_map("Seize_the_Initiative");

if (!_is_melee)
{
    scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
    scr_create_skill_map("Long_Range_Shot", UnknownEnum.Value_1);
    scr_create_skill_passive(6573, UnknownEnum.Value_1);
    scr_create_skill_passive(6496, UnknownEnum.Value_1);
    scr_create_skill_passive(6499, UnknownEnum.Value_1);
}

scr_create_skill_map("Cleave", _melee_skill_set);
scr_create_skill_map("Advance", _melee_skill_set);
scr_create_skill_passive(6436, _melee_skill_set);
scr_enemy_create_invisible_consum(6185, 100, 2);
scr_enemy_create_invisible_consum(6186, 100, 1);

loot_script = function()
{
    if (!scr_dialogue_complete("__blacktablet_priestgavecrossbow_flag"))
    {
        range = irandom_range(30, 60);
        
        with (scr_weapon_loot("Priest Crossbow", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "sword"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_loot(2689, x, y, 100);
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReachCrypt") == -1)
        scr_loot(1729, x, y, 100);
    
    if (scr_dialogue_complete("blackTabletRitual01") && (room == r_RoadsideCemetery_Chapel || room == r_RoadsideCemetery_Chapel_floor2 || scr_quest_get_progress("BlackTablet", "BlackTablet_WaitForNight") <= 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_PrepareRitual") <= 0) && scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") == -1)
        scr_loot(461, x, y, 100);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 2934, 3694, 7959, 307), x, y, 0.75 * ArmorDurability);
};

dialog_start_condition = function()
{
    return !scr_npc_get_global_info("ritual_active");
};

attack_tolerance = 3;
retreat_voice_tag = "";
voice_tag_crimeAlarm = "";

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_6 = 6
}
