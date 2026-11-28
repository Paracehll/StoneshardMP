function room_pack_store_instances(arg0)
{
    global.room_pack_raw_store_instances = arg0;
}

function room_pack_store_tilemaps(arg0, arg1 = false)
{
    global.room_pack_raw_store_tilemaps = arg0;
    global.room_pack_raw_store_tilemaps_ext = arg1;
}

function room_pack_store_backgrounds(arg0)
{
    global.room_pack_raw_store_backgrounds = arg0;
}

function room_pack_store_sprites(arg0)
{
    global.room_pack_raw_store_sprites = arg0;
}

function room_pack_include_layer(arg0)
{
    global.room_pack_raw_include_layers_on = true;
    ds_map_set(global.room_pack_raw_include_layers, arg0, true);
}

function room_pack_exclude_layer(arg0)
{
    ds_map_set(global.room_pack_raw_exclude_layers, arg0, true);
}

function room_pack_load_map(arg0, arg1 = 0, arg2 = 0, arg3 = 46)
{
    global.room_pack_raw_apply_settings = (arg3 & 1) != 0;
    global.room_pack_raw_apply_instances = (arg3 & 2) != 0;
    global.room_pack_raw_apply_backgrounds = (arg3 & 4) != 0;
    global.room_pack_raw_apply_tiles = (arg3 & 8) != 0;
    global.room_pack_raw_apply_views = (arg3 & 16) != 0;
    global.room_pack_raw_room_x = arg1;
    global.room_pack_raw_room_y = arg2;
    global.room_pack_raw_apply_sprites = (arg3 & 32) != 0;
    room_pack_raw_run_impl2(arg0);
    global.room_pack_raw_store_tilemaps = undefined;
    global.room_pack_raw_store_backgrounds = undefined;
    global.room_pack_raw_store_sprites = undefined;
    __dsDebuggerMapClear(global.room_pack_raw_include_layers);
    global.room_pack_raw_include_layers_on = false;
    __dsDebuggerMapClear(global.room_pack_raw_exclude_layers);
    global.room_pack_raw_store_instances = undefined;
}

function room_pack_load_string(arg0, arg1 = 0, arg2 = 0, arg3 = 46)
{
    var l_raw1 = __dsDebuggerJsonDecode(arg0);
    
    if (l_raw1 == -1)
        return false;
    
    room_pack_load_map(l_raw1, arg1, arg2, arg3);
    __dsDebuggerMapDestroy(l_raw1);
    return true;
}

function room_pack_load_file(arg0, arg1 = 0, arg2 = 0, arg3 = 46)
{
    if (file_exists(arg0))
    {
        var l_buf = buffer_load(arg0);
        
        if (l_buf == -1)
            return false;
        
        var l_z = room_pack_load_string(buffer_read(l_buf, buffer_string), arg1, arg2, arg3);
        buffer_delete(l_buf);
        return l_z;
    }
    else
    {
        return false;
    }
}

function Std_stringify(arg0)
{
    if (arg0 == undefined)
        return "null";
    
    if (is_string(arg0))
        return arg0;
    
    if (is_struct(arg0))
    {
        var l_e = variable_struct_get(arg0, "__enum__");
        
        if (l_e == undefined)
            return string(arg0);
        
        var l_ects = l_e.constructors;
        var l_s;
        
        if (l_ects != undefined)
        {
            l_i = arg0.__enumIndex__;
            
            if (l_i >= 0 && l_i < array_length(l_ects))
                l_s = l_ects[l_i];
            else
                l_s = "?";
        }
        else
        {
            l_s = instanceof(arg0);
            
            if (string_copy(l_s, 1, 3) == "mc_")
                l_s = string_delete(l_s, 1, 3);
            
            l_n = string_length(l_e.name);
            
            if (string_copy(l_s, 1, l_n) == l_e.name)
                l_s = string_delete(l_s, 1, l_n + 1);
        }
        
        l_s += "(";
        var l_fields = arg0.__enumParams__;
        var l_n = array_length(l_fields);
        var l_i = -1;
        
        while (++l_i < l_n)
        {
            if (l_i > 0)
                l_s += ", ";
            
            l_s += Std_stringify(variable_struct_get(arg0, array_get(l_fields, l_i)));
        }
        
        return l_s + ")";
    }
    
    if (is_real(arg0))
    {
        var l_s = string_format(arg0, 0, 16);
        var l_n = string_byte_length(l_s);
        var l_i = l_n;
        
        while (l_i > 0)
        {
            switch (string_byte_at(l_s, l_i))
            {
                case 48:
                    l_i--;
                    continue;
                
                case 46:
                    l_i--;
                    break;
            }
            
            break;
        }
        
        return string_copy(l_s, 1, l_i);
    }
    
    return string(arg0);
}

function gml_NativeTypeHelper_isNumber(arg0)
{
    return (is_real(arg0) || is_bool(arg0) || is_int32(arg0)) || is_int64(arg0);
}

function room_pack_raw_run_cc(arg0, arg1)
{
    var l_scr = global.room_pack_eval_script;
    
    if (is_method(l_scr))
        l_scr = method_get_index(l_scr);
    
    script_execute(l_scr, arg0, arg1);
}

function room_pack_raw_init_physics(arg0)
{
    if (arg0 == undefined)
        return 0;
    
    if (ds_map_find_value(arg0, "PhysicsWorld"))
    {
        global.room_pack_raw_use_physics = true;
        physics_world_create(ds_map_find_value(arg0, "PhysicsWorldPixToMeters"));
        physics_world_gravity(ds_map_find_value(arg0, "PhysicsWorldGravityX"), ds_map_find_value(arg0, "PhysicsWorldGravityY"));
    }
    else
    {
        global.room_pack_raw_use_physics = false;
    }
}

function room_pack_raw_anim_speed(arg0, arg1)
{
    if (arg1 == "0")
        return arg0 / room_speed;
    else
        return arg0;
}

function room_pack_raw_run_yy_inst_cc(arg0, arg1)
{
    with (arg0)
    {
        var l_rname = ds_map_find_value(arg1, "name");
        event_perform(ev_pre_create, 0);
        var l_rcc = ds_map_find_value(arg1, "propertyCode");
        
        if (l_rcc != undefined && l_rcc != "")
            room_pack_raw_run_cc(l_rcc, l_rname + ":Properties");
        
        event_perform(ev_create, 0);
        l_rcc = ds_map_find_value(arg1, "creationCode");
        
        if (l_rcc != undefined && l_rcc != "")
            room_pack_raw_run_cc(l_rcc, l_rname + ":CreationCode");
    }
}

function room_pack_raw_add_layer(arg0)
{
    var l_ql_depth = ds_map_find_value(arg0, "depth");
    var l_ql_name = ds_map_find_value(arg0, "name");
    
    if (global.room_pack_raw_include_layers_on && !ds_map_exists(global.room_pack_raw_include_layers, l_ql_name))
        return 0;
    
    if (ds_map_exists(global.room_pack_raw_exclude_layers, l_ql_name))
        return 0;
    
    var l_ql_sublayers = ds_map_find_value(arg0, "layers");
    var l__g = ds_map_find_value(arg0, "modelName");
    
    if (l__g == undefined)
    {
        __show_debug_message("Unknown layer type " + Std_stringify(ds_map_find_value(arg0, "modelName")));
    }
    else
    {
        switch (l__g)
        {
            case "GMRLayer":
                var l_rl = layer_get_id(l_ql_name);
                
                if (l_rl == -1)
                {
                    l_rl = layer_create(l_ql_depth, l_ql_name);
                    
                    if (ds_map_find_value(arg0, "visible") != undefined)
                        layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                }
                
                if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                {
                    var l_ql_sublayer_index = 0;
                    
                    repeat (ds_list_size(l_ql_sublayers))
                    {
                        room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                        l_ql_sublayer_index++;
                    }
                }
                
                break;
            
            case "GMRBackgroundLayer":
                if (global.room_pack_raw_apply_backgrounds)
                {
                    var l_rl = layer_get_id(l_ql_name);
                    
                    if (l_rl == -1)
                    {
                        l_rl = layer_create(l_ql_depth, l_ql_name);
                        
                        if (ds_map_find_value(arg0, "visible") != undefined)
                            layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                    }
                    
                    if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                    {
                        var l_ql_sublayer_index = 0;
                        
                        repeat (ds_list_size(l_ql_sublayers))
                        {
                            room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                            l_ql_sublayer_index++;
                        }
                    }
                    
                    var l_qb = arg0;
                    var l_s = ds_map_find_value(l_qb, "sprite");
                    var l_rb = layer_background_create(l_rl, (l_s != undefined) ? __asset_get_index(l_s) : -1);
                    var l_aval = ds_map_find_value(l_qb, "color");
                    
                    if (l_aval < 0)
                        l_aval += 4294967296;
                    
                    if (l_aval != undefined)
                    {
                        layer_background_blend(l_rb, l_aval & c_white);
                        layer_background_alpha(l_rb, (l_aval >> 24) / 255);
                    }
                    
                    l_aval = ds_map_find_value(l_qb, "htiled");
                    
                    if (l_aval != undefined)
                        layer_background_htiled(l_rb, l_aval);
                    else
                        layer_background_htiled(l_rb, true);
                    
                    l_aval = ds_map_find_value(l_qb, "vtiled");
                    
                    if (l_aval != undefined)
                        layer_background_vtiled(l_rb, l_aval);
                    else
                        layer_background_vtiled(l_rb, true);
                    
                    l_aval = ds_map_find_value(l_qb, "stretch");
                    
                    if (l_aval != undefined)
                        layer_background_stretch(l_rb, l_aval);
                    else
                        layer_background_stretch(l_rb, false);
                    
                    l_aval = ds_map_find_value(l_qb, "animationFPS");
                    
                    if (l_aval != undefined)
                        layer_background_speed(l_rb, room_pack_raw_anim_speed(l_aval, ds_map_find_value(l_qb, "animationSpeedType")));
                    
                    l_aval = ds_map_find_value(l_qb, "x");
                    
                    if (l_aval == undefined)
                        l_aval = 0;
                    
                    layer_x(l_rl, global.room_pack_raw_room_x + l_aval);
                    l_aval = ds_map_find_value(l_qb, "y");
                    
                    if (l_aval == undefined)
                        l_aval = 0;
                    
                    layer_y(l_rl, global.room_pack_raw_room_y + l_aval);
                    var l_list = global.room_pack_raw_store_backgrounds;
                    
                    if (l_list != undefined)
                        ds_list_add(l_list, l_rb);
                }
                
                break;
            
            case "GMRTileLayer":
                if (global.room_pack_raw_apply_tiles)
                {
                    var l_rl = layer_get_id(l_ql_name);
                    
                    if (l_rl == -1)
                    {
                        l_rl = layer_create(l_ql_depth, l_ql_name);
                        
                        if (ds_map_find_value(arg0, "visible") != undefined)
                            layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                    }
                    
                    if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                    {
                        var l_ql_sublayer_index = 0;
                        
                        repeat (ds_list_size(l_ql_sublayers))
                        {
                            room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                            l_ql_sublayer_index++;
                        }
                    }
                    
                    var l_qt = arg0;
                    var l_qtt = ds_map_find_value(l_qt, "tiles");
                    var l_qtb64 = ds_map_find_value(l_qtt, "TileSerialiseDataZL");
                    var l_qtw = ds_map_find_value(l_qtt, "SerialiseWidth");
                    var l_qth = ds_map_find_value(l_qtt, "SerialiseHeight");
                    var l_tileset1 = is_string(ds_map_find_value(l_qt, "tileset")) ? __asset_get_index(ds_map_find_value(l_qt, "tileset")) : -1;
                    var l_rx = 0;
                    var l_ry = 0;
                    var l_rt = undefined;
                    var l_checkEmpty = false;
                    
                    if (global.room_pack_reuse_tilemaps)
                    {
                        var l_els = layer_get_all_elements(l_rl);
                        var l_eln = array_length(l_els);
                        
                        for (var l_eli = 0; l_eli < l_eln; l_eli++)
                        {
                            if (layer_get_element_type(l_els[l_eli]) == 5)
                            {
                                l_checkEmpty = true;
                                l_rt = l_els[l_eli];
                                l_rx = ((global.room_pack_raw_room_x + ds_map_find_value(l_qt, "x")) - tilemap_get_x(l_rt)) div tilemap_get_tile_width(l_rt);
                                l_ry = ((global.room_pack_raw_room_y + ds_map_find_value(l_qt, "y")) - tilemap_get_y(l_rt)) div tilemap_get_tile_height(l_rt);
                                break;
                            }
                        }
                    }
                    
                    if (l_rt == undefined)
                        l_rt = layer_tilemap_create(l_rl, global.room_pack_raw_room_x + ds_map_find_value(l_qt, "x"), global.room_pack_raw_room_y + ds_map_find_value(l_qt, "y"), l_tileset1, l_qtw, l_qth);
                    
                    if (is_string(l_qtb64))
                    {
                        var l_qtbz = buffer_base64_decode(l_qtb64);
                        
                        if (l_qtbz == -1)
                            throw string("Couldn't decode base64-decoded data");
                        
                        var l_qtb = buffer_decompress(l_qtbz);
                        
                        if (l_qtb == -1)
                            throw string("Couldn't decompress ZLIB-compressed tile data");
                        
                        var l_qti = 0;
                        var l_y = 0;
                        var l__g1 = l_qth;
                        
                        while (l_y < l__g1)
                        {
                            var l_x = 0;
                            var l__g3 = l_qtw;
                            
                            while (l_x < l__g3)
                            {
                                var l_td = buffer_peek(l_qtb, l_qti * 4, buffer_u32);
                                l_qti++;
                                
                                if (tile_get_empty(l_td))
                                {
                                    if (l_checkEmpty)
                                    {
                                        l_x++;
                                        continue;
                                    }
                                    
                                    l_td = 0;
                                }
                                
                                tilemap_set(l_rt, l_td, l_rx + l_x, l_ry + l_y);
                                l_x++;
                            }
                            
                            l_y++;
                        }
                        
                        buffer_delete(l_qtbz);
                        buffer_delete(l_qtb);
                    }
                    else
                    {
                        var l_qtd = ds_map_find_value(l_qtt, "TileSerialiseData");
                        var l_qti = 0;
                        var l_y = 0;
                        var l__g1 = l_qth;
                        
                        while (l_y < l__g1)
                        {
                            var l_x = 0;
                            var l__g3 = l_qtw;
                            
                            while (l_x < l__g3)
                            {
                                var l_td = ds_list_find_value(l_qtd, l_qti++);
                                
                                if (tile_get_empty(l_td))
                                {
                                    if (l_checkEmpty)
                                    {
                                        l_x++;
                                        continue;
                                    }
                                    
                                    l_td = 0;
                                }
                                
                                tilemap_set(l_rt, l_td, l_rx + l_x, l_ry + l_y);
                                l_x++;
                            }
                            
                            l_y++;
                        }
                    }
                    
                    var l_tms = global.room_pack_raw_store_tilemaps;
                    
                    if (l_tms != undefined)
                    {
                        if (global.room_pack_raw_store_tilemaps_ext)
                            ds_list_add(l_tms, [l_rt, l_rl]);
                        else
                            ds_list_add(l_tms, l_rt);
                    }
                }
                
                break;
            
            case "GMRInstanceLayer":
                if (global.room_pack_raw_apply_instances)
                {
                    var l_rl = layer_get_id(l_ql_name);
                    
                    if (l_rl == -1)
                    {
                        l_rl = layer_create(l_ql_depth, l_ql_name);
                        
                        if (ds_map_find_value(arg0, "visible") != undefined)
                            layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                    }
                    
                    if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                    {
                        var l_ql_sublayer_index = 0;
                        
                        repeat (ds_list_size(l_ql_sublayers))
                        {
                            room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                            l_ql_sublayer_index++;
                        }
                    }
                    
                    var l_qi = arg0;
                    var l_rx = global.room_pack_raw_room_x;
                    var l_ry = global.room_pack_raw_room_y;
                    var l_instances = ds_map_find_value(l_qi, "instances");
                    var l_n = ds_list_size(l_instances);
                    var l_base = global.room_pack_blank_object;
                    
                    if (l_n != 0)
                    {
                        if (!object_exists(l_base))
                            throw string("Please add a blank object and set room_pack_blank_object to point at it prior to loading.");
                    }
                    
                    var l_lco = global.room_pack_raw_object_cache;
                    var l_i = l_n;
                    
                    while (--l_i >= 0)
                    {
                        var l_qinst = ds_list_find_value(l_instances, l_i);
                        var l_rnext = instance_create_layer(l_rx + ds_map_find_value(l_qinst, "x"), l_ry + ds_map_find_value(l_qinst, "y"), l_rl, l_base);
                        var l_qid = ds_map_find_value(l_qinst, "name");
                        ds_map_set(global.room_pack_raw_inst_map_yy, l_qid, l_qinst);
                        ds_map_set(global.room_pack_raw_inst_map_gml, l_qid, l_rnext);
                        
                        with (l_rnext)
                        {
                            global.room_pack_const_script(ds_map_find_value(l_qinst, "name"), self);
                            var l_aval = ds_map_find_value(l_qinst, "rotation");
                            
                            if (l_aval != undefined)
                                image_angle = l_aval;
                            
                            l_aval = ds_map_find_value(l_qinst, "scaleX");
                            
                            if (l_aval != undefined)
                                image_xscale = l_aval;
                            
                            l_aval = ds_map_find_value(l_qinst, "scaleY");
                            
                            if (l_aval != undefined)
                                image_yscale = l_aval;
                            
                            l_aval = ds_map_find_value(l_qinst, "imageIndex");
                            
                            if (l_aval != undefined)
                                image_index = l_aval;
                            
                            l_aval = ds_map_find_value(l_qinst, "imageSpeed");
                            
                            if (l_aval != undefined)
                                image_speed = l_aval;
                            
                            var l_f = ds_map_find_value(l_qinst, "color");
                            
                            if (l_f < 0)
                                l_f += 4294967296;
                            
                            if (l_f != undefined)
                            {
                                image_blend = l_f & c_white;
                                image_alpha = (l_f >> 24) / 255;
                            }
                            
                            var l_s = ds_map_find_value(l_qinst, "obj");
                            var l_id = ds_map_find_value(l_lco, l_s);
                            
                            if (l_id == undefined)
                            {
                                l_id = __asset_get_index(l_s);
                                ds_map_set(l_lco, l_s, l_id);
                            }
                            
                            instance_change(l_id, false);
                            var l_list = global.room_pack_raw_store_instances;
                            
                            if (l_list != undefined)
                                ds_list_add(l_list, self);
                        }
                    }
                }
                
                break;
            
            case "GMRAssetLayer":
                if (global.room_pack_raw_apply_sprites)
                {
                    var l_rl = layer_get_id(l_ql_name);
                    
                    if (l_rl == -1)
                    {
                        l_rl = layer_create(l_ql_depth, l_ql_name);
                        
                        if (ds_map_find_value(arg0, "visible") != undefined)
                            layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                    }
                    
                    if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                    {
                        var l_ql_sublayer_index = 0;
                        
                        repeat (ds_list_size(l_ql_sublayers))
                        {
                            room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                            l_ql_sublayer_index++;
                        }
                    }
                    
                    var l_sprites = ds_map_find_value(arg0, "assets");
                    var l_n = ds_list_size(l_sprites);
                    var l_lcs = global.room_pack_raw_sprite_cache;
                    var l_rx = global.room_pack_raw_room_x;
                    var l_ry = global.room_pack_raw_room_y;
                    var l_i = -1;
                    
                    while (++l_i < l_n)
                    {
                        var l_qspr = ds_list_find_value(l_sprites, l_i);
                        var l_s = ds_map_find_value(l_qspr, "sprite");
                        var l_rspr = l_rx + ds_map_find_value(l_qspr, "x");
                        var l_rspr1 = l_ry + ds_map_find_value(l_qspr, "y");
                        var l_id = ds_map_find_value(l_lcs, l_s);
                        
                        if (l_id == undefined)
                        {
                            l_id = __asset_get_index(l_s);
                            ds_map_set(l_lcs, l_s, l_id);
                        }
                        
                        var l_rspr2 = layer_sprite_create(l_rl, l_rspr, l_rspr1, l_id);
                        var l_aval = ds_map_find_value(l_qspr, "frameIndex");
                        
                        if (l_aval != undefined)
                            layer_sprite_index(l_rspr2, l_aval);
                        
                        l_aval = ds_map_find_value(l_qspr, "scaleX");
                        
                        if (l_aval != undefined)
                            layer_sprite_xscale(l_rspr2, l_aval);
                        
                        l_aval = ds_map_find_value(l_qspr, "scaleY");
                        
                        if (l_aval != undefined)
                            layer_sprite_yscale(l_rspr2, l_aval);
                        
                        l_aval = ds_map_find_value(l_qspr, "rotation");
                        
                        if (l_aval != undefined)
                            layer_sprite_angle(l_rspr2, l_aval);
                        
                        var l_f = ds_map_find_value(l_qspr, "color");
                        
                        if (l_f < 0)
                            l_f += 4294967296;
                        
                        if (l_f != undefined)
                        {
                            layer_sprite_blend(l_rspr2, l_f & 16777215);
                            layer_sprite_alpha(l_rspr2, (l_f >> 24) / 255);
                        }
                        
                        if (ds_map_find_value(l_qspr, "animationFPS") != undefined)
                            layer_sprite_speed(l_rspr2, room_pack_raw_anim_speed(ds_map_find_value(l_qspr, "animationFPS"), ds_map_find_value(l_qspr, "animationSpeedType")));
                        
                        var l_list = global.room_pack_raw_store_sprites;
                        
                        if (l_list != undefined)
                            ds_list_add(l_list, l_rspr2);
                    }
                }
                
                break;
            
            case "GMREffectLayer":
                if (global.room_pack_raw_apply_filters)
                {
                    var l_rl = layer_get_id(l_ql_name);
                    
                    if (l_rl == -1)
                    {
                        l_rl = layer_create(l_ql_depth, l_ql_name);
                        
                        if (ds_map_find_value(arg0, "visible") != undefined)
                            layer_set_visible(l_rl, ds_map_find_value(arg0, "visible"));
                    }
                    
                    if (l_ql_sublayers != undefined && l_ql_sublayers != pointer_null)
                    {
                        var l_ql_sublayer_index = 0;
                        
                        repeat (ds_list_size(l_ql_sublayers))
                        {
                            room_pack_raw_add_layer(ds_list_find_value(l_ql_sublayers, l_ql_sublayer_index));
                            l_ql_sublayer_index++;
                        }
                    }
                    
                    var l_fxl = arg0;
                    var l_s = ds_map_find_value(l_fxl, "effectType");
                    
                    if (l_s == undefined || l_s == pointer_null)
                        return 0;
                    
                    var l_fx1 = fx_create(l_s);
                    var l__g_list = ds_map_find_value(l_fxl, "properties");
                    var l__g_index = 0;
                    
                    while (l__g_index < ds_list_size(l__g_list))
                    {
                        var l_pp = ds_list_find_value(l__g_list, l__g_index++);
                        
                        switch (ds_map_find_value(l_pp, "type"))
                        {
                            case 1:
                                l_s = ds_map_find_value(l_pp, "value");
                                
                                if (string_ord_at(l_s, 1) != 35)
                                    continue;
                                
                                var l_f = real(int64(ptr(string_delete(l_s, 1, 1))));
                                
                                if (l_f < 0)
                                    l_f += 4294967296;
                                
                                fx_set_parameter(l_fx1, ds_map_find_value(l_pp, "name"), (l_f % 256) / 255, (((l_f / 256) | 0) % 256) / 255, (((l_f / 65536) | 0) % 256) / 255, ((l_f / 16777216) | 0) / 255);
                                break;
                            
                            case 0:
                                var l_f = real(ds_map_find_value(l_pp, "value"));
                                fx_set_parameter(l_fx1, ds_map_find_value(l_pp, "name"), l_f);
                                break;
                            
                            case 2:
                                l_s = ds_map_find_value(l_pp, "value");
                                
                                if (l_s == undefined || l_s == pointer_null)
                                    continue;
                                
                                var l_f = __asset_get_index(l_s);
                                
                                if (l_f != -1)
                                    fx_set_parameter(l_fx1, ds_map_find_value(l_pp, "name"), l_f);
                                
                                break;
                        }
                    }
                    
                    layer_set_fx(l_rl, l_fx1);
                }
                
                break;
            
            case "GMRPathLayer":
                break;
            
            default:
                __show_debug_message("Unknown layer type " + Std_stringify(ds_map_find_value(arg0, "modelName")));
        }
    }
}

function room_pack_raw_run_impl2(arg0)
{
    __dsDebuggerMapClear(global.room_pack_raw_inst_map_gml);
    __dsDebuggerMapClear(global.room_pack_raw_inst_map_yy);
    
    if (global.room_pack_raw_apply_settings)
    {
        room_width = ds_map_find_value(ds_map_find_value(arg0, "roomSettings"), "Width");
        room_height = ds_map_find_value(ds_map_find_value(arg0, "roomSettings"), "Height");
        room_pack_raw_init_physics(ds_map_find_value(arg0, "physicsSettings"));
    }
    
    if (global.room_pack_raw_apply_views)
    {
        var l_aval = ds_map_find_value(ds_map_find_value(arg0, "viewSettings"), "enableViews");
        
        if (l_aval != undefined)
            view_enabled = l_aval;
        else
            view_enabled = false;
        
        var l_qvs = ds_map_find_value(arg0, "views");
        
        if (l_qvs != undefined)
        {
            var l_i = 0;
            var l__g1 = ds_list_size(l_qvs);
            
            while (l_i < l__g1)
            {
                var l_qv = ds_list_find_value(l_qvs, l_i);
                
                if (l_qv == undefined)
                {
                }
                else
                {
                    var l_rv = l_i;
                    l_aval = ds_map_find_value(l_qv, "visible");
                    
                    if (l_aval != undefined)
                        view_visible[l_rv] = l_aval;
                    else
                        view_visible[l_rv] = false;
                    
                    l_aval = ds_map_find_value(l_qv, "xport");
                    
                    if (l_aval != undefined)
                        view_xport[l_rv] = l_aval;
                    else
                        view_xport[l_rv] = 0;
                    
                    l_aval = ds_map_find_value(l_qv, "yport");
                    
                    if (l_aval != undefined)
                        view_yport[l_rv] = l_aval;
                    else
                        view_yport[l_rv] = 0;
                    
                    l_aval = ds_map_find_value(l_qv, "wport");
                    
                    if (l_aval != undefined)
                        view_wport[l_rv] = l_aval;
                    else
                        view_wport[l_rv] = 1024;
                    
                    l_aval = ds_map_find_value(l_qv, "hport");
                    
                    if (l_aval != undefined)
                        view_hport[l_rv] = l_aval;
                    else
                        view_hport[l_rv] = 768;
                    
                    var l_rc = view_camera[l_rv];
                    var l_vx = ds_map_find_value(l_qv, "xview");
                    
                    if (l_vx == undefined)
                        l_vx = 0;
                    
                    var l_vy = ds_map_find_value(l_qv, "yview");
                    
                    if (l_vy == undefined)
                        l_vy = 0;
                    
                    camera_set_view_pos(l_rc, global.room_pack_raw_room_x + l_vx, global.room_pack_raw_room_y + l_vy);
                    l_vx = ds_map_find_value(l_qv, "wview");
                    
                    if (l_vx == undefined)
                        l_vx = 1024;
                    
                    l_vy = ds_map_find_value(l_qv, "hview");
                    
                    if (l_vy == undefined)
                        l_vy = 768;
                    
                    camera_set_view_size(l_rc, l_vx, l_vy);
                    l_aval = ds_map_find_value(l_qv, "obj");
                    
                    if (l_aval != undefined)
                        camera_set_view_target(l_rc, __asset_get_index(l_aval));
                    
                    l_vx = ds_map_find_value(l_qv, "hspeed");
                    
                    if (l_vx == undefined)
                        l_vx = -1;
                    
                    l_vy = ds_map_find_value(l_qv, "vspeed");
                    
                    if (l_vy == undefined)
                        l_vy = -1;
                    
                    camera_set_view_speed(l_rc, l_vx, l_vy);
                    l_vx = ds_map_find_value(l_qv, "hborder");
                    
                    if (l_vx == undefined)
                        l_vx = 32;
                    
                    l_vy = ds_map_find_value(l_qv, "vborder");
                    
                    if (l_vy == undefined)
                        l_vy = 32;
                    
                    camera_set_view_border(l_rc, l_vx, l_vy);
                }
                
                l_i++;
            }
        }
    }
    
    var l_lrs = ds_map_find_value(arg0, "layers");
    var l_lrk = ds_list_size(l_lrs);
    
    while (--l_lrk >= 0)
        room_pack_raw_add_layer(ds_list_find_value(l_lrs, l_lrk));
    
    var l__g_list = ds_map_find_value(arg0, "instanceCreationOrderIDs");
    var l__g_index = 0;
    
    while (l__g_index < ds_list_size(l__g_list))
    {
        var l_id = ds_list_find_value(l__g_list, l__g_index++);
        var l_qinst = ds_map_find_value(global.room_pack_raw_inst_map_yy, l_id);
        
        if (l_qinst == undefined)
            continue;
        
        room_pack_raw_run_yy_inst_cc(ds_map_find_value(global.room_pack_raw_inst_map_gml, l_id), l_qinst);
    }
    
    __dsDebuggerMapClear(global.room_pack_raw_inst_map_gml);
    __dsDebuggerMapClear(global.room_pack_raw_inst_map_yy);
    var l_s = ds_map_find_value(arg0, "creationCode");
    
    if (l_s != undefined && l_s != "")
        room_pack_raw_run_cc(l_s, ds_map_find_value(arg0, "name") + ":CreationCode");
}

global.room_pack_blank_object = -1;

global.room_pack_eval_script = function(arg0, arg1)
{
    __show_debug_message("Can't execute code for " + arg1 + " - please assign an evaluator script to room_pack_eval_script (see doc)");
};

global.room_pack_const_script = function(arg0, arg1)
{
};

global.room_pack_reuse_tilemaps = false;
global.room_pack_raw_object_cache = __dsDebuggerMapCreate();
global.room_pack_raw_sprite_cache = __dsDebuggerMapCreate();
global.room_pack_raw_use_physics = false;
global.room_pack_raw_room_x = 0;
global.room_pack_raw_room_y = 0;
global.room_pack_raw_apply_backgrounds = true;
global.room_pack_raw_apply_instances = true;
global.room_pack_raw_apply_tiles = true;
global.room_pack_raw_apply_views = true;
global.room_pack_raw_apply_settings = true;
global.room_pack_raw_apply_sprites = true;
global.room_pack_raw_apply_filters = true;
global.room_pack_raw_store_instances = undefined;
global.room_pack_raw_store_backgrounds = undefined;
global.room_pack_raw_store_sprites = undefined;
global.room_pack_raw_store_tilemaps = undefined;
global.room_pack_raw_store_tilemaps_ext = false;
global.room_pack_raw_include_layers = __dsDebuggerMapCreate();
global.room_pack_raw_include_layers_on = false;
global.room_pack_raw_exclude_layers = __dsDebuggerMapCreate();
global.room_pack_raw_inst_map_gml = __dsDebuggerMapCreate();
global.room_pack_raw_inst_map_yy = __dsDebuggerMapCreate();
