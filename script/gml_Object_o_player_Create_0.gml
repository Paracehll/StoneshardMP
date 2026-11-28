event_inherited();
blink_has = true;
spd = 14;
force_move = false;
_image_index = 0;
buffs_is_change = true;
armor = -4;
armorHead = -4;
is_agred_npc = false;
is_player_ancestor = true;
sound_emitter = audio_emitter_create();

if (scr_globaltile_get("room_type") == "r_Brynn_NW")
    scr_steam_achivment("City_of_Gold");

with (o_enemyTransitionsController)
    event_user(2);

testlist = __dsDebuggerListCreate();
time_period = 0;
bodyArrayTargetCounter = 0;
forceAllTurn = true;
shadow_spr = 1981;
enemy_iteration = 0;
first_turn = true;
previous_turn = 0;
special_death_sound = 884;
deactivated_array = [];
dont_stop_me_now = false;
create_corpse = true;
faction_key = "Player";
faction = "Player";
turn_count = 0;
spritesurf = -4;
buffer_buff_data = __dsDebuggerMapCreate();
buffer_buff_list = __dsDebuggerListCreate();
buffer_inv_data = __dsDebuggerMapCreate();
id_name = "Player";
subfaction_key = id_name;
Drawpath = path_add();
context_target_id = -4;
is_stone_floor = false;
Flaying_Modifier = 1;
LVL = 1;
start_x = x;
start_y = y;
last_skill = -4;
is_see_enemy = false;
Damage_Received = 100;
bmax_hp = 0;
force_stop = false;
mainHitChance = 0;
offHitChance = 0;
mainCRTD = 0;
offCRTD = 0;
mainCRT = 0;
offCRT = 0;
mainArmorDamage = 0;
offArmorDamage = 0;
mainArmorPiercing = 0;
offArmorPiercing = 0;
mainLifesteal = 0;
offLifesteal = 0;
mainManasteal = 0;
offManasteal = 0;
mainBodyDamage = 0;
offBodyDamage = 0;
mainBleed = 0;
offBleed = 0;
mainSlaying = 0;
offSlaying = 0;
mainDaze = 0;
offDaze = 0;
mainKnockback = 0;
offKnockback = 0;
mainStun = 0;
offStun = 0;
mainImmob = 0;
offImmob = 0;
mainWD = 0;
offWD = 0;
mainFMB = 0;
offFMB = 0;
Trade_Favorability = 0;
bVSN = 12;
currentVSN = 12;
psy_enemy_count = 0;
psy_enemy_stronger_count = 0;

if (!instance_exists(oCamera))
    instance_create_depth(x, y, 0, oCamera);

scr_camera_set_target(id, false);
frame = 0;
skills_array = [];
turn_done = true;
is_surrender = false;
enemylist = __dsDebuggerListCreate();
target_x = scr_round_cell(mouse_x);
target_y = scr_round_cell(mouse_y);
target = -1;
enemy_array = 3805;
way_diss = 0;
path = -1;
o_controller.final_generation = true;
lock_movement = false;
instance_create_depth(x, y, 0, o_floor_target);
alarm[0] = room_speed / 5;
image_speed = 0;
image_index = 0;
head = 0;
xp_mul = 0;
typeID = "human";
is_enemy = true;
in_battle = 0;
drawpath = path_add();
drawpath2 = path_add();
end_turn = true;
bleed_voice_tag = "bleeding";
type = "";
hunger = 0;
MP_Restoration = 0;
MP = 10;
max_mp = MP;
Body_Parts_map = __dsDebuggerMapDestroy(Body_Parts_map);
Body_Parts_map = ds_map_find_value(global.characterDataMap, "Body");
psyData = ds_map_find_value(global.characterDataMap, "psyData");
lock_attack = __dsDebuggerListDestroy(lock_attack);
lock_turn = __dsDebuggerListDestroy(lock_turn);
lock_items = __dsDebuggerListDestroy(lock_items);
lock_skills = __dsDebuggerListDestroy(lock_skills);
lock_regen = __dsDebuggerListDestroy(lock_regen);
lock_spells = __dsDebuggerListDestroy(lock_spells);
lock_mana_regen = __dsDebuggerListDestroy(lock_mana_regen);
inversion = __dsDebuggerListDestroy(inversion);
lock_attack = ds_map_find_value(global.characterDataMap, "lock_attack");
lock_turn = ds_map_find_value(global.characterDataMap, "lock_turn");
lock_items = ds_map_find_value(global.characterDataMap, "lock_items");
lock_skills = ds_map_find_value(global.characterDataMap, "lock_skills");
lock_regen = ds_map_find_value(global.characterDataMap, "lock_regen");
inversion = ds_map_find_value(global.characterDataMap, "inversion");
lock_spells = ds_map_find_value(global.characterDataMap, "lock_spells");
lock_mana_regen = ds_map_find_value(global.characterDataMap, "lock_mana_regen");
Block_RecoveryStatus = ds_map_find_value(global.characterDataMap, "Block_RecoveryStatus");
Fire_Damage_Progress = ds_map_find_value(global.characterDataMap, "Fire_Damage_Progress");
Shock_Damage_Progress = ds_map_find_value(global.characterDataMap, "Shock_Damage_Progress");
Poison_Damage_Progress = ds_map_find_value(global.characterDataMap, "Poison_Damage_Progress");
Frost_Damage_Progress = ds_map_find_value(global.characterDataMap, "Frost_Damage_Progress");
Caustic_Damage_Progress = ds_map_find_value(global.characterDataMap, "Caustic_Damage_Progress");
Arcane_Damage_Progress = ds_map_find_value(global.characterDataMap, "Arcane_Damage_Progress");
Unholy_Damage_Progress = ds_map_find_value(global.characterDataMap, "Unholy_Damage_Progress");
Sacred_Damage_Progress = ds_map_find_value(global.characterDataMap, "Sacred_Damage_Progress");
Psionic_Damage_Progress = ds_map_find_value(global.characterDataMap, "Psionic_Damage_Progress");
scr_classInit("text");
__dsDebuggerListClear(buffs);

with (c_abstract_states)
{
    if (instance_exists(target))
    {
        if (is_player(target))
        {
            ds_list_add(other.buffs, id);
            
            if (!instance_exists(owner))
                owner = target;
        }
    }
}

if (global.floor_counter == 0)
{
    with (scr_instance_exists_in_list(5929))
    {
        if (duration == -1)
            instance_destroy();
    }
    
    with (scr_instance_exists_in_list(2078))
    {
        if (duration == -1)
            instance_destroy();
    }
}

if (global.floor_counter > 0)
{
    if (!instance_exists(o_enemy_death_observer))
        instance_create_depth(x, y, 0, o_enemy_death_observer);
}

scr_atr_calc(5376);
var _hp = scr_atr("HP");
var _mp = scr_atr("MP");

if (__is_undefined(_hp))
{
    _hp = max_hp;
    scr_atr_set("HP", _hp);
}

if (__is_undefined(_mp))
{
    _mp = max_mp;
    scr_atr_set("MP", _mp);
}

HP = _hp;
MP = _mp;
weapon = "weapon";
MagDEF = 0;
RegHP = 1;
RegMP = 1;
trap_find = 0;
sec_hp = HP;
sec_hp2 = HP;
sec_mp = MP;
sec_mp2 = MP;
sec_backfire = Backfire_Damage;
sec_backfire2 = Backfire_Damage;
sec_block = Block_Power;
sec_block2 = Block_Power;
locdiss = 1;
snd_step = __dsDebuggerListCreate();
metal_step = __dsDebuggerListCreate();
light_metal_step = __dsDebuggerListCreate();
leather_step = __dsDebuggerListCreate();
cloth_step = __dsDebuggerListCreate();
mud_step = __dsDebuggerListCreate();
grass_step = __dsDebuggerListCreate();
stone_step = __dsDebuggerListCreate();
snow_step = __dsDebuggerListCreate();
wood_step = __dsDebuggerListCreate();
water_step = __dsDebuggerListCreate();
water_swim = __dsDebuggerListCreate();
__dsDebuggerListClear(snd_step);
scr_add_sound_list(grass_step, 1676, 8);
scr_add_sound_list(stone_step, 1668, 8);
scr_add_sound_list(snow_step, 1663, 5);
scr_add_sound_list(mud_step, 1658, 5);
scr_add_sound_list(wood_step, 1685, 8);
scr_add_sound_list(snd_step, 1620, 7);
scr_add_sound_list(metal_step, 1648, 8);
scr_add_sound_list(leather_step, 1636, 8);
scr_add_sound_list(light_metal_step, 66, 8);
scr_add_sound_list(cloth_step, 1628, 8);
scr_add_sound_list(water_step, 405, 8);
scr_add_sound_list(water_swim, 2192, 8);
hey_sound = __dsDebuggerListCreate();
ds_list_add(hey_sound, 1576, 1578, 1579, 1580, 1581, 1582);
ds_list_add(emo_sound, 1572, 1573, 1574, 1575);
ds_list_add(cought_list, 1252, 1253, 1254, 1255);
trails = __dsDebuggerListCreate();
next_step = 0;
audio_listener_orientation(-1000, 0, 0, 0, 1, 0);
alarm[8] = 3;
waterwaveShallowOffset = [0, -4];
waterwaveDeepOffset = [0, 0];

if (instance_exists(o_waterController))
{
    with (instance_create_depth(x, y, 0, o_footwave))
        owner = other.id;
}

ii = 4;
netSize = "default";
netOffset = [0, 0];
netWaterDeepOffset = [1, 12];
netWaterDeepDrawLimit = 29;
is_broke = 0;
turn_available = true;
comaback = false;
instance_create_depth(x, y, 0, o_steam01emitter);

if (scr_atr("HP") > 0)
{
    if (!instance_exists(o_modificatorsMenu))
        scr_guiCreateContainer(global.guiBaseContainerHidden, 1615, 0, 0, 0, 1);
    
    if (!instance_exists(o_skillmenu))
        scr_guiCreateContainer(global.guiBaseContainerHidden, 5790);
    
    if (!instance_exists(o_inventory))
        scr_guiCreateContainer(global.guiBaseContainerHidden, 4748);
    
    if (!instance_exists(o_bottompanel))
        scr_guiCreateContainer(global.guiBaseContainerHidden, 4720);
    
    if (!instance_exists(o_diary))
    {
        with (scr_guiCreateContainer(global.guiBaseContainerHidden, 6758))
        {
            var _diaryTask = ds_map_find_value(global.journalDataMap, "diaryTask");
            var _diaryQuest = ds_map_find_value(global.journalDataMap, "diaryQuest");
            
            if (_diaryTask != -4)
            {
                var _diaryMap = _diaryQuest ? ds_map_find_value(global.questsDataMap, _diaryTask) : scr_contract_get_map(_diaryTask);
                scr_journalDiaryUpdate(_diaryMap, _diaryQuest);
            }
        }
    }
    
    if (!instance_exists(o_health_vignette_effect))
        instance_create_depth(-50, -50, -11120, o_health_vignette_effect);
    
    if (0 || global.playerGridX == -4)
    {
        if (global.locationPreviousFloor != -1)
        {
            switch (room)
            {
                case r_dungeon_generate:
                    scr_actionsLog("location", [scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(scr_prologue_getTitle(), "~w~")]);
                    break;
                
                case r_p_archives:
                    scr_actionsLog((global.locationPreviousFloor == 1) ? "locationAscend" : "locationDescend", [scr_actionsLogGetName(id)]);
                    break;
                
                case r_p_Waterfall:
                    scr_actionsLog((global.locationPreviousFloor == 1) ? "locationAscend" : "locationDescend", [scr_actionsLogGetName(id)]);
                    break;
                
                case r_p_CorruptedChurch:
                    scr_actionsLog("locationAscend", [scr_actionsLogGetName(id)]);
                    break;
            }
        }
    }
    else if (global.locationPreviousFloor != -1)
    {
        if (global.locationPreviousFloor == 0 && global.locationFloor != 0)
            scr_actionsLog("location", [scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(scr_globaltile_dungeon_get("dungeon_name"), "~w~")]);
        else if (global.locationFloor < global.locationPreviousFloor)
            scr_actionsLog("locationAscend", [scr_actionsLogGetName(id)]);
        else if (global.locationFloor > global.locationPreviousFloor)
            scr_actionsLog("locationDescend", [scr_actionsLogGetName(id)]);
    }
}

scr_check_crime_state();
var _caravan_distance = scr_caravanPositionGetDistance(global.playerGridX, global.playerGridY);

if (_caravan_distance == 0)
{
    with (o_db_caravan_cd)
        instance_destroy();
    
    with (o_db_caravan_cd_ko)
        instance_destroy();
    
    var _caravanCooldownTurns = scr_caravanCooldownGetTurns();
    
    if (_caravanCooldownTurns > 0)
    {
        scr_effect_create(3817, _caravanCooldownTurns);
    }
    else
    {
        with (o_db_caravan_cd)
            instance_destroy();
    }
    
    _caravanCooldownTurns = scr_caravanCooldownGetTurns("horseCooldownTimestamp", "horseCooldown");
    
    if (_caravanCooldownTurns > 0)
    {
        scr_effect_create(8383, _caravanCooldownTurns);
    }
    else
    {
        with (o_db_caravan_cd_ko)
            instance_destroy();
    }
    
    var _loyalty = scr_caravanFollowerLoyaltyGet();
    
    if (_loyalty >= 300 && scr_instance_exists_item("treasure", "count", true) >= 3)
        scr_steam_achivment("The_Real_Treasure");
    
    if (scr_caravanFollowerNumber() == 3)
        scr_steam_achivment("Full_House");
    
    scr_caravanUpgradesCheckPimpMyRide();
}
else
{
    with (o_db_caravan_cd)
        instance_destroy();
    
    with (o_db_caravan_cd_ko)
        instance_destroy();
}

if (!instance_exists(o_b_caravan_flag) && scr_caravanUpgradeIsOpen("Flagpole"))
    scr_effect_create(3716, 1);

if (room == r_house01inside_Child_2 || room == r_house02inside || room == r_villagehall01inside || room == r_villagehalljail || room == r_stablesside || room == r_stablesmain || room == r_Blacksmith01inside || room == r_Tailor01inside || room == r_barn04 || room == r_mannshirecastle01floor || room == r_mannshirecastle00floor || room == r_mannshirecastle00floor || room == r_tavernmannshireinside1floor || room == r_tavernmannshireinsidecellar || room == r_Mannshirehouse01inside1floor || room == r_Mannshirehouse02inside || room == r_Mannshirehouse04inside || room == r_mannshiresmithinside || room == r_mannshirevinerybarn01 || room == r_mannshirevineryhouse02inside || room == r_taverninside1floor)
    is_stone_floor = true;

xPreviousTurn = x / 26;
yPreviousTurn = y / 26;
all_money = 0;

if (scr_characterStatsGetValue("healthLowest") == 0)
    scr_characterStatsUpdateAdd("healthLowest", 100);

prev_mouse_path_x = 0;
prev_mouse_path_y = 0;
prev_mouse_path_player_x = 0;
prev_mouse_path_player_y = 0;
prev_mouse_path_possible = false;
prev_mouse_path_ignore_time = 20;
prev_mouse_npc = -4;
prev_mouse_on_unit = false;

if (!instance_exists(o_db_crime) && scr_villagePanicGet())
{
    with (o_NPC)
        scr_villagePanicOff();
}

scr_faction_map_add(id);
is_light_recalc_from_player_force = false;

if (!instance_exists(o_shockwave_distortion_effect))
    instance_create_depth(-50, -50, -11001, o_shockwave_distortion_effect);

scr_questItemRetrievalUpdateInfo();

if (!variable_global_exists("speedisother"))
    global.speedisother = 0;

game_set_speed((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40), gamespeed_fps);

if (global.speedToggle == 0)
    global.speedisother = 0;
