with (o_dialogRender)
    surfaceDraw = other.is_activate;

with (o_dialogue_mask)
    visible = other.is_activate;

gml_Script_scr_dialogue_context_set(dialog_id);

if (scr_is_cutscene())
{
    var _sequence_array = cutscene_sequences;
    var _sequence_count = array_length(cutscene_sequences);
    
    if (_sequence_count > 0)
    {
        is_activate = false;
        
        for (var i = 0; i < _sequence_count; i++)
        {
            var seq = _sequence_array[i];
            
            with (seq.instance)
            {
                var _res = script_execute_ext(seq.script, seq.args);
                
                if (_res)
                    array_delete(_sequence_array, i, 1);
            }
        }
        
        if (!array_length(_sequence_array))
        {
            is_activate = true;
            scr_cutscene_stop();
        }
    }
}

if (dialogue_ended)
{
    if (!instance_exists(o_cutscene_controller) || !o_cutscene_controller.cutscene_on)
        instance_destroy();
}

block_event = false;
