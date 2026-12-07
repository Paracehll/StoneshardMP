if (!global.fog)
    exit;

with (o_player)
{
    other.grid_x = grid_x;
    other.grid_y = grid_y;
}

if (!surface_exists(mainFog))
{
    mainFog = surface_create(gameWidth, gameHeight);
    event_user(2);
}

if (!surface_exists(fog))
    fog = surface_create(FogWidth, FogHeight);

if (!surface_exists(upperFogTemp))
    upperFogTemp = surface_create(gameWidth, gameHeight);

var _fogTiles = fogTiles;
var _fogmap = fogmap;
surface_set_target(upperFogTemp);
camera_apply(global.cameraSurface);
draw_clear_alpha(c_white, 0);
shader_set(shd_fog_alt);
texture_set_stage(uNoiseTex, sprite_get_texture(s_noiseTex2, 0));
shader_set_uniform_f(uNoiseScale, 12);
shader_set_uniform_f(uNoiseOffset, fogAnimStatic + 1024);
shader_set_uniform_f(uNoiseStrength, 0.4);
shader_set_uniform_f_array(uTexel, [1 / FogWidthTrue, 1 / FogHeightTrue]);
shader_set_uniform_f(uThreshold, 0.8);
shader_set_uniform_f(uDith, 0.4);
shader_set_uniform_f(uAlpha, 0);
gpu_set_tex_repeat(true);
gpu_set_tex_filter(true);
scr_drawSurfaceClipped(upperFog, 0, 0, global.cameraX, global.cameraY, global.cameraX + global.cameraWidth, global.cameraY + global.cameraHeight, 26, 26, 16777215, 1);
shader_reset();
gpu_set_tex_repeat(false);
gpu_set_tex_filter(false);

with (o_barrier)
{
    if (visible && fogBehaviourEnabled && !ds_grid_get_ext(_fogTiles, grid_x, grid_y, false))
    {
        var _alpha = image_alpha;
        
        if (object_index == o_Brynn_02_castlepart08 || object_index == o_Brynn_02_castlepart06)
            _alpha = 1;
        
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, _alpha);
    }
}

__surface_reset_target();
surface_set_target(mainFog);
camera_apply(global.cameraSurface);
draw_clear_alpha(c_black, 1);
__gpu_set_blendmode(102);
var _drX = -27;
var _drY = -27;

if (isFogAlternative)
{
    fogAnimStatic += 0.00075;
    gpu_push_state();
    shader_set(shd_fog_alt);
    texture_set_stage(uNoiseTex, sprite_get_texture(s_noiseTex2, 0));
    shader_set_uniform_f(uNoiseScale, 12);
    shader_set_uniform_f(uNoiseOffset, fogAnimStatic + 1024);
    shader_set_uniform_f(uNoiseStrength, 0.4);
    shader_set_uniform_f(uThreshold, 0.8);
    shader_set_uniform_f(uDith, 0.4);
    shader_set_uniform_f(uAlpha, 0);
    gpu_set_tex_repeat(true);
    gpu_set_tex_filter(true);
    shader_set_uniform_f_array(uTexel, [1 / FogWidthTrue, 1 / FogHeightTrue]);
    scr_drawSurfaceClipped(fog, 0, 0, global.cameraX, global.cameraY, global.cameraX + global.cameraWidth, global.cameraY + global.cameraHeight, 26, 26, 16777215, 1);
    shader_reset();
    draw_surface_ext(upperFogTemp, global.cameraX, global.cameraY, 1 / global.cameraScale, 1 / global.cameraScale, 0, c_white, upperFogAlpha);
    gpu_pop_state();
}
else
{
    draw_surface_ext(fog, _drX, _drY, 1, 1, 0, c_white, 1);
    draw_surface_ext(upperFog, _drX, _drY, 1, 1, 0, c_white, upperFogAlpha);
}

with (o_barrier)
{
    if (visible && fogBehaviourEnabled && ds_grid_get_ext(_fogmap, grid_x, grid_y, false))
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

var _isFogAlternative = isFogAlternative;

with (c_wall_bottom)
{
    if (inFog)
    {
        if (fogCutSprite)
        {
            var _cut_y = cut_y;
            var _cut_h = cut_h;
            
            if (_isFogAlternative)
                _cut_y = 0;
            
            if (cut_sprite != -4)
            {
                draw_sprite_part(cut_sprite, cut_image_index, cut_x, cut_y, cut_w, cut_h, cut_draw_x + cut_x, cut_draw_y + cut_y);
                
                if (_isFogAlternative)
                {
                    draw_sprite(s_fog, 4, (cut_draw_x + cut_x) - 26, (cut_draw_y + cut_y) - 26);
                    draw_sprite(s_fog, 4, (cut_draw_x + cut_x) - 26, cut_draw_y + cut_y);
                }
                else
                {
                    draw_sprite(s_fog, 0, (cut_draw_x + cut_x) - 26 - 1, ((cut_draw_y + cut_y) - 26) + 4);
                    draw_sprite(s_fog, 0, (cut_draw_x + cut_x) - 26, ((cut_draw_y + cut_y) - 26) + 4);
                    draw_sprite(s_fog, 0, (cut_draw_x + cut_x) - 26, cut_draw_y + cut_y);
                }
            }
        }
        else if (!_isFogAlternative)
        {
            var _x = x - 1;
            var _y = y - 1;
            draw_sprite(s_fog, 0, _x - 26, _y - 52);
            
            if (inFog == 2)
            {
                draw_sprite(s_fog, 0, _x - 26, _y - 52);
                
                if (fogCornerMod == 1)
                    draw_sprite(s_fog, 0, _x, _y - 52);
                else if (fogCornerMod == 2)
                    draw_sprite(s_fog, 0, _x - 52, _y - 52);
            }
        }
        else
        {
        }
    }
}

with (o_enemy)
{
    if (isVisible)
    {
        if (sprite_exists(sprite_index))
        {
            if (!is_visible_in_fog)
                event_perform(ev_draw, ev_draw_normal);
        }
    }
}

with (o_gui_animation)
{
    if (visible)
        event_perform(ev_draw, ev_draw_normal);
}

with (o_simple_animation_object)
{
    if (visible)
    {
        if (fogCutSprite)
            event_perform(ev_draw, ev_draw_normal);
    }
}

__gpu_set_blendmode(0);
__surface_reset_target();
draw_surface_ext(mainFog, global.cameraX, global.cameraY, 1 / global.cameraScale, 1 / global.cameraScale, 0, c_black, 1);

if (fogUpperToRedraw)
{
    fogUpperToRedraw = false;
    fogUpperRedraw();
}
