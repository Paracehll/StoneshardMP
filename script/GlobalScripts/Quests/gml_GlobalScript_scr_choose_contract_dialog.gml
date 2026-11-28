function scr_choose_contract_dialog(arg0)
{
    var _index = irandom(ds_list_size(arg0) - 1);
    return scr_dialog_text_choose_gender(ds_list_find_value(arg0, _index));
}
