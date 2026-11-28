wallDepthmod = 10;
is_cave = false;
exitTimeStamp = 0;
inhouse = false;
is_quest_place = false;
can_fight = true;

if (0 || global.playerGridX == -4)
    is_enemy_transition_location = false;
else
    is_enemy_transition_location = true;

show_agred_state = true;
show_thinking = true;
__show_debug_message("Controller create begin");
instance_create_depth(-50, -50, 135, o_background_render);
instance_create_depth(-50, -50, 125, o_background_render);
drawpath = path_add();
rgba[0] = 0.04;
rgba[1] = 0.06;
rgba[2] = 0.14;
rgba[3] = 0.52;
rgba[4] = 0.009;
rgba[5] = 0.011;
rgba[6] = 0;
rgba[7] = 0;
treshold = 1;
fps_counter = 1;
fps_total = 0;
var _resolution = scr_cameraResolutionGet();
var _width = _resolution[0];
var _height = _resolution[1];
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
shine = 0;
Fps_inc = 0;
Fps_summ = fps_real;
alarm[3] = 1;
wallgrid = __dsDebuggerGridCreate(room_width / 26, room_height / 26);
global.noise_debugger = -4;
scr_faction_map_init();
scr_astar_debug_init();
cleangrid = astar_grid_create(0, 0, room_width / 26, room_height / 26, 26, 26);
newgrid = astar_grid_create(0, 0, room_width / 26, room_height / 26, 26, 26);
global.astar_type_grid = astar_type_grid(room_width div 26, room_height div 26);
scr_controller_poly_cell_refresh();
scr_light_grid_controller_init();
alarm[5] = 10;
ext_wall_grid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
ds_grid_clear(ext_wall_grid, -4);
NPC_road_grid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
ds_grid_clear(NPC_road_grid, -4);

with (o_NPC_road)
{
    ds_grid_set_region(other.NPC_road_grid, bbox_left div 26, bbox_top div 26, (bbox_right div 26) - 1, (bbox_bottom div 26) - 1, id);
    instance_destroy();
}

astar_cache_init();
astar_cache_clear();
markgrid = __dsDebuggerGridCreate(room_width / 26, room_height / 26);
ds_grid_clear(markgrid, -4);
posgrid = __dsDebuggerGridCreate(room_width / 26, room_height / 26);
ds_grid_clear(posgrid, -4);
treesGrid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
waterGrid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
seaGrid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
ds_grid_clear(waterGrid, 1);
ds_grid_clear(seaGrid, 0);
max_turns = 1440;
wind_direction = 0;
light = 0;
col = make_colour_rgb(29, 26, 49);
turns = 0;
draw_cursor = true;
cursor_pointed_instance = -4;
mouse_xcell = 0;
mouse_ycell = 0;
col = make_colour_rgb(17, 16, 26);
draw_fog = false;
spee = 1;
otherTurnWaitingAlpha = 0;
is_mysterious_place = false;
guard_id_array = ["guard_dungeon01", "guard_dungeon02", "guard_dungeon03", "guard_dungeon04"];
guard_id_point = 0;
alarm[0] = room_speed / 2;
draw_sound_map = 0;
draw_pathfinding_map = 0;
depth = -11010;

if (!instance_exists(o_biome_controller) && !instance_exists(o_dungeon_controller))
    instance_create_depth(-50, -50, 0, o_house_controller);

showHighsign = function(arg0, arg1)
{
    if (!instance_exists(o_gui_context))
    {
        if (!instance_exists(o_container_parent))
        {
            if (arg0)
            {
                if (!scr_is_cutscene())
                {
                    with (arg1)
                    {
                        if (!instance_exists(highsign))
                        {
                            if (!scr_isInFog(grid_x, grid_y))
                            {
                                var _coords = scr_findMaskCenter();
                                highsign = instance_create_depth(_coords[0], _coords[1] - 26, 0, o_nameplateContainer);
                                
                                with (highsign)
                                {
                                    owner = other.id;
                                    text = owner.name;
                                    event_user(15);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
};

floorSprite = 10209;
dev_info_modes = -4;
alarm[1] = 1;
scr_globalmapFogUpdate(global.playerGridX, global.playerGridY);
scr_locationPositionFloorUpdate(global.playerGridX, global.playerGridY, global.floor_counter);
scr_locationRoomEntityInitDataSet("static", "room", "default");
random_set_seed(scr_globaltile_seed_get("seed"));
