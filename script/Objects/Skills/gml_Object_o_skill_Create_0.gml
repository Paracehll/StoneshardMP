if (variable_instance_exists(id, "owner"))
    exit;

event_inherited();
cast_speech = "";
ignore_giant = false;
ignore_stationary = false;
first_turn = true;
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
startcast_sprite_tag = "";
main_spell = -4;
is_moving = false;
is_missile = false;
is_crime = false;
is_disposable = true;
is_lock = false;
is_movement = false;
self_cast = false;
FMB = 0;
cancel_snd = 1761;
loop_sound = -4;
missile_target = 5376;
hoverID = -4;
visible_check = true;
is_enemy_skill = false;
Cooldown_Reduction = 0;
always_visible = false;
last_activated = false;
can_scale_range = false;
delete_in_object = false;
base_range = 1;
mid_text = __dsDebuggerListCreate();
attribute = __dsDebuggerListCreate();
data = __dsDebuggerMapCreate();
type = ds_list_find_value(global.skill_category, 1);
name = "";
branch = "";
type_col = make_colour_rgb(14, 215, 142);
need_info = 0;
info = "";
click_snd = 1287;
cast_snd = -4;
onStart_create = false;
i_id = -4;
class = "spell";
image_speed = 0;
delete_on_line = false;
filter = scr_filter;
state = true;
persistent = true;
damage = 0;
yscale = 0;
map_skills = __dsDebuggerMapCreate();
is_activate = false;
shine_frame = 0;
KD = 0;
xx = 0;
diss = 0;
button = "1";
ico = 0;
skill_active = 1;
select = false;
global.skill_select = false;
global.skill_activate = false;
can_pick = false;
var _owner = object_get_name(object_index) + "_ico";
owner_skill = __asset_get_index(_owner);

if (object_is_ancestor(object_index, o_skill))
{
    on_panel = true;
    scr_guiInteractiveStateUpdate(id, 0, 1, 4, 20, 23);
    scr_guiInteractiveEventUpdate(id, 14);
}
else
{
    on_panel = false;
    start_depth = -12101;
    depth = start_depth;
}

owner = 5376;
number = 0;
target_group = -4;
is_ready = false;
yshift = 50;
is_range = false;
skill = "anything";
maxKD = 0;
bArmor_Piercing = 0;
bSpell_Armor_Piercing = 0;
MPcost = 0;
pointed = "No Target";
range = 100;
spell = 5909;
duration = 0;
target = -4;
main_target = -4;
AOE = 0;
Cast_Time = 1;
ignore_interact = false;
damage_type = "";
Bonus_Range = 0;
Bonus_Damage = 1;
CD_Duration = 1;
indication_enemy = false;
use_count = 1;
max_use = 1;
alarm[2] = 1;
enter = false;
pressed = false;
lock_movement = true;
skill_is_invisible = false;
room_type = __asset_get_index(scr_globaltile_get("room_type"));
tactics_exist = false;
success = false;
is_cancel = true;
MPcostBonus = 1;

if (!object_is_ancestor(object_index, o_skill_passive))
{
    text_map = data;
    passive = false;
}

check_condition = -1;
giant_skill_denied = -4;
is_fumble = false;
is_crit = true;
Miscast_Chance = 0;
Backfire_Damage = 0;
aoe_target = 5376;
skill_extra_validate = [];
cd_delay = false;
is_noise = true;
check_collision = false;
Miscast_Type = "";
skill_single_tile_check = true;
skill_single_tile_check_range = 1;
