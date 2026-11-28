function scr_tl_buyer_text(arg0, arg1, arg2)
{
    var pick = arg0;
    var price = arg1;
    var lowGold = arg2;
    
    if (!is_array(pick))
        return ["", "", false];
    
    var town = scr_tl_town(scr_tl_at(pick, 2, ""));
    var tail = " " + (lowGold ? scr_tl_tf("low_gold", price, scr_tl_at(pick, 3, 0), "") : string(price));
    var buyer = scr_tl_strip(scr_tl_at(pick, 0, "?"));
    var head = scr_tl_tf("best_buyer", (town != "") ? scr_tl_tf("paren", buyer, town, "") : buyer, "", "");
    return [head, tail, lowGold];
}
