function detailed_items_get_npc_text(arg0)
{
    var _key = arg0;
    var _lang = 1;
    
    if (variable_global_exists("language"))
        _lang = clamp(global.language - 1, 0, 11);
    
    var _texts = [];
    
    if (_key == "frid")
        _texts = ["Травник Фрид", "Frid the Herbalist", "药师弗利德", "Frid der Kräuterkundige", "Frid el herbolario", "Frid l'herboriste", "Frid l'erborista", "Frid o herborista", "Zielarz Frid", "Aktar Frid", "薬草屋 フリード", "본초학자 프리드"];
    else if (_key == "hold")
        _texts = ["Портной Хольд", "Hold the Tailor", "裁缝霍特", "Hold der Schneider", "Hold el sastre", "Hold le tailleur", "Hold il sarto", "Hold o alfaiate", "Krawiec Hold", "Terzi Hold", "仕立屋 ホルド", "재봉사 홀드"];
    else if (_key == "jebar")
        _texts = ["Кузнец Джебар", "Jebar the Smith", "铁匠杰巴尔", "Jebar der Schmied", "Jebar el herrero", "Jebar le forgeron", "Jebar il fabbro", "Jebar o ferreiro", "Kowal Jebar", "Demirci Jebar", "鍛冶屋 イェバール", "대장장이 예바르"];
    else if (_key == "ram")
        _texts = ["Пьяница Рам", "Ram the Drunkard", "酒鬼兰姆", "Ram der Trunkenbold", "Ram el borracho", "Ram l'ivrogne", "Ram l'ubriacone", "Ram o bêbado", "Pijak Ram", "Ayyaş Ram", "飲んだくれ ラム", "주정뱅이 람"];
    else if (_key == "bert")
        _texts = ["Купец Берт", "Bert the Merchant", "生意人博特", "Bert der Händler", "Bert el mercader", "Bert le marchand", "Bert il mercante", "Bert o mercador", "Handlarz Bert", "Tüccar Bert", "商人 バート", "상인 베르트"];
    else if (_key == "dietrich")
        _texts = ["Кузнец Дитрих", "Dietrich the Smith", "铁匠狄特里希", "Dietrich der Schmied", "Dietrich el herrero", "Dietrich le forgeron", "Dietrich il fabbro", "Dietrich o ferreiro", "Kowal Dietrich", "Demirci Dietrich", "鍛冶屋 ディートリク", "대장장이 디트리히"];
    else if (_key == "gerlot")
        _texts = ["Купец Герлот", "Gerlot the Merchant", "生意人格洛特", "Gerlot der Händler", "Gerlot el mercader", "Gerlot le marchand", "Gerlot il mercante", "Gerlot o mercador", "Handlarz Gerlot", "Tüccar Gerlot", "商人 ゲルロット", "상인 제를로트"];
    else if (_key == "josh")
        _texts = ["Священник Джош", "Josh the Priest", "祭司乔什", "Josh der Priester", "Josh el sacerdote", "Josh le prêtre", "Josh il sacerdote", "Padre Josh", "Kapłan Josh", "Rahip Josh", "神官 ヨシュ", "성직자 요쉬"];
    else if (_key == "noel")
        _texts = ["Приказчик Ноэль", "Noel vir Roan", "督工诺埃尔", "Vogt Noel vir Roan", "Noel vir Roan", "Nœl vir Roan", "Noel vir Roan", "Noel vir Roan", "Naczelnik Noel vir Roan", "Noel vir Roan", "監督官 ノエル", "감독관 노엘"];
    else if (_key == "giles")
        _texts = ["Приказчик Гиль", "Giles vir Ivet", "督工日勒斯", "Vogt Giles vir Ivet", "Giles vir Ivet", "Giles vir Ivet", "Giles vir Ivet", "Giles vir Ivet", "Naczelnik Giles vir Ivet", "Giles vir Ivet", "監督官 ジル", "감독관 길레스"];
    else if (_key == "rickert")
        _texts = ["Плотник Рикерт", "Rickert the Carpenter", "木匠里克特", "Rickert der Tischler", "Rickert el carpintero", "Rickert le menuisier", "Rickert il carpentiere", "Rickert o carpinteiro", "Cieśla Rickert", "Marangoz Rickert", "大工 リッケルト", "목수 리케르트"];
    else if (_key == "miller")
        _texts = ["Мельник", "The Miller", "磨坊主", "Der Müller", "El molinero", "Le meunier", "Il mugnaio", "O moleiro", "Młynarz", "Değirmenci", "製粉業者", "방앗간 주인"];
    else if (_key == "lowcrey")
        _texts = ["Лоукри", "Lowcrey", "洛克利", "Lowcrey", "Lowcrey", "Lowcrey", "Lowcrey", "Lowcrey", "Lowcrey", "Lowcrey", "ロウクリー", "로우크리"];
    else if (_key == "vineyard_owner")
        _texts = ["Винодел", "Vineyard Owner", "葡萄园主", "Weinbauer", "El viticultor", "Le vigneron", "Il vignaiolo", "O vinicultor", "Winiarz", "Bağ Sahibi", "ブドウ園の主", "포도원 주인"];
    else if (_key == "artisan_tailor")
        _texts = ["Мастер-портной", "Artisan Tailor", "裁缝工匠", "Schneidermeister", "Maestro sastre", "Maître tailleur", "Mastro sarto", "Mestre alfaiate", "Mistrz krawiecki", "Usta Terzi", "熟練仕立屋", "장인 재봉사"];
    else if (_key == "rickerd")
        _texts = ["Эмиссар Рикерд", "Emissary Rickerd", "特使里柯德", "Gesandter Rickerd", "Embajador Rickerd", "Émissaire Rickerd", "Emissario Rickerd", "Emissário Rickerd", "Emisariusz Rickerd", "Temsilci Rickerd", "使者 リッケルト", "사절 리케르드"];
    else if (_key == "osbrook")
        _texts = ["Осбрук", "Osbrook", "奥斯布鲁克", "Osbrook", "Osbrook", "Osbrook", "Osbrook", "Osbrook", "Osbrook", "Osbrook", "オスブルック", "오스브룩"];
    else if (_key == "osbrook_mill")
        _texts = ["Мельница Осбрука", "Osbrook Mill", "奥斯布鲁克磨坊", "Mühle von Osbrook", "Molino de Osbrook", "Moulin d'Osbrook", "Mulino di Osbrook", "Moinho de Osbrook", "Młyn w Osbrook", "Osbrook Değirmeni", "オスブルックの製粉所", "오스브룩 방앗간"];
    else if (_key == "mannshire")
        _texts = ["Манншир", "Mannshire", "曼郡", "Mannshire", "Mannshire", "Mannshire", "Mannshire", "Mannshire", "Mannshire", "Mannshire", "マンシャー", "만샤이어"];
    else if (_key == "mannshire_vineyard")
        _texts = ["Виноградник", "Vineyard", "曼郡葡萄园", "Weinberg", "Viñedo", "Vignoble", "Vigneto", "Vinhedo", "Winnica", "Bağ", "ブドウ園", "포도원"];
    else if (_key == "brynn")
        _texts = ["Бринн", "Brynn", "布林", "Brynn", "Brynn", "Brynn", "Brynn", "Brynn", "Brynn", "Brynn", "ブリン", "브린"];
    else if (_key == "rotten_willow")
        _texts = ["Гнилая Ива", "Rotten Willow", "烂柳客栈", "Morsche Weide", "Sauce Podrido", "Saule Pourri", "Salice Putrido", "Salgueiro Podre", "Zgniła Wierzba", "Çürük Söğüt", "腐った柳亭", "썩은 버드나무 여관"];
    else
        return _key;
    
    return _texts[_lang];
}
