dropToShallow = function()
{
    instance_create_depth(x, y, depth - 1, o_water_bilp);
    
    repeat (4 + irandom_range(1, 3))
    {
        with (instance_create_depth(x, y, depth - 1, o_waterpart))
        {
            speed = random_range(4, 8);
            direction = irandom_range(30, 160);
        }
    }
};

showHighsign = function(arg0)
{
    if (visible || isGround != 1)
    {
        if (gravity == 0)
        {
            if (!alarm[1])
            {
                if (!instance_exists(highsign))
                {
                    if (!instance_exists(o_gui_context))
                    {
                        if (instance_exists(o_floor_target))
                        {
                            if (!instance_exists(o_container_parent))
                            {
                                if (arg0 || (in_focus && o_floor_target.can_move))
                                {
                                    if (!scr_is_cutscene())
                                    {
                                        if (!scr_isInFog(grid_x, grid_y))
                                        {
                                            highsign = instance_create_depth(x, y - 26, 0, o_nameplateLoot);
                                            
                                            with (highsign)
                                            {
                                                owner = other.id;
                                                event_user(0);
                                                event_user(15);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
};

event_inherited();
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
shader_diss = 0;
scr_disable_hl();
draw_sprite_index = true;
snd = -4;
draw_shadow = true;
can_take = true;
isGround = true;
total_destroy = false;
update_depth = true;
can_broke = false;
can_stack = false;
charge = -4;
stack = -4;
is_open = false;
select = false;
targ_x = x;
targ_y = y;
depthshift = 0;
interract_event = 5;
in_focus = false;
highsign = -4;
is_container = false;
alarm[0] = 1;
alarm[2] = 1;
loot_target = -4;
interract = 0;
type = "";
i_index = image_index;
data = __dsDebuggerMapCreate();
fireproof = false;
duration = 0;
shine_delay = room_speed * 2;
shine_delay_offset = room_speed / 2;

if (!object_is_ancestor(object_index, o_abstractGrow))
{
    attributes_data = __dsDebuggerMapCreate();
    category = __dsDebuggerListCreate();
    attributes_value_map = __dsDebuggerMapCreate();
    attributes_duration_map = __dsDebuggerMapCreate();
    scr_inv_atr_set("HasOwner", UnknownEnum.Value_0);
    hasOwner = false;
}

base_price = 0;
loot_array = array_create(0);
target_id = -4;
in_grid = true;
grid_x = x div 26;
grid_y = y div 26;
Balance = 0;
size_can_change = false;
cursor = 2143;
placelist[0] = 0;
placelist[1] = 0;
chanceToDestroy = 0;
on_take_event = -4;
duration_change = 0;
throw_id = -4;
is_throw = false;
scr_locationRoomEntityInit(id);
scr_cursorInteractionSpriteCollectible();

enum UnknownEnum
{
    Value_0
}
