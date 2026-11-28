function scr_create_contract_button()
{
    if (variable_global_exists("__smh_scr_create_contract_button"))
    {
        if (global.__smh_scr_create_contract_button)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_create_contract_button", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _color = 16777215;
    
    if (argument_count > 2)
        _color = argument[2];
    
    with (scr_guiCreateInteractive(render.buttonsContainer, 6848, render.depth - 1))
    {
        parent = other.id;
        number = instance_number(o_contract_button);
        name = scr_dialog_text_choose_gender(argument[0]);
        
        if (__is_undefined(name))
            name = "Phrase not found";
        
        func = argument[1];
        interact_id = other.owner;
        
        if (_color == cant_press_color)
            canPress = false;
        
        return id;
    }
}
