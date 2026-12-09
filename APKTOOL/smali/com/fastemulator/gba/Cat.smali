.class public final Lcom/fastemulator/gba/Cat;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static cur:I

.field public static k:[Ljava/lang/String;


# direct methods
.method public static of(Ljava/lang/String;)I
    .locals 6

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/fastemulator/gba/Cat;->k:[Ljava/lang/String;

    if-nez v0, :have

    const-string v0, "mario kart:3,mario & luigi:1,mario and luigi:1,paper mario:1,legacy of goku:1,pok\u00e9mon:11,pokemon:11,final fantasy:1,dragon quest:1,dragon warrior:1,golden sun:1,breath of fire:1,tales of:1,lufia:1,mother 3:1,kingdom hearts:1,digimon:1,shin megami:1,sword of mana:1,legend of mana:1,riviera:1,fire emblem:8,advance wars:8,tactics:8,yu-gi-oh:8,yu gi oh:8,yugioh:8,sim city:8,civilization:8,chess:8,poker:8,f-zero:3,f zero:3,need for speed:3,burnout:3,top gear:3,gt advance:3,racing:3,rally:3,nascar:3,formula:3,drift:3,moto:3,kart:3,cars:3,turbo:3,sudoku:4,puzzle:4,tetris:4,columns:4,bust-a-move:4,bust a move:4,bubble:4,puyo:4,dr. mario:4,mr. driller:4,tony hawk:5,fifa:5,nba:5,nfl:5,nhl:5,mlb:5,madden:5,tennis:5,golf:5,soccer:5,football:5,basket:5,baseball:5,snowboard:5,skate:5,volleyball:5,bowling:5,surf:5,hockey:5,olympic:5,pro evolution:5,winning eleven:5,rugby:5,cricket:5,street fighter:6,mortal kombat:6,tekken:6,king of fighters:6,boxing:6,wrestling:6,wwe:6,dragon ball:6,naruto:6,bleach:6,yu yu hakusho:6,fighter:6,fighting:6,b-daman:6,b daman:6,doom:9,wolfenstein:9,duke nukem:9,medal of honor:9,metal slug:9,ace combat:9,shooter:9,ecks vs sever:9,operation:9,strike:9,zelda:2,metroid:2,castlevania:2,batman:2,spider-man:2,spider man:2,spiderman:2,avatar:2,contra:2,ninja:2,tomb raider:2,star wars:2,transformers:2,hulk:2,x-men:2,x men:2,matrix:2,shrek:2,harry potter:2,lord of the rings:2,terminator:2,james bond:2,007:2,bionicle:2,beowulf:2,shaman king:2,blackthorne:2,bomberman:2,sonic:7,kirby:7,donkey kong:7,rayman:7,crash:7,spyro:7,mega man:7,megaman:7,wario:7,yoshi:7,klonoa:7,mario:7"

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fastemulator/gba/Cat;->k:[Ljava/lang/String;

    :have
    array-length v1, v0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :end

    aget-object v3, v0, v2

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :next

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :end
    const/16 v0, 0xa

    return v0
.end method

.method public static rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static fid(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public static upd(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 8

    invoke-static {p0}, Lcom/fastemulator/gba/MbRecent;->title(Lcom/fastemulator/gba/RomListActivity;)V

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    if-eqz v0, :hl

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " jogos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mb_count"

    invoke-static {p0, v1}, Lcom/fastemulator/gba/Cat;->fid(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :hl

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :hl
    const-string v1, "mb_cats"

    invoke-static {p0, v1}, Lcom/fastemulator/gba/Cat;->fid(Lcom/fastemulator/gba/RomListActivity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :end

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    sget v3, Lcom/fastemulator/gba/Cat;->cur:I

    const/4 v4, 0x0

    :lp
    if-ge v4, v2, :end

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v3, :off

    const/4 v6, 0x1

    goto :set

    :off
    const/4 v6, 0x0

    :set
    invoke-virtual {v5, v6}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v4, v4, 0x1

    goto :lp

    :end
    return-void
.end method

.method public static select(Lcom/fastemulator/gba/RomListActivity;I)V
    .locals 4

    sput p1, Lcom/fastemulator/gba/Cat;->cur:I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :mb_ui

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-eqz v1, :mb_bg

    check-cast v0, Lcom/fastemulator/gba/CatAdapter;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    :mb_bg
    return-void

    :mb_ui

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-eqz v1, :nl

    iget-object v1, p0, Lcom/fastemulator/gba/RomListActivity;->f:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    invoke-virtual {v1}, Landroid/widget/AbsListView;->clearChoices()V

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setSelection(I)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/RomListActivity;->l()V

    :nl
    invoke-static {p0}, Lcom/fastemulator/gba/Cat;->upd(Lcom/fastemulator/gba/RomListActivity;)V

    return-void
.end method


# Limpa so o filtro interno do adapter (indices crus); a categoria escolhida (cur) continua a mesma.
.method public static keep(Lcom/fastemulator/gba/RomListActivity;)V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/RomListActivity;->g:Landroid/widget/ArrayAdapter;

    instance-of v1, v0, Lcom/fastemulator/gba/CatAdapter;

    if-eqz v1, :mb_end

    check-cast v0, Lcom/fastemulator/gba/CatAdapter;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/fastemulator/gba/CatAdapter;->map:[I

    :mb_end
    return-void
.end method
