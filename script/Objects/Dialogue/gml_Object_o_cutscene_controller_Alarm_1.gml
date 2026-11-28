print("o_cutscene_controller alarm[1] trigger.");

if (!__is_undefined(delayedScript))
{
    if (is_method(delayedScript) || script_exists(delayedScript))
        self.delayedScript();
}

event_user(1);
