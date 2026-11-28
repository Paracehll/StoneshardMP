if (turns > max_turns)
    turns = 0;

if (instance_exists(o_player))
    otherTurnWaitingAlpha = lerp(otherTurnWaitingAlpha, o_player.lock_movement && scr_unitTurnGetTime(), 0.5);

if (instance_exists(o_shader_start))
    wind_direction = (270 - (15 * sin(current_time / 1200))) + (25 * sin((33 + current_time) / 10800));

if (steam_is_screenshot_requested())
{
    var file = "Stoneshard_Prologue_" + string(global.steem_screenshot_counter) + ".png";
    screen_save(file);
    steam_send_screenshot(file, window_get_width(), window_get_height());
    global.steem_screenshot_counter += 1;
}

var luft = 78;
var _xx = global.cameraX + irandom(global.cameraWidth);
var _yy = global.cameraY + irandom(global.cameraHeight);

if ((_xx > luft && _xx < (room_width - 26)) && (_yy > luft && _yy < (room_height - 26)))
    part_particles_create(global.main_part, _xx, _yy, global.dustpart, choose(0, 0, 1));

if (global.pickOnlyHighlighted)
{
    if (scr_check_keyboard_pressed_array(14))
    {
        global.showHighlightBar = !global.showHighlightBar;
        alarm[4] = 1;
    }
    
    if (!alarm[4])
        alarm[4] = 10;
}
