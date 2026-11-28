function detailed_items_get_buyer_text(arg0)
{
    var _key = arg0;
    var _lang = 1;
    
    if (variable_global_exists("language"))
        _lang = clamp(global.language - 1, 0, 11);
    
    var _texts = [];
    
    switch (_key)
    {
        case "buyer_blacksmith":
            _texts = ["Кузнец · Дитрих (Бринн) / Ирмир (Манншир) / Йорн (Осбрук)", "Blacksmith · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "铁匠 · 迪特里希 (布林) / 伊尔米尔 (曼希尔) / 约恩 (奥斯布鲁克)", "Schmied · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Herrero · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Forgeron · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Fabbro · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Ferreiro · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Kowal · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "Demirci · Dietrich (Brynn) / Irmir (Mannshire) / Jorn (Osbrook)", "鍛冶屋 · ディートリヒ (ブリン) / イルミル (マンシャー) / ヨルン (オズブルック)", "대장장이 · 디트리히 (브린) / 이르미르 (만샤이어) / 요른 (오스브룩)"];
            break;
        
        case "buyer_carpenter":
            _texts = ["Плотник · Джайлз (Манншир) / Дерри (Осбрук)", "Carpenter · Giles (Mannshire) / Derry (Osbrook)", "木匠 · 贾尔斯 (曼希尔) / 德里 (奥斯布鲁克)", "Zimmermann · Giles (Mannshire) / Derry (Osbrook)", "Carpintero · Giles (Mannshire) / Derry (Osbrook)", "Charpentier · Giles (Mannshire) / Derry (Osbrook)", "Carpentiere · Giles (Mannshire) / Derry (Osbrook)", "Carpinteiro · Giles (Mannshire) / Derry (Osbrook)", "Cieśla · Giles (Mannshire) / Derry (Osbrook)", "Marangoz · Giles (Mannshire) / Derry (Osbrook)", "大工 · ジャイルズ (マンシャー) / デリー (オズブルック)", "목수 · 자일스 (만샤이어) / 데리 (오스브룩)"];
            break;
        
        case "buyer_tailor":
            _texts = ["Кожевник / Портной · Бран (Бринн) / Холд (Осбрук) / Джебар (Манншир)", "Tanner / Tailor · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "皮匠 / 裁缝 · 布兰 (布林) / 霍尔德 (奥斯布鲁克) / 杰巴尔 (曼希尔)", "Gerber / Schneider · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Curtidor / Sastre · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Tanneur / Tailleur · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Conciatore / Sarto · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Curtidor / Alfaiate · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Garbarz / Krawiec · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "Deri Tabakçısı / Terzi · Bran (Brynn) / Hold (Osbrook) / Jebar (Mannshire)", "皮なめし職人 / 仕立屋 · ブラン (ブリン) / ホールド (オズブルック) / ジェバー (マンシャー)", "가죽공 / 재단사 · 브란 (브린) / 홀드 (오스브룩) / 제바르 (만샤이어)"];
            break;
        
        case "buyer_jeweler":
            _texts = ["Ростовщик / Ювелир Ноэль (Бринн)", "Pawnshop / Jeweler Noel (Brynn)", "当铺老板 / 珠宝商 · 诺埃尔 (布林)", "Pfandleiher / Juwelier Noel (Brynn)", "Prestamista / Joyero Noel (Brynn)", "Prêteur sur gages / Joaillier Noël (Brynn)", "Banco dei pegni / Gioielliere Noel (Brynn)", "Penhorista / Joalheiro Noel (Brynn)", "Lombardzista / Jubiler Noel (Brynn)", "Rehincı / Kuyumcu Noel (Brynn)", "質屋 / 宝石商ノエル (ブリン)", "전당포 / 보석상 노엘 (브린)"];
            break;
        
        case "buyer_alchemist":
            _texts = ["Алхимик Раймунд (Бринн) / Травник Фрид (Осбрук) / Джош (Манншир)", "Alchemist Raimund (Brynn) / Herbalist Frid (Osbrook) / Josh (Mannshire)", "炼金术士 · 莱蒙德 (布林) / 药师 · 弗利德 (奥斯布鲁克) / 乔什 (曼希尔)", "Alchemist Raimund (Brynn) / Kräuterkundiger Frid (Osbrook) / Josh (Mannshire)", "Alquimista Raimund (Brynn) / Herborista Frid (Osbrook) / Josh (Mannshire)", "Alchimiste Raimund (Brynn) / Herboriste Frid (Osbrook) / Josh (Mannshire)", "Alchimista Raimund (Brynn) / Erborista Frid (Osbrook) / Josh (Mannshire)", "Alquimista Raimund (Brynn) / Herborista Frid (Osbrook) / Josh (Mannshire)", "Alchemik Raimund (Brynn) / Zielarz Frid (Osbrook) / Josh (Mannshire)", "Simyacı Raimund (Brynn) / Şifacı Frid (Osbrook) / Josh (Mannshire)", "錬金術師ライムント (ブリン) / 薬師フリッド (オズブルック) / ジョシュ (マンシャー)", "연금술사 라이문트 (브린) / 약초사 프리드 (오스브룩) / 조쉬 (만샤이어)"];
            break;
        
        case "buyer_hierophant":
            _texts = ["Иеродидакт Прохор (Университет Бринна)", "Hierodidact Prokhor (Brynn University)", "典籍官 · 普罗霍尔 (布林大学)", "Hierodidakt Prokhor (Universität Brynn)", "Hierodidacta Prócoro (Universidad de Brynn)", "Hiérodidacte Prokhor (Université de Brynn)", "Ierodidatta Prokhor (Università di Brynn)", "Hierodidata Prokhor (Universidade de Brynn)", "Hierodydakt Prochor (Uniwersytet w Brynn)", "Başöğretmen Prokhor (Brynn Üniversitesi)", "司教学者プロコル (ブリン大学)", "성교관 프로호르 (브린 대학)"];
            break;
        
        case "buyer_innkeeper":
            _texts = ["Трактирщик / Корчмарь (Города)", "Tavern Innkeeper (Towns) / Bartender", "酒馆老板 (各城镇) / 旅馆老板", "Gastwirt (Städte)", "Tabernero (Poblaciones)", "Aubergiste (Villes)", "Locandiere (Città)", "Estalajadeiro (Cidades)", "Karczmarz (Miasta)", "Hancı (Şehirler)", "酒場の主人 (各町)", "여관 주인 (각 마을)"];
            break;
        
        case "buyer_butcher":
            _texts = ["Мясник · Герлот (Манншир) / Бран (Осбрук)", "Butcher · Gerlot (Mannshire) / Bran (Osbrook)", "屠夫 · 格洛特 (曼希尔) / 布兰 (奥斯布鲁克)", "Metzger · Gerlot (Mannshire) / Bran (Osbrook)", "Carnicero · Gerlot (Mannshire) / Bran (Osbrook)", "Boucher · Gerlot (Mannshire) / Bran (Osbrook)", "Macellaio · Gerlot (Mannshire) / Bran (Osbrook)", "Açougueiro · Gerlot (Mannshire) / Bran (Osbrook)", "Rzeźnik · Gerlot (Mannshire) / Bran (Osbrook)", "Kasap · Gerlot (Mannshire) / Bran (Osbrook)", "肉屋 · ゲルロット (マンシャー) / ブラン (オズブルック)", "정육점 · 게를로트 (만샤이어) / 브란 (오스브룩)"];
            break;
        
        case "buyer_fence":
            _texts = ["Скупщик краденого (Гнилая ива / Порт Бринна)", "Fence (Rotten Willow / Brynn Docks)", "黑市商人 (烂柳旅馆 / 布林码头)", "Hehler (Verfaulte Weide / Hafen Brynn)", "Perista (Sauce Podrido / Muelles de Brynn)", "Receleur (Saule Pourri / Quais de Brynn)", "Ricettatore (Salice Marcio / Moli di Brynn)", "Receptador (Salgueiro Podre / Docas de Brynn)", "Paser (Zgniła Wierzba / Dokach w Brynn)", "Çalıntı Mal Alıcısı (Çürük Söğüt / Brynn Rıhtımı)", "盗品商 (朽ちた柳亭 / ブリン港)", "장물아비 (썩은 버드나무 여관 / 브린 부두)"];
            break;
        
        case "buyer_general":
        default:
            _texts = ["Купец / Торговец (Города)", "General Merchant (Towns)", "杂货商人 (各城镇)", "Händler (Städte)", "Comerciante general (Poblaciones)", "Marchand général (Villes)", "Mercante generale (Città)", "Comerciante geral (Cidades)", "Kupiec ogólny (Miasta)", "Genel Tüccar (Şehirler)", "雑貨商人 (各町)", "일반 상인 (각 마을)"];
            break;
    }
    
    return _texts[_lang];
}
