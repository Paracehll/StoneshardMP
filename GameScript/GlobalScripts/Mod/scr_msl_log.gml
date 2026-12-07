function scr_msl_log(arg0)
{
    var time = date_datetime_string(date_current_datetime());
    
    if (global._msl_log != -4)
    {
        if (global._msl_log.buf != -4)
        {
            var string_log = "[" + time + "]: " + arg0 + "\n";
            var len_log = string_byte_length(string_log);
            
            if (len_log > global._msl_log.size)
            {
                string_log = string_copy(string_log, 1, global._msl_log.size - 1) + "\n";
                len_log = string_byte_length(string_log);
            }
            
            if ((len_log + global._msl_log.cur_size) > global._msl_log.size)
            {
                scr_msl_log_save();
                global._msl_log.nfile += 1;
                global._msl_log.cur_size = 0;
            }
            
            buffer_write(global._msl_log.buf, buffer_text, string_log);
            global._msl_log.cur_size += len_log;
            
            if (global._msl_log.timer == -4 || !instance_exists(global._msl_log.timer))
            {
                var t = instance_create_depth(0, 0, -100, o_msl_timer);
                t.end_time = 5;
                t.func = scr_msl_log_save;
                global._msl_log.timer = t.id;
            }
        }
        else
        {
            scr_actionsLogUpdate("msl log buff does not exist. Please report that bug to the MSL devs.");
        }
    }
    else
    {
        scr_actionsLogUpdate("msl log does not exist. Please report that bug to the MSL devs.");
    }
}
