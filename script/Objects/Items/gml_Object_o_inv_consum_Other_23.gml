if (is_eat)
{
    var _log_text = log_text;
    log_text = scr_actionsLogGetAction("food");
    event_perform_object(o_inv_consum, ev_other, ev_user14);
    log_text = _log_text;
}
