event_inherited();
size = "tiny";
scr_material_wood();
isQuest = false;
alarm[3] = 2;
HP = 125;
in_grid = true;
is_crime_door = false;
x = xstart;
y = ystart;

try
{
    ds_grid_set(o_controller.posgrid, x / 26, y / 26, id);
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}

var _tier = scr_globaltile_dungeon_get("dungeon_tier");

if (_tier == -4)
{
    var _mapZone = scr_globaltile_get("MapZone");
    var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
    _tier = _tierRange.Min;
}

LVL = _tier;
depth = -y;
image_index = 0;
is_execute = false;
image_speed = 0;
alpha = 0.001;
diss = 0;
ediss = 0;
is_life = false;
drawdir = 0;
xx = x;
yy = y;
destroyed = false;
count = 0;
inside_particles = 5742;
drawdir = 0;
is_lock = 1;
grid_x = x div 26;
grid_y = y div 26;
name = ds_list_find_value(global.inv_text, 3);
sound_open = 1702;
sound_close = 1700;
highsign = -4;
loot_script = scr_loot_from_tables;
loot_script_key = "";
loot_script_tier = 0;
loot_list = __dsDebuggerListCreate();
scr_cursorInteractionSpriteContainer();
