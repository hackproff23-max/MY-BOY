.class public Lcom/fastemulator/gba/CheatLibActivity;
.super Li4;
.source "MyBoy"

.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/text/TextWatcher;


# instance fields
.field public mode:I

.field public added:I

.field public all:Ljava/util/ArrayList;

.field public dat:Ljava/util/ArrayList;

.field public key:Ljava/util/ArrayList;

.field public disp:Ljava/util/ArrayList;

.field public idx:Ljava/util/ArrayList;

.field public ad:Landroid/widget/ArrayAdapter;

.field public lv:Landroid/widget/ListView;

.field public et:Landroid/widget/EditText;

.field public tv:Landroid/widget/TextView;

.field public bAll:Landroid/view/View;

.field public bBack:Landroid/view/View;

.field public game:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Li4;-><init>()V

    return-void
.end method

# libretro "A+B+C" -> "tipo<TAB>COD1;COD2". 16 hex = gs3, 12 hex = cb. null se nao der.
.method public static conv(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "\\+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    array-length v3, v0

    const/4 v4, 0x0

    :lp
    if-ge v4, v3, :dn

    aget-object v5, v0, v4

    const-string v6, "[^0-9A-Fa-f]"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :n16

    const-string v6, "gs3"

    goto :chk

    :n16
    const/16 v7, 0xc

    if-ne v6, v7, :bad

    const-string v6, "cb"

    :chk
    if-nez v1, :cmp

    move-object v1, v6

    goto :add

    :cmp
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :bad

    :add
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-eqz v6, :first

    const-string v6, ";"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :first
    const/4 v6, 0x0

    const/16 v7, 0x8

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :lp

    :dn
    if-nez v1, :ok

    :bad
    const/4 v0, 0x0

    return-object v0

    :ok
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final id(Ljava/lang/String;)I
    .locals 2

    const-string v0, "id"

    invoke-static {p0, p1, v0}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final msg(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

# acrescenta uma entrada (nome, dados) nas listas e a chave de busca
.method public final add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->key:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

# filtra a lista pelo texto da barra de pesquisa
.method public final refill(Ljava/lang/String;)V
    .locals 9

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->disp:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->idx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/fastemulator/gba/Cover;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fastemulator/gba/CheatLibActivity;->key:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    :lp
    if-ge v5, v3, :dn

    if-eqz v4, :hit

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :t2

    invoke-virtual {v6, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :hit

    :t2
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :nx

    :hit
    iget-object v6, p0, Lcom/fastemulator/gba/CheatLibActivity;->disp:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/fastemulator/gba/CheatLibActivity;->idx:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :nx
    add-int/lit8 v5, v5, 0x1

    goto :lp

    :dn
    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->ad:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

# tela 1: lista de jogos do txt importado
.method public final games()V
    .locals 9

    const/4 v0, 0x0

    iput v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->mode:I

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->key:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/16 v2, 0x8

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->bAll:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->bBack:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->tv:Landroid/widget/TextView;

    const-string v3, "Escolha o jogo"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ts
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "cheats_all.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :dn

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :rd
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :rend

    const-string v6, "===== "

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :body

    const-string v6, " ====="

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :body

    if-eqz v4, :newg

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/fastemulator/gba/CheatLibActivity;->add(Ljava/lang/String;Ljava/lang/String;)V

    :newg
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x6

    const/4 v7, 0x6

    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :rd

    :body
    if-eqz v4, :rd

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :rd

    :rend
    if-eqz v4, :cl

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/fastemulator/gba/CheatLibActivity;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cl
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :dn
    goto :aft

    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :ce
    move-exception v1

    :aft
    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :has

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->tv:Landroid/widget/TextView;

    const-string v1, "Nenhum jogo ainda. Toque em Importar txt."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :has
    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->et:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/CheatLibActivity;->refill(Ljava/lang/String;)V

    return-void
.end method

# tela 2: cheats do jogo escolhido (indice i da lista completa)
.method public final open(I)V
    .locals 9

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->key:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->mode:I

    iput-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->game:Ljava/lang/String;

    const-string v0, "cheat\\d+_desc\\s*=\\s*\"([^\"]*)\"\\s*cheat\\d+_code\\s*=\\s*\"([^\"]*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    :lp
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :dn

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fastemulator/gba/CheatLibActivity;->conv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :lp

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :nm

    const-string v4, "(sem nome)"

    :nm
    invoke-virtual {p0, v4, v3}, Lcom/fastemulator/gba/CheatLibActivity;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :lp

    :dn
    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->tv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->bAll:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->bBack:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->et:Landroid/widget/EditText;

    const-string v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v3}, Lcom/fastemulator/gba/CheatLibActivity;->refill(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :end

    const-string v0, "Esse jogo nao tem codigos compativeis"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->msg(Ljava/lang/String;)V

    :end
    return-void
.end method

# poe o cheat no jogo que esta rodando (mesmo caminho do botao + do app). 1 = adicionou, 0 = ja existia
.method public final put(Ljava/lang/String;Ljava/lang/String;)I
    .locals 12

    sget-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    if-nez v0, :lk

    new-instance v0, Lcom/fastemulator/gba/Link;

    invoke-direct {v0}, Lcom/fastemulator/gba/Link;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    :lk
    iget-object v0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v1, v0, Lcom/fastemulator/gba/Console;->d:Ll90;

    iget-object v2, v1, Ll90;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :dp
    if-ge v4, v3, :nd

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Leb;

    iget-object v5, v5, Leb;->b:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :dn1

    const/4 v0, 0x0

    return v0

    :dn1
    add-int/lit8 v4, v4, 0x1

    goto :dp

    :nd
    const/16 v3, 0x9

    invoke-virtual {p2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, ";"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    new-instance v5, Leb;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object p1, v5, Leb;->b:Ljava/lang/String;

    iput-object v4, v5, Leb;->c:Ljava/lang/String;

    iput-object v3, v5, Leb;->d:[Ljava/lang/String;

    const/4 v6, 0x1

    iput-boolean v6, v5, Leb;->a:Z

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v1, Ll90;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :cl
    if-ge v7, v5, :cd

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/fastemulator/gba/Console;

    add-int/lit8 v7, v7, 0x1

    const/4 v9, 0x0

    :jl
    array-length v10, v3

    if-ge v9, v10, :cl

    aget-object v10, v3, v9

    invoke-virtual {v8, v10, v4, v6}, Lcom/fastemulator/gba/Console;->addCheat(Ljava/lang/String;Ljava/lang/String;Z)I

    add-int/lit8 v9, v9, 0x1

    goto :jl

    :cd
    iput v6, p0, Lcom/fastemulator/gba/CheatLibActivity;->added:I

    const/4 v6, -0x1

    invoke-virtual {p0, v6}, Landroid/app/Activity;->setResult(I)V

    const/4 v0, 0x1

    return v0
.end method

# toque num item da lista: abre o jogo (tela 1) ou adiciona o cheat (tela 2)
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->idx:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->mode:I

    if-nez v1, :c

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->open(I)V

    return-void

    :c
    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object p1, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v1, p1}, Lcom/fastemulator/gba/CheatLibActivity;->put(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :ok

    const-string p1, "Ja adicionado: "

    goto :sh

    :ok
    const-string p1, "Adicionado: "

    :sh
    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/CheatLibActivity;->msg(Ljava/lang/String;)V

    return-void
.end method

# botao "Adicionar todos": adiciona todos os cheats que aparecem na lista filtrada
.method public mbAll(Landroid/view/View;)V
    .locals 7

    iget v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->mode:I

    const/4 v1, 0x1

    if-eq v0, v1, :go

    return-void

    :go
    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->idx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :lp
    if-ge v2, v1, :dn

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p0, v5, v6}, Lcom/fastemulator/gba/CheatLibActivity;->put(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :lp

    :dn
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " cheats adicionados"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->msg(Ljava/lang/String;)V

    return-void
.end method

.method public mbBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/fastemulator/gba/CheatLibActivity;->games()V

    return-void
.end method

.method public mbImport(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/t;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x7

    if-ne p1, v0, :out

    const/4 v0, -0x1

    if-ne p2, v0, :out

    if-eqz p3, :out

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :out

    :ts
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "cheats_all.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :cp
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cd

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :cp

    :cd
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0}, Lcom/fastemulator/gba/CheatLibActivity;->games()V

    iget-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " jogos importados"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->msg(Ljava/lang/String;)V

    return-void

    :te
    .catch Ljava/lang/Exception; {:ts .. :te} :ce

    :ce
    move-exception v0

    const-string v0, "Falha ao importar o arquivo"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->msg(Ljava/lang/String;)V

    :out
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "cheat_lib"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lcom/fastemulator/gba/Cat;->rid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->setContentView(I)V

    const-string v0, "mb_lib_list"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->lv:Landroid/widget/ListView;

    const-string v0, "mb_lib_search"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->et:Landroid/widget/EditText;

    const-string v0, "mb_lib_title"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->tv:Landroid/widget/TextView;

    const-string v0, "mb_lib_all"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->bAll:Landroid/view/View;

    const-string v0, "mb_lib_back"

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->bBack:Landroid/view/View;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->all:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->dat:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->key:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->disp:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->idx:Ljava/util/ArrayList;

    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->disp:Ljava/util/ArrayList;

    const v2, 0x1090003

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/fastemulator/gba/CheatLibActivity;->ad:Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->lv:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v1, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v1, p0, Lcom/fastemulator/gba/CheatLibActivity;->et:Landroid/widget/EditText;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/CheatLibActivity;->games()V

    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/CheatLibActivity;->refill(Ljava/lang/String;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
