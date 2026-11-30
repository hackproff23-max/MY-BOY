.class public final Lcom/fastemulator/gba/Logo;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static k:[Ljava/lang/String;


# direct methods
.method public static find(Landroid/content/Context;Ljava/lang/String;)I
    .locals 6

    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p1, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[^a-z0-9]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/fastemulator/gba/Logo;->k:[Ljava/lang/String;

    if-nez v0, :have

    const-string v0, "dragonballzthelegacyofgokuii:023,dragonballadvancedadventure:019,splintercellpandoratomorrow:076,dragonballzthelegacyofgoku:024,mortalkombatdeadlyalliance:042,contraadvancethealienwars:010,hyperemrv57fullengv20qol:070,needforspeedunderground2:047,pokemonbluestars2utimate:090,pokemonresolute283ptbr30:091,beybladevforcebladerjam:006,dannyphantomtheultimate:016,medalofhonorinfiltrator:038,medalofhonorunderground:039,needforspeedunderground:048,pokemonmegaversionbeta5:064,marvelultimatealliance:036,needforspeedmostwanted:045,pokemonquetzalalpha6v9:052,princeofpersiathesands:065,tomclancyssplintercell:082,dragonballzsupersonic:022,mariokartsupercircuit:034,pokemonthenewkant0v28:062,yuyuhakushotournament:092,crashbandicootfusion:012,mariogolfadvancetour:033,pokemonlightplatinum:058,pokemonliquidcrystal:060,pokemonmegarebellito:061,spongebobsquarepants:077,urbzthesimsinthecity:083,bombermantournament:008,crazytaxicatcharide:015,dragonballzbuusfury:021,narutoninjacouncil2:043,needforspeedporsche:046,pokemonamethystv115:053,pokemonstonedragon3:050,streetfighteralpha3:078,castlevaniaharmony:009,donkeykongcountry3:017,harrypotterphoenix:028,needforspeedcarbon:044,robotechthemacross:069,supermarioadvance4:079,donkeykongcountry:018,kingoffightersex2:030,pokemonbluestars4:095,robotwarsadvanced:068,yuyuhakushospirit:087,avatartheburning:002,crashbandicootxs:013,fairlyoddparents:025,kingoffightersex:031,mariopowertennis:035,metalslugadvance:041,pokemonleafgreen:055,simsthebustinout:072,thesimsbustinout:072,yugiohtheeternal:089,batmanriseofsin:005,crashbandicoot2:011,medabotsmetabee:037,pokemonemrlav57:059,pokemonomegav20:063,pokemonsapphire:054,yugiohthesacred:093,crashnitrokart:014,nicktoonsunite:049,pokemonemerald:051,pokemonfirered:056,probeachsoccer:066,avatarthelast:003,justiceleague:029,tekkenadvance:081,batmanbegins:004,dragonballgt:020,sonicadvance:073,yugiohreshef:088,advancewars:001,blackthorne:007,pokemonruby:057,ratatouille:067,ghostrider:027,gtaadvance:026,madagascar:032,spiderman2:074,spiderman3:075,teentitans:080,vanhelsing:084,warioland4:094,onepiece:040,sims2the:071,thesims2:071,xmen2:085,xmen3:086,urbz:083"

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fastemulator/gba/Logo;->k:[Ljava/lang/String;

    :have
    array-length v1, v0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :none

    aget-object v3, v0, v2

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :next

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mb_logo_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-static {p0, v3, v4}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :none
    const/4 v0, 0x0

    return v0
.end method
