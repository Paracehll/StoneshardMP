if (script != -4)
{
    if (asset_get_type(script) == 6)
        script_execute(script);
    else
        script();
}

instance_destroy();
