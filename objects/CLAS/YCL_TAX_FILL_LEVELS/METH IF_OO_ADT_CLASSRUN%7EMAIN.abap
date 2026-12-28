  METHOD if_oo_adt_classrun~main.
    DATA lt_level1 TYPE TABLE OF ytax_t_level1.
    DATA lt_level2 TYPE TABLE OF ytax_t_level2.
    DATA lt_transactiontype TYPE TABLE OF ytax_t_trantype.

    DELETE FROM ytax_t_level1.
    DELETE FROM ytax_t_level2.
    DELETE FROM ytax_t_trantype.

    lt_level1 = VALUE #( ( level1 = '01' level1_tx = 'Ekler'                    level1_json = 'ekler' )
                         ( level1 = '02' level1_tx = 'İndirimler'               level1_json = 'indirimler' )
                         ( level1 = '03' level1_tx = 'İstisnalar'               level1_json = 'istisnalar' )
                         ( level1 = '04' level1_tx = 'İhraç Kaydıyla Teslimler' level1_json = 'ihracKaydiylaTeslimler' )
                         ( level1 = '05' level1_tx = 'Matrah'                   level1_json = 'matrah' )
                         ( level1 = '06' level1_tx = 'Sonuç Hesapları'          level1_json = 'sonucHesaplari' ) ).

    lt_level2 = VALUE #(
      ( level1 = '01' level2 = '0101' level2_tx = 'Kısmi Tevkifat'                              level2_json = 'kismiTevkifat' )
      ( level1 = '01' level2 = '0102' level2_tx = 'İsteğe Bağlı Tam Tevkifat'                  level2_json = 'istegeBagliTamTevkifat' )
      ( level1 = '01' level2 = '0103' level2_tx = 'KDV 107'                                   level2_json = 'kdv107' )
      ( level1 = '01' level2 = '0104' level2_tx = 'KDV 111'                                   level2_json = 'kdv111' )
      ( level1 = '01' level2 = '0105' level2_tx = 'Tam ve Kısmi İstisna'                      level2_json = 'tamVeKismiIstisna' )
      ( level1 = '01' level2 = '0106' level2_tx = 'KDV 13/f'                                  level2_json = 'kdv13f' )
      ( level1 = '01' level2 = '0107' level2_tx = 'KDV 13/i'                                  level2_json = 'kdv13i' )
      ( level1 = '01' level2 = '0108' level2_tx = 'Yenilenmiş Cep Telefonu'                   level2_json = 'yenilenmisCepTelefonu' )
      ( level1 = '01' level2 = '0109' level2_tx = 'Teknoloji Geliştirme Bölgeleri'            level2_json = 'teknolojiGelistirmeBolgeleri' )
      ( level1 = '01' level2 = '0110' level2_tx = 'THK Katılma Payı'                          level2_json = 'thkKatilmaPayi' )
      ( level1 = '01' level2 = '0111' level2_tx = 'Yatırım Teşvik Belgesi Kapsamındaki KDV'   level2_json = 'yatirimTesvikBelgesiKapsamindakiKdv' )
      ( level1 = '01' level2 = '0112' level2_tx = 'Sorumlu Sıfatıyla Ödenen KDV'              level2_json = 'sorumluSifatiylaOdenenKdv' )
      ( level1 = '01' level2 = '0113' level2_tx = 'Devreden KDV''den Çıkarılan Fatura'        level2_json = 'devredenKdvdenCikarilanFatura' )

      ( level1 = '02' level2 = '0201' level2_tx = 'İndirilecek KDV'                           level2_json = 'indirilecekKdv' )
      ( level1 = '02' level2 = '0202' level2_tx = 'Diğer İndirimler'                          level2_json = 'digerIndirimler' )
      ( level1 = '02' level2 = '0203' level2_tx = 'İndirilecek KDV Dağılımı'                  level2_json = 'indirilecekKdvDagilimi' )

      ( level1 = '03' level2 = '0301' level2_tx = 'Kısmi İstisna'                             level2_json = 'kismiIstisna' )
      ( level1 = '03' level2 = '0302' level2_tx = 'Tam İstisna'                               level2_json = 'tamIstisna' )
      ( level1 = '03' level2 = '0303' level2_tx = 'Kısmi Tevkifat'                            level2_json = 'kismiTevkifat' )
      ( level1 = '03' level2 = '0304' level2_tx = 'İsteğe Bağlı Tam Tevkifat'                level2_json = 'istegeBagliTamTevkifat' )
      ( level1 = '03' level2 = '0305' level2_tx = 'Diğer İade Hakkı Doğuran İşlemler'        level2_json = 'digerIadeHakki' )

      ( level1 = '04' level2 = '0401' level2_tx = 'İhraç Kaydıyla Teslimlere Ait Bildirim'   level2_json = 'ihracKaydiylaTeslimlereAitBildirim' )
      ( level1 = '04' level2 = '0402' level2_tx = 'Yüklenilen KDV'                            level2_json = 'yuklenilenKdv' )
      ( level1 = '04' level2 = '0403' level2_tx = 'KDV Ödenmeksizin Temin Edilen Mal Bedeli' level2_json = 'kdvOdenmeksizinTeminEdilenMalBedeli' )

      ( level1 = '05' level2 = '0501' level2_tx = 'Tevkifat Uygulanmayan'                     level2_json = 'tevkifatUygulanmayan' )
      ( level1 = '05' level2 = '0502' level2_tx = 'Özel Matrah'                               level2_json = 'ozelMatrah' )
      ( level1 = '05' level2 = '0503' level2_tx = 'KDV Yapılandırma Kanunu Kapsamı'          level2_json = 'kdvYapilandirmaKanunuKapsami' )
      ( level1 = '05' level2 = '0504' level2_tx = 'Yapılandırma Ödeme Yöntemi'               level2_json = 'kdvYapilandirmaKanunuKapsamiOdemeYontemi' )
      ( level1 = '05' level2 = '0505' level2_tx = 'Diğer İşlemler'                            level2_json = 'digerIslemler' )

      ( level1 = '06' level2 = '0601' level2_tx = 'Kredi Kartı ile Tahsil Edilen Bedel'      level2_json = 'krediKartiIleTahsilEdilenBedel' )
      ( level1 = '06' level2 = '0602' level2_tx = 'İhtirazi Kayıt Açıklama'                  level2_json = 'ihtiraziKayitAciklama' )
      ( level1 = '06' level2 = '0603' level2_tx = 'Düzeltme Açıklama'                        level2_json = 'duzeltmeAciklama' )
    ).

    lt_transactiontype =  VALUE #( ( level1 = '01' level2 = '0101' transactiontype = 'KDV1_601' transactiontype_tx = 'Yapım işleri ile bu işlerle birlikte ifa edilen mühendislik-mimarlık ve etüt-proje hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_602' transactiontype_tx = 'Etüt, plan-proje, danışmanlık, denetim ve benzeri hizmetler' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_603' transactiontype_tx = 'Makine, teçhizat, demirbaş ve taşıtlara ait tadil, bakım ve onarım hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_604' transactiontype_tx = 'Yemek servis hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_605' transactiontype_tx = 'Organizasyon hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_606' transactiontype_tx = 'İşgücü temin hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_607' transactiontype_tx = 'Özel güvenlik hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_608' transactiontype_tx = 'Yapı denetim hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_609' transactiontype_tx = 'Fason tekstil ve konfeksiyon işleri, çanta ve ayakkabı dikim işleri ve bunlara aracılık hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_610' transactiontype_tx = 'Turistik mağazalara müşteri bulma/götürme hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_611' transactiontype_tx = 'Spor kulüplerinin yayın, reklam ve isim hakkı gelirlerine konu işlemleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_612' transactiontype_tx = 'Temizlik hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_613' transactiontype_tx = 'Çevre ve bahçe bakım hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_614' transactiontype_tx = 'Servis taşımacılığı hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_615' transactiontype_tx = 'Her türlü baskı ve basım hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_616' transactiontype_tx = 'Diğer hizmetler' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_617' transactiontype_tx = 'Hurda metalden elde edilen külçe teslimleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_618' transactiontype_tx = 'Hurda metalden elde edilenler dışındaki bakır, çinko, demir-çelik, alüminyum ve kurşun külçe teslimleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_619' transactiontype_tx = 'Bakır, çinko ve alüminyum ürünlerinin teslimi' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_620' transactiontype_tx = 'İstisnadan vazgeçenlerin hurda ve atık teslimi' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_621' transactiontype_tx = 'Metal, plastik, lastik, kauçuk, kâğıt ve cam hurda ve atıklardan elde edilen hammadde teslimi' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_622' transactiontype_tx = 'Pamuk, tiftik, yün ve yapağı ile ham post ve deri teslimleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_623' transactiontype_tx = 'Ağaç ve orman ürünleri teslimi' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_624' transactiontype_tx = 'Yük taşımacılığı hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_625' transactiontype_tx = 'Ticari reklam hizmetleri' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_626' transactiontype_tx = 'Diğer teslimler' )
( level1 = '01' level2 = '0101' transactiontype = 'KDV1_627' transactiontype_tx = 'Demir-çelik ürünlerinin teslimi' )


( level1 = '01' level2 = '0102' transactiontype = 'KDV1_801' transactiontype_tx = 'Yapım işleri ile birlikte ifa edilen mühendislik-mimarlık ve etüt-proje hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_802' transactiontype_tx = 'Etüt, plan-proje, danışmanlık, denetim ve benzeri hizmetler' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_803' transactiontype_tx = 'Makine, teçhizat, demirbaş ve taşıtlara ait tadil, bakım ve onarım hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_804' transactiontype_tx = 'Yemek servis hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_805' transactiontype_tx = 'Organizasyon hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_806' transactiontype_tx = 'İşgücü temin hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_807' transactiontype_tx = 'Özel güvenlik hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_808' transactiontype_tx = 'Yapı denetim hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_809' transactiontype_tx = 'Fason tekstil ve konfeksiyon işleri, çanta ve ayakkabı dikim işleri ve aracılık hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_810' transactiontype_tx = 'Turistik mağazalara müşteri bulma/götürme hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_811' transactiontype_tx = 'Spor kulüplerinin yayın, reklam ve isim hakkı gelirlerine konu işlemleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_812' transactiontype_tx = 'Temizlik hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_813' transactiontype_tx = 'Çevre ve bahçe bakım hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_814' transactiontype_tx = 'Servis taşımacılığı hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_815' transactiontype_tx = 'Her türlü baskı ve basım hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_816' transactiontype_tx = 'Hurda metalden elde edilen külçe teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_817' transactiontype_tx = 'Hurda metalden elde edilenler dışındaki bakır, çinko, demir-çelik, alüminyum ve kurşun külçe teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_818' transactiontype_tx = 'Bakır, çinko, alüminyum ve kurşun ürünlerinin teslimi' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_819' transactiontype_tx = 'İstisnadan vazgeçenlerin hurda ve atık teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_820' transactiontype_tx = 'Metal, plastik, lastik, kauçuk, kâğıt, cam hurda ve konfeksiyon kırpıntılarından elde edilen hammadde teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_821' transactiontype_tx = 'Pamuk, tiftik, yün ve yapağı ile ham post ve deri teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_822' transactiontype_tx = 'Ağaç ve orman ürünleri teslimleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_823' transactiontype_tx = 'Yük taşımacılığı hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_824' transactiontype_tx = 'Ticari reklam hizmetleri' )
( level1 = '01' level2 = '0102' transactiontype = 'KDV1_825' transactiontype_tx = 'Demir-çelik ürünlerinin teslimi' )

( level1 = '01' level2 = '0105' transactiontype = 'KDV1_212' transactiontype_tx = 'Serbest Bölgelerde Verilen Hizmetler' )
( level1 = '01' level2 = '0105' transactiontype = 'KDV1_316' transactiontype_tx = 'Serbest Bölgelerdeki Müşteriler İçin Yapılan Fason Hizmetler' )

( level1 = '02' level2 = '0201' transactiontype = 'KDV1_1' transactiontype_tx = 'Birleşme' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_2' transactiontype_tx = 'Devir' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_5' transactiontype_tx = 'Fatura çıkarma' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_6' transactiontype_tx = 'Fatura ekleme' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_9' transactiontype_tx = 'Önceki Dönemden Devreden İndirilecek KDV' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_10' transactiontype_tx = 'Vergi Dönemi Değişikliği' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_11' transactiontype_tx = 'Doğrulanmadı' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_12' transactiontype_tx = 'Doğrulanmadı' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_13' transactiontype_tx = 'Doğrulanmadı' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_14' transactiontype_tx = 'Doğrulanmadı' )
( level1 = '02' level2 = '0201' transactiontype = 'KDV1_15' transactiontype_tx = 'Doğrulanmadı' )

( level1 = '02' level2 = '0202' transactiontype = 'KDV1_103' transactiontype_tx = 'Satıştan İade Edilen, İşlemi Gerçekleşmeyen veya İşleminden Vazgeçilen Mal ve Hizmetler Nedeniyle İndirilecek KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_104' transactiontype_tx = 'Türkiye''de İkamet Etmeyenlere Bu Dönemde İade Edilen KDV (KDVGT-(II/A-5))' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_106' transactiontype_tx = 'İndirimli Orana Tabi İşlemlerle İlgili Yılı İçerisinde Mahsuben İadesi Gerçekleşmeyen KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_107' transactiontype_tx = 'Kanunun (11/1-c) ve Geçici 17. Maddelerinden Doğan İadelerin İndirim Yoluyla Telafisi Nedeniyle İndirilecek KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_108' transactiontype_tx = 'Yurtiçi Alımlara İlişkin KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_109' transactiontype_tx = 'Sorumlu Sıfatıyla Beyan Edilerek Ödenen KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_110' transactiontype_tx = 'İthalde Ödenen KDV' )
( level1 = '02' level2 = '0202' transactiontype = 'KDV1_111' transactiontype_tx = 'Değersiz Hale Gelen Alacaklara İlişkin İndirilecek KDV' )


  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_201' transactiontype_tx = '17/1 Kültür ve Eğitim Amacı Taşıyan İşlemler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_202' transactiontype_tx = '17/2-a Sağlık, Çevre ve Sosyal Yardım Amaçlı İşlemler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_204' transactiontype_tx = '17/2-c Yabancı Diplomatik Organ ve Hayır Kurumlarının Yapacakları Bağışlarla İlgili Mal ve Hizmet Alışları' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_205' transactiontype_tx = '17/2-d Taşınmaz Kültür Varlıklarına İlişkin Teslimler ve Mimarlık Hizmetleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_206' transactiontype_tx = '17/2-e Mesleki Kuruluşların İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_207' transactiontype_tx = '17/3-a Askeri Fabrika, Tersane ve Atölyelerin İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_208' transactiontype_tx = '17/4-c Birleşme, Devir, Dönüşüm ve Bölünme İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_209' transactiontype_tx = '17/4-e Banka ve Sigorta Muameleleri Vergisi Kapsamına Giren İşlemler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_211' transactiontype_tx = '17/4-h Zirai Amaçlı Su Teslimleri ile Köy Tüzel Kişiliklerince Yapılan İçme Suyu Teslimleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_212' transactiontype_tx = '17/4-ı Serbest Bölgelerde Verilen Hizmetler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_213' transactiontype_tx = '17/4-j Boru Hattı ile Yapılan Petrol ve Gaz Taşımacılığı' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_214'
    transactiontype_tx = '17/4-k Organize Sanayi Bölgeleri ve Küçük Sanayi Sitelerindeki Arsa ve İşyeri Teslimleri '
    && 'ile Konut Yapı Kooperatiflerinin Üyelerine Konut Teslimleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_215' transactiontype_tx = '17/4-l Varlık Yönetim Şirketlerinin İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_216' transactiontype_tx = '17/4-m Tasarruf Mevduatı Sigorta Fonunun İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_217' transactiontype_tx = '17/4-n Basın-Yayın ve Enformasyon Genel Müdürlüğüne Verilen Haber Hizmetleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_218'
    transactiontype_tx = '17/4-o Gümrük Antrepoları, Geçici Depolama Yerleri ile Gümrüklü Sahalarda '
    && 'Vergisiz Satış Yapılan İşyeri, Depo ve Ardiye Gibi Bağımsız Birimlerin Kiralanması' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_219' transactiontype_tx = '17/4-p Hazine, Toplu Konut İdaresi Başkanlığı, Belediye ve İl Özel İdarelerinin İşlemleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_220' transactiontype_tx = '17/4-r İki Tam Yıl Süreyle Sahip Olunan Taşınmaz ve İştirak Hissesi Satışları' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_221' transactiontype_tx = 'Geçici 15 Konut Yapı Kooperatiflerine Verilen İnşaat Taahhüt Hizmeti' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_223' transactiontype_tx = 'Geçici 20/1 Teknoloji Geliştirme Bölgesinde ve İhtisas Teknoloji Geliştirme Bölgesinde Yapılan İşlemler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_225'
    transactiontype_tx = 'Geçici 23 Milli Eğitim Bakanlığına Bilgisayar ve Donanımlarının Bedelsiz Teslimleri '
    && 'ile Bunlara İlişkin Yazılım Teslimi ve Hizmetleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_226' transactiontype_tx = '17/2-b Özel Okullar, Üniversite ve Yüksekokullar Tarafından Verilen Bedelsiz Eğitim ve Öğretim Hizmetleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_227' transactiontype_tx = '17/2-b Kanunların Gösterdiği Gerek Üzerine Bedelsiz Olarak Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_228' transactiontype_tx = '17/2-b Kanunun (17/1) Maddesinde Sayılan Kurum ve Kuruluşlara Bedelsiz Olarak Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_229'
    transactiontype_tx = '17/2-b Gıda Bankacılığı Faaliyetinde Bulunan Dernek ve Vakıflara Bağışlanan '
    && 'Gıda, Temizlik, Giyecek ve Yakacak Maddeleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_230' transactiontype_tx = '17/4-g Külçe Altın, Külçe Gümüş, Kıymetli Taş Teslimleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_231' transactiontype_tx = '17/4-g Metal, Plastik, Lastik, Kauçuk, Kağıt, Cam Hurda ve Atıkları ile Konfeksiyon Kırpıntılarının Teslimi' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_232' transactiontype_tx = '17/4-g Döviz, Para, Damga Pulu, Değerli Kağıtlar, Hisse Senedi, Tahvil Teslimleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_234' transactiontype_tx = '17/4-ş Konut Finansmanı Amacıyla Teminat Gösterilen ve İpotek Konulan Konutların Teslimi' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_235'
    transactiontype_tx = '16/1-c Transit ve Gümrük Antrepo Rejimleri ile Geçici Depolama ve Serbest Bölge '
    && 'Hükümlerinin Uygulandığı Malların Teslimi' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_236'
    transactiontype_tx = '19/2 Usulüne Göre Yürürlüğe Girmiş Uluslararası Anlaşmalar Kapsamındaki '
    && 'İstisnalar (İade Hakkı Tanınmayan)' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_237'
    transactiontype_tx = '17/4-t 5300 Sayılı Kanuna Göre Düzenlenen Ürün Senetlerinin '
    && 'İhtisas/Ticaret Borsaları Aracılığıyla İlk Tesliminden Sonraki Teslimi' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_238'
    transactiontype_tx = '17/4-u Varlık ve Hakların Varlık Kiralama Şirketlerine Devri ile Bu Varlık ve Hakların '
    && 'Varlık Kiralama Şirketlerince Kiralanması ve Devralınan Kuruma Devri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_239'
    transactiontype_tx = '17/4-y Taşınır ve Taşınmazların Finansal Kiralama Şirketleri, Katılım Bankaları ile '
    && 'Kalkınma ve Yatırım Bankalarına Devri ve Bunlar Tarafından Devredene Kiralanması ve Devri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_240'
    transactiontype_tx = '17/4-z Patentli veya Faydalı Model Belgeli Buluşa İlişkin Gayrimaddi Hakların '
    && 'Kiralanması, Devri ve Satışı' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_241' transactiontype_tx = '19/2 TürkAkım Gaz Boru Hattı Projesine İlişkin Anlaşmanın (9/b) Maddesinde Yer Alan Hizmetler' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_242'
    transactiontype_tx = '17/ö Gümrük Antrepoları, Geçici Depolama Yerleri ile Gümrüklü Sahalarda, '
    && 'İthalat ve İhracat İşlemlerine Konu Mallar ile Transit Rejim Kapsamında İşlem Gören '
    && 'Mallar İçin Verilen Hizmetler (ekranda açıklama kesilmiş)' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_243' transactiontype_tx = '17/4-ı Serbest Bölgelere İlişkin Yük Taşıma İşleri' )
  ( level1 = '03' level2 = '0301' transactiontype = 'KDV1_250' transactiontype_tx = 'Diğerleri' )


  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_301' transactiontype_tx = '11/1-a Mal İhracatı' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_302' transactiontype_tx = '11/1-a Hizmet İhracatı' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_303' transactiontype_tx = '11/1-a Roaming Hizmetleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_304' transactiontype_tx = '13/a Deniz, Hava ve Demiryolu Taşıma Araçlarının Teslimi ile İnşa, Tadil, Bakım ve Onarımları' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_305' transactiontype_tx = '13/b Deniz ve Hava Taşıma Araçları İçin Liman ve Hava Meydanlarında Yapılan Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_306' transactiontype_tx = '13/c Petrol Aramaları ve Petrol Boru Hatlarının İnşa ve Modernizasyonu ile İlgili Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_307'
    transactiontype_tx = '13/c Maden Arama, Altın, Gümüş veya Platin Madenleri İçin İşletme, Zenginleştirme '
    && 've Rafinaj Faaliyetlerine İlişkin Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_308' transactiontype_tx = '13/d Teşvikli Yatırım Mallarının Teslimi ile Yazılım ve Gayri Maddi Hak Satış ve Kiralamaları' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_309'
    transactiontype_tx = '13/e Limanlara Bağlantı Sağlayan Demiryolu Hatları ile Liman ve Hava Meydanlarının İnşası, '
    && 'Yenilenmesi ve Genişletilmesi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_310' transactiontype_tx = '13/f Ulusal Güvenlik Amaçlı Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_311' transactiontype_tx = '14/1 Uluslararası Taşımacılık' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_312' transactiontype_tx = '15/a Diplomatik Organ ve Misyonlara Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_313' transactiontype_tx = '15/b Uluslararası Kuruluşlara Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_314'
    transactiontype_tx = '19/2 Usulüne Göre Yürürlüğe Girmiş Uluslararası Anlaşmalar Kapsamındaki '
    && 'İstisnalar (İade Hakkı Tanınan)' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_315' transactiontype_tx = '14/3 İhraç Konusu Eşyayı Taşıyan Kamyon, Çekici ve Yarı Römorklara Yapılan Motorin Teslimleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_316' transactiontype_tx = '11/1-a Serbest Bölgelerdeki Müşteriler İçin Yapılan Fason Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_317' transactiontype_tx = '17/4-s Engellilerin Eğitimleri, Meslekleri ve Günlük Yaşamlarına İlişkin Araç-Gereç ve Bilgisayar Programları' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_318'
    transactiontype_tx = 'Geçici 29 3996 Sayılı Kanuna Göre Yap-İşlet-Devret Modeli Çerçevesinde Gerçekleştirilecek '
    && 'Projeler ve 3359 Sayılı Kanuna Göre Kiralama Karşılığı Yaptırılan Sağlık Tesislerine İlişkin İşlemler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_319'
    transactiontype_tx = '13/g 4760 Sayılı Kanuna Ekli (II) Sayılı Listede Yer Alan Malların, '
    && 'Cumhurbaşkanlığı Merkez Teşkilatına Teslimi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_320'
    transactiontype_tx = 'Geçici 16 İSMEP Kapsamında, İstanbul İl Özel İdaresine Bağlı Olarak Faaliyet Gösteren '
    && 'İstanbul Proje Koordinasyon Birimine Yapılacak Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_321'
    transactiontype_tx = 'Geçici 26 Ev Sahibi Hükümet Anlaşmaları veya Ülkemizin Taraf Olduğu Diğer Anlaşmalar '
    && 'Çerçevesinde Türkiye''de Faaliyet Gösteren Uluslararası Kuruluşlara Yapılan Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_322'
    transactiontype_tx = '11/1-a Türkiye''de İkamet Etmeyenlere Özel Fatura ile Yapılan Teslimler (KDVGT-II/A-1.2)' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_323'
    transactiontype_tx = '13/ğ 5300 Sayılı Kanuna Göre Düzenlenen Ürün Senetlerinin İhtisas/Ticaret Borsaları '
    && 'Aracılığıyla İlk Teslimi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_324'
    transactiontype_tx = '13/h Türkiye Kızılay Derneğine Yapılan Teslim ve Hizmetler ile '
    && 'Türkiye Kızılay Derneğinin Teslim ve Hizmetleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_325' transactiontype_tx = '13/ı Yem Teslimleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_326'
    transactiontype_tx = '13/ı Gıda, Tarım ve Hayvancılık Bakanlığı Tarafından Tescil Edilmiş Gübrelerin Teslimi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_327'
    transactiontype_tx = '13/ı Gıda, Tarım ve Hayvancılık Bakanlığı Tarafından Tescil Edilmiş Gübrelerin '
    && 'İçeriğinde Bulunan Hammaddelerin Gübre Üreticilerine Teslimi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_328' transactiontype_tx = '13/i Konut veya İş Yeri Teslimleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_329'
    transactiontype_tx = 'Geçici 38 FATİH Projesi Kapsamında Millî Eğitim Bakanlığına Yapılacak '
    && 'Mal Teslimi ve Hizmet İfaları' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_330'
    transactiontype_tx = '13/j Organize Sanayi Bölgeleri ile Küçük Sanayi Sitelerinin İnşasına İlişkin Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_331'
    transactiontype_tx = '13/m Ar-Ge, Yenilik ve Tasarım Faaliyetlerinde Kullanılmak Üzere Yapılan '
    && 'Yeni Makina ve Teçhizat Teslimlerinde İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_332'
    transactiontype_tx = 'Geçici 39 İmalat Sanayinde Kullanılmak Üzere Yapılan '
    && 'Yeni Makina ve Teçhizat Teslimlerinde İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_333'
    transactiontype_tx = '13/k Genel ve Özel Bütçeli Kamu İdarelerine, İl Özel İdarelerine, Belediyelere '
    && 've Köylere Bağışlanan Tesislerin İnşasına İlişkin İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_334' transactiontype_tx = '13/l Yabancılara Verilen Sağlık Hizmetlerinde İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_335' transactiontype_tx = '13/n Basılı Kitap ve Süreli Yayınların Teslimleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_336' transactiontype_tx = 'Geçici 40 UEFA Müsabakaları Kapsamında Yapılacak Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_337'
    transactiontype_tx = '9/h TürkAkım Gaz Boru Hattı Projesine İlişkin Anlaşmanın (9/h) Maddesi '
    && 'Kapsamındaki Gaz Taşıma Hizmetleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_338'
    transactiontype_tx = '32 İmalatçıların Mal İhracatları (KDVGT-(II/A-1.1.4.2))' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_339'
    transactiontype_tx = 'Geçici 37 İmalat Sanayi ile Turizme Yönelik Yatırım Teşvik Belgesi Kapsamındaki '
    && 'İnşaat İşlerine İlişkin Teslim ve Hizmetler' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_340'
    transactiontype_tx = 'Geçici 42 Elektrik Motorlu Taşıt Araçlarının Geliştirilmesine Yönelik Mühendislik Hizmetleri' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_341'
    transactiontype_tx = 'Geçici 44 Afetzedelere Bağışlanacak Konutların İnşasına İlişkin İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_342'
    transactiontype_tx = 'Geçici 45 Genel Bütçeli Kamu İdarelerine Bağışlanacak Taşınmazların İnşasına İlişkin İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_343'
    transactiontype_tx = 'Geçici 45 Genel Bütçeli Kamu İdarelerine Bağışlanacak Konutların '
    && 'Yabancı Devlet Kurum ve Kuruluşlarına Teslimine İlişkin İstisna' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_344'
    transactiontype_tx = '13/o Milli Savunma ve İç Güvenlik İhtiyaçlarında Kullanılmak Üzere Taşıt Teslimi' )
  ( level1 = '03' level2 = '0302' transactiontype = 'KDV1_350' transactiontype_tx = 'Diğerleri' )


  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_409'
    transactiontype_tx = 'İstisnadan Vazgeçenlerin Hurda ve Atık Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_410'
    transactiontype_tx = 'Yapım İşleri ile Bu İşlerle Birlikte İfa Edilen Mühendislik-Mimarlık ve Etüt-Proje Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_411'
    transactiontype_tx = 'Temizlik Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_412'
    transactiontype_tx = 'Çevre ve Bahçe Bakım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_413'
    transactiontype_tx = 'Özel Güvenlik Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_414'
    transactiontype_tx = 'Makine, Teçhizat, Demirbaş ve Taşıtlara Ait Tadil, Bakım ve Onarım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_415'
    transactiontype_tx = 'Yemek Servis Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_416'
    transactiontype_tx = 'Etüt, Plan-Proje, Danışmanlık, Denetim ve Benzeri Hizmetlerde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_418'
    transactiontype_tx = 'Hurda Metalden Elde Edilenler Dışındaki Bakır, Çinko, Demir Çelik, Alüminyum ve Kurşun Külçe Teslimlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_419'
    transactiontype_tx = 'Bakır, Çinko, Alüminyum, Kurşun ve Bunların Alaşımlarından Elde Edilen Ürünlerin Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_420'
    transactiontype_tx = 'Yapı Denetim Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_421'
    transactiontype_tx = 'İşgücü Temin Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_423'
    transactiontype_tx = 'Fason Olarak Yaptırılan Tekstil ve Konfeksiyon İşleri, Çanta ve Ayakkabı Dikim İşleri ve Bu İşlere Aracılık Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_428'
    transactiontype_tx = 'Pamuk, Tiftik, Yün ve Yapağı ile Ham Post ve Deri Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_430'
    transactiontype_tx = 'Hurda Metalden Elde Edilen Külçe Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_431'
    transactiontype_tx = 'Turistik Mağazalara Verilen Müşteri Bulma/Götürme Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_432'
    transactiontype_tx = 'Organizasyon Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_433'
    transactiontype_tx = 'Spor Kulüplerinin Yayın, Reklam ve İsim Hakkı Gelirlerine Konu İşlemlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_434'
    transactiontype_tx = 'Servis Taşımacılığı Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_435'
    transactiontype_tx = 'Her Türlü Baskı ve Basım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_436'
    transactiontype_tx = 'Diğer Hizmetlerde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_437'
    transactiontype_tx = 'Metal, Plastik, Lastik, Kauçuk, Kağıt, Cam Hurda ve Atıkları ile Konfeksiyon Kırpıntılarından Elde Edilen Hammadde Teslimlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_438'
    transactiontype_tx = 'Ağaç ve Orman Ürünleri Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_445'
    transactiontype_tx = 'Yük Taşımacılığı Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_446'
    transactiontype_tx = 'Ticari Reklam Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_447'
    transactiontype_tx = 'Diğer Teslimlerde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0303' transactiontype = 'KDV1_448'
    transactiontype_tx = 'Demir Çelik Ürünlerinin Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_901'
    transactiontype_tx = 'İstisnadan Vazgeçenlerin Hurda ve Atık Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_902'
    transactiontype_tx = 'Yapım İşleri ile Bu İşlerle Birlikte İfa Edilen Mühendislik-Mimarlık ve Etüt-Proje Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_903'
    transactiontype_tx = 'Temizlik Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_904'
    transactiontype_tx = 'Çevre ve Bahçe Bakım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_905'
    transactiontype_tx = 'Özel Güvenlik Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_906'
    transactiontype_tx = 'Makine, Teçhizat, Demirbaş ve Taşıtlara Ait Tadil, Bakım ve Onarım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_907'
    transactiontype_tx = 'Yemek Servis Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_908'
    transactiontype_tx = 'Etüt, Plan-Proje, Danışmanlık, Denetim ve Benzeri Hizmetlerde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_909'
    transactiontype_tx = 'Hurda Metalden Elde Edilenler Dışındaki Bakır, Çinko, Demir-Çelik, Alüminyum ve Kurşun Külçe Teslimlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_910'
    transactiontype_tx = 'Bakır, Çinko, Alüminyum, Kurşun ve Bunların Alaşımlarından Elde Edilen Ürünlerin Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_911'
    transactiontype_tx = 'Yapı Denetim Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_912'
    transactiontype_tx = 'İşgücü Temin Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_913'
    transactiontype_tx = 'Fason Olarak Yaptırılan Tekstil ve Konfeksiyon İşleri, Çanta ve Ayakkabı Dikim İşleri ve Bunlara Aracılık Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_914'
    transactiontype_tx = 'Pamuk, Tiftik, Yün ve Yapağı ile Ham Post ve Deri Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_915'
    transactiontype_tx = 'Hurda Metalden Elde Edilen Külçe Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_916'
    transactiontype_tx = 'Turistik Mağazalara Verilen Müşteri Bulma/Götürme Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_917'
    transactiontype_tx = 'Organizasyon Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_918'
    transactiontype_tx = 'Spor Kulüplerinin Yayın, Reklam ve İsim Hakkı Gelirlerine Konu İşlemlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_919'
    transactiontype_tx = 'Servis Taşımacılığı Hizmetinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_920'
    transactiontype_tx = 'Her Türlü Baskı ve Basım Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_921'
    transactiontype_tx = 'Metal, Plastik, Lastik, Kauçuk, Kağıt ve Cam Hurda ve Atıkları ile Konfeksiyon Kırpıntılarından Elde Edilen Hammadde Teslimlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_922'
    transactiontype_tx = 'Ağaç ve Orman Ürünleri Tesliminde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_923'
    transactiontype_tx = 'Yük Taşımacılığı Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_924'
    transactiontype_tx = 'Ticari Reklam Hizmetlerinde Tevkifata Tabi Tutulan KDV' )

  ( level1 = '03' level2 = '0304' transactiontype = 'KDV1_925'
    transactiontype_tx = 'Demir-Çelik Ürünlerinin Teslimi' )


  ( level1 = '04' level2 = '0401' transactiontype = 'KDV1_701'
    transactiontype_tx = 'İhracatı yapılacak nihai ürünlerin Kanunun 11/1-c maddesi kapsamında teslimi (11/1-c)' )

  ( level1 = '04' level2 = '0401' transactiontype = 'KDV1_702'
    transactiontype_tx = 'Dahilde İşleme veya Geçici Kabul Rejimleri kapsamında ihracatı yapılacak ürünün imalinde kullanılacak malların DİİB veya GKİB kapsamında teslimi' )

   ( level1 = '05' level2 = '0501' transactiontype = 'KDV1_1100'   transactiontype_tx = 'Yurtiçi Teslim ve Hizmetler' )
   ( level1 = '05' level2 = '0501' transactiontype = 'KDV1_1101'   transactiontype_tx = 'Yenilenmiş Cep Telefonu Satışları' )
   ( level1 = '05' level2 = '0501' transactiontype = 'KDV1_701'    transactiontype_tx = 'İhracatı Yapılacak Nihai Ürünlerin Kanunun 11/1-c Maddesi Kapsamında Teslimi' )
   ( level1 = '05' level2 = '0501' transactiontype = 'KDV1_702'    transactiontype_tx = 'Dahilde İşleme veya Geçici Kabul Rejimleri Kapsamında İhracatı Yapılacak Ürünün İmalinde Kullanılacak Malların Teslimi' )

  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1001'  transactiontype_tx = 'Altından Mamul Eşya Teslimleri' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1002'  transactiontype_tx = 'Gümüşten Mamul Eşya Teslimleri' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1003'  transactiontype_tx = 'Kıymetli Taş Teslimleri' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1004'  transactiontype_tx = 'İkinci El Araç Ticareti' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1005'  transactiontype_tx = 'İkinci El Taşınmaz Ticareti' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1006'  transactiontype_tx = 'Gazete, Dergi ve Benzeri Periyodik Yayınlar' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1007'  transactiontype_tx = 'Tütün Mamulü Teslimleri' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1008'  transactiontype_tx = 'Belediyeler Tarafından Yapılan Şehir İçi Yolcu Taşımacılığı' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1009'  transactiontype_tx = 'Ön Ödemeli Elektronik Haberleşme Hizmetleri' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1010'  transactiontype_tx = 'Türkiye Şoförler ve Otomobilciler Federasyonu Tarafından Araç Plakaları ile Basılı Evrakın Teslimi' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1011'  transactiontype_tx = 'Şans Oyunları' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1012'  transactiontype_tx = 'Gümrük Depolarında ve Müzayede Mahallinde Yapılan Satışlar (İcra Yoluyla Yapılan Satışlar Hariç)' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1013'  transactiontype_tx = 'Profesyonel Gösteri ve Konser ile Profesyonel Sportif Faaliyetlerin Tertiplenmesi' )
  ( level1 = '05' level2 = '0502' transactiontype = 'KDV1_1014'  transactiontype_tx = '5300 Sayılı Kanuna Göre Düzenlenen Ürün Senetlerinin Senedin Temsil Ettiği Ürünü Depodan Çekecek Olanlara Teslimi' )





  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_501'
    transactiontype_tx = 'Türkiye''de İkamet Etmeyenlere KDV Hesaplanarak Yapılan Satışlar (Yolcu Beraberi Eşya)' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_503'
    transactiontype_tx = 'Amortismana Tabi Sabit Kıymet (Taşınmaz, Taşıt Araçları, Demirbaş, Makine ve Teçhizat vb.) Satışları' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_504'
    transactiontype_tx = 'Alınan Malların İadesi, Gerçekleşmeyen İşlemler' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_505'
    transactiontype_tx = 'VUK 322 Kapsamına Giren Borçlara Ait KDV' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_506'
    transactiontype_tx = 'Kur Farkı / Yuvarlama Farkı Nedeniyle Oluşan KDV' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_550'
    transactiontype_tx = 'Diğerleri' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_507'
    transactiontype_tx = 'Zayi Olan Mallara Ait Daha Önce İndirim Konusu Yapılan KDV' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_508'
    transactiontype_tx = 'Konaklama İşletmelerinde Kullanılan Alkollü İçecekler Dolayısıyla Yüklenilen KDV' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_509'
    transactiontype_tx = 'Kanunen Kabul Edilmeyen Giderler (KKEG) Nedeniyle İndirim Konusu Yapılan KDV' )

  ( level1 = '05' level2 = '0505' transactiontype = 'KDV1_510'
    transactiontype_tx = 'Kendisine Ait Olmayan Giderlerin Yansıtılması' )


).

    LOOP AT lt_level1 ASSIGNING FIELD-SYMBOL(<ls_level1>).
      <ls_level1>-reportname = 'KDV1'.
    ENDLOOP.

    LOOP AT lt_level2 ASSIGNING FIELD-SYMBOL(<ls_level2>).
      <ls_level2>-reportname = 'KDV1'.
    ENDLOOP.

    LOOP AT lt_transactiontype ASSIGNING FIELD-SYMBOL(<ls_trantype>).
      <ls_trantype>-reportname = 'KDV1'.
    ENDLOOP.

************************KDV2*******************************

    APPEND VALUE #( reportname = 'KDV2' level1 = '01' level1_tx = 'Ekler' level1_json = 'ekler' ) TO lt_level1.
    APPEND VALUE #( reportname = 'KDV2' level1 = '02' level1_tx = 'VergiBildirimi' level1_json = 'vergiBildirimi' ) TO lt_level1.

    APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0101' level2_tx = 'Tam Tevkifat Kapsamında İthalat' level2_json = 'tamTevkifatKapsamindaIthalat' ) TO lt_level2.
    APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102' level2_tx = 'İsteğe Bağlı Tam Tevkifat' level2_json = 'istegeBagliTamTevkifat' ) TO lt_level2.
    APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' level2_tx = 'KDV Kesintisi Yapılanlara Ait Bildirim' level2_json = 'kdvKesintisiYapilanlaraAitBildirim' ) TO lt_level2.

    APPEND VALUE #( reportname = 'KDV2' level1 = '02' level2 = '0201' level2_tx = 'İlave Edilecek KDV' level2_json = 'ilaveEdilecekKdv' ) TO lt_level2.
    APPEND VALUE #( reportname = 'KDV2' level1 = '02' level2 = '0202' level2_tx = 'İhtirazi Kayıt Açıklama' level2_json = 'ihtiraziKayitAciklama' ) TO lt_level2.
    APPEND VALUE #( reportname = 'KDV2' level1 = '02' level2 = '0203' level2_tx = 'Düzeltme Açıklama' level2_json = 'duzeltmeAciklama' ) TO lt_level2.

APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0101' transactiontype = 'KDV2_106'
    transactiontype_tx = 'İthal Edilen Malın Bedelinde Sonradan Ortaya Çıkan Ödemeler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_101'
    transactiontype_tx = 'İkametgâhı, işyeri, kanuni merkezi ve iş merkezi Türkiye de bulunmayanlar tarafından yapılan işlemler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_102'
    transactiontype_tx = 'Serbest meslek faaliyeti çerçevesinde yapılan teslim ve hizmetler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_103'
    transactiontype_tx = 'Kiralama işlemleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_104'
    transactiontype_tx = 'Reklâm verme işlemleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_105'
    transactiontype_tx = '5300 sayılı Kanun kapsamında düzenlenen ürün senetlerinin temsil ettiği ürünü depodan çekecek olanlara yapılacak teslimler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_106'
    transactiontype_tx = 'İthal edilen malın bedelinde sonradan ortaya çıkan ödemeler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_201'
    transactiontype_tx = 'Yapım işleri ile bu işlerle birlikte ifa edilen mühendislik-mimarlık ve etüt-proje hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_202'
    transactiontype_tx = 'Etüt, plan-proje, danışmanlık, denetim ve benzeri hizmetler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_203'
    transactiontype_tx = 'Makine, teçhizat, demirbaş ve taşıtlara ait tadil, bakım ve onarım hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_204'
    transactiontype_tx = 'Yemek servis hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_205'
    transactiontype_tx = 'Organizasyon hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_206'
    transactiontype_tx = 'İşgücü temin hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_207'
    transactiontype_tx = 'Özel güvenlik hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_208'
    transactiontype_tx = 'Yapı denetim hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_209'
    transactiontype_tx = 'Fason olarak yaptırılan tekstil ve konfeksiyon işleri, çanta ve ayakkabı dikim işleri ve bu işlere aracılık hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_210'
    transactiontype_tx = 'Turistik mağazalara verilen müşteri bulma / götürme hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_211'
    transactiontype_tx = 'Spor kulüplerinin yayın, reklâm ve isim hakkı gelirlerine konu işlemleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_212'
    transactiontype_tx = 'Temizlik hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_213'
    transactiontype_tx = 'Çevre ve bahçe bakım hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_214'
    transactiontype_tx = 'Servis taşımacılığı hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_215'
    transactiontype_tx = 'Her türlü baskı ve basım hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_216'
    transactiontype_tx = 'Diğer hizmetler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_217'
    transactiontype_tx = 'Hurda metalden elde edilen külçe teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_218'
    transactiontype_tx = 'Hurda metalden elde edilenler dışındaki bakır, çinko, demir çelik, alüminyum ve kurşun külçe teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_219'
    transactiontype_tx = 'Bakır, çinko, alüminyum ve kurşun ürünlerinin teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_220'
    transactiontype_tx = 'İstisnadan vazgeçenlerin hurda ve atık teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_221'
    transactiontype_tx = 'Metal, plastik, lastik, kauçuk, kâğıt ve cam hurda ve atıklardan elde edilen hammadde teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_222'
    transactiontype_tx = 'Pamuk, tiftik, yün ve yapağı ile ham post ve deri teslimleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_223'
    transactiontype_tx = 'Ağaç ve orman ürünleri teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_224'
    transactiontype_tx = 'Yük taşımacılığı hizmeti' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_225'
    transactiontype_tx = 'Ticari reklam hizmetleri' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_226'
    transactiontype_tx = 'Diğer teslimler' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_227'
    transactiontype_tx = 'Demir çelik ürünlerinin teslimi' ) to lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0103' transactiontype = 'KDV2_250'
    transactiontype_tx = 'Diğerleri' ) to lt_transactiontype.

APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_301'
  transactiontype_tx = 'Yapım işleri ile bu işlerle birlikte ifa edilen mühendislik-mimarlık ve etüt-proje hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_302'
  transactiontype_tx = 'Etüt, plan-proje, danışmanlık, denetim ve benzeri hizmetler' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_303'
  transactiontype_tx = 'Makine, teçhizat, demirbaş ve taşıtlara ait tadil, bakım ve onarım hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_304'
  transactiontype_tx = 'Yemek servis hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_305'
  transactiontype_tx = 'Organizasyon hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_306'
  transactiontype_tx = 'İşgücü temin hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_307'
  transactiontype_tx = 'Özel güvenlik hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_308'
  transactiontype_tx = 'Yapı denetim hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_309'
  transactiontype_tx = 'Fason olarak yaptırılan tekstil ve konfeksiyon işleri, çanta ve ayakkabı dikim işleri ve bu işlere aracılık hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_310'
  transactiontype_tx = 'Turistik mağazalara verilen müşteri bulma / götürme hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_311'
  transactiontype_tx = 'Spor kulüplerinin yayın, reklâm ve isim hakkı gelirlerine konu işlemleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_312'
  transactiontype_tx = 'Temizlik hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_313'
  transactiontype_tx = 'Çevre ve bahçe bakım hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_314'
  transactiontype_tx = 'Servis taşımacılığı hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_315'
  transactiontype_tx = 'Her türlü baskı ve basım hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_316'
  transactiontype_tx = 'Hurda metalden elde edilen külçe teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_317'
  transactiontype_tx = 'Hurda metalden elde edilenler dışındaki bakır, çinko, demir çelik, alüminyum ve kurşun külçe teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_318'
  transactiontype_tx = 'Bakır, çinko, alüminyum ve kurşun ürünlerinin teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_319'
  transactiontype_tx = 'İstisnadan vazgeçenlerin hurda ve atık teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_320'
  transactiontype_tx = 'Metal, plastik, lastik, kauçuk, kâğıt ve cam hurda ve atıklardan elde edilen hammadde teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_321'
  transactiontype_tx = 'Pamuk, tiftik, yün ve yapağı ile ham post ve deri teslimleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_322'
  transactiontype_tx = 'Ağaç ve orman ürünleri teslimi' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_323'
  transactiontype_tx = 'Yük taşımacılığı hizmeti' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_324'
  transactiontype_tx = 'Ticari reklam hizmetleri' ) TO lt_transactiontype.
APPEND VALUE #( reportname = 'KDV2' level1 = '01' level2 = '0102'
  transactiontype = 'KDV2_325'
  transactiontype_tx = 'Demir çelik ürünlerinin teslimi' ) TO lt_transactiontype.


    MODIFY ytax_t_level1 FROM TABLE @lt_level1.
    MODIFY ytax_t_level2 FROM TABLE @lt_level2.
    MODIFY ytax_t_trantype FROM TABLE @lt_transactiontype.

  ENDMETHOD.