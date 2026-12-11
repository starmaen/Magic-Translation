.class public final Lcom/mastermod/survey/ChatOverlay;
.super Ljava/lang/Object;
.source "ChatOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/ChatOverlay$ParsedResponse;,
        Lcom/mastermod/survey/ChatOverlay$ResponsePart;,
        Lcom/mastermod/survey/ChatOverlay$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChatOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatOverlay.kt\ncom/mastermod/survey/ChatOverlay\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1492:1\n1#2:1493\n1869#3,2:1494\n1068#3:1496\n1068#3:1497\n1869#3,2:1498\n1869#3,2:1500\n*S KotlinDebug\n*F\n+ 1 ChatOverlay.kt\ncom/mastermod/survey/ChatOverlay\n*L\n971#1:1494,2\n1006#1:1496\n1010#1:1497\n1349#1:1498,2\n1148#1:1500,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00de\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\"\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0016\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001:\u0004\u00d5\u0001\u00d6\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\'H\u0002J\u0010\u0010&\u001a\u00020%2\u0006\u0010(\u001a\u00020%H\u0002J\u0016\u0010o\u001a\u00020\u00112\u0006\u0010p\u001a\u00020\'2\u0006\u0010q\u001a\u00020\'J\u0006\u0010r\u001a\u00020\u0011J\u0006\u0010s\u001a\u00020\u0011J\u0006\u0010t\u001a\u00020\u000fJ\u0006\u0010u\u001a\u00020\u0011J\u0018\u0010v\u001a\u00020\u00112\u0010\u0008\u0002\u0010w\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0017J\u0010\u0010x\u001a\u00020\u00112\u0008\u0008\u0002\u0010y\u001a\u00020\u000fJ\u0008\u0010z\u001a\u00020\u0011H\u0002J\u0008\u0010{\u001a\u00020\u0011H\u0002J\u0008\u0010|\u001a\u00020\u0011H\u0002J\u0008\u0010}\u001a\u00020\u0011H\u0002J\u0008\u0010~\u001a\u00020\'H\u0002J\u001a\u0010\u007f\u001a\u00020\u00112\u0007\u0010\u0080\u0001\u001a\u00020\u000f2\u0007\u0010\u0081\u0001\u001a\u00020\'H\u0002J\t\u0010\u0082\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u0083\u0001\u001a\u00020\u0011H\u0002J\u0017\u0010\u0084\u0001\u001a\u00020\u00112\u0006\u0010p\u001a\u00020\'2\u0006\u0010q\u001a\u00020\'J\u0007\u0010\u0085\u0001\u001a\u00020\u0011J<\u0010\u0086\u0001\u001a\u00020\u00112\t\u0008\u0002\u0010\u0087\u0001\u001a\u00020\'2\t\u0008\u0002\u0010\u0088\u0001\u001a\u00020\'2\n\u0008\u0002\u0010\u0089\u0001\u001a\u00030\u008a\u00012\u0011\u0008\u0002\u0010\u008b\u0001\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0017J\t\u0010\u008c\u0001\u001a\u00020\'H\u0002J\t\u0010\u008d\u0001\u001a\u00020\'H\u0002J\t\u0010\u008e\u0001\u001a\u00020\'H\u0002J\t\u0010\u008f\u0001\u001a\u00020\'H\u0002J\u000c\u0010\u0090\u0001\u001a\u0005\u0018\u00010\u0091\u0001H\u0002J\t\u0010\u0092\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u0093\u0001\u001a\u00020\u0011H\u0002J\n\u0010\u0094\u0001\u001a\u00030\u0095\u0001H\u0002J\t\u0010\u0096\u0001\u001a\u00020\'H\u0002J\t\u0010\u0097\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u0098\u0001\u001a\u00020\'H\u0002J\t\u0010\u0099\u0001\u001a\u00020\'H\u0002J\t\u0010\u009a\u0001\u001a\u00020\'H\u0002J\t\u0010\u009b\u0001\u001a\u00020\'H\u0002J\t\u0010\u009c\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u009d\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u009e\u0001\u001a\u00020\u0011H\u0002J\u000f\u0010\u009f\u0001\u001a\u00020\u000f2\u0006\u0010\u000e\u001a\u00020\nJ\u0007\u0010\u00a0\u0001\u001a\u00020\u000fJ\u0010\u0010\u00a1\u0001\u001a\u00020\u000f2\u0007\u0010\u00a2\u0001\u001a\u00020\nJ\u001b\u0010\u00a3\u0001\u001a\u00020\u000f2\u0007\u0010\u00a4\u0001\u001a\u00020\n2\t\u0008\u0002\u0010\u00a5\u0001\u001a\u00020\u000fJ\u0013\u0010\u00a6\u0001\u001a\u00030\u00a7\u00012\u0007\u0010\u00a2\u0001\u001a\u00020\nH\u0002J\"\u0010\u00a8\u0001\u001a\u0012\u0012\u0005\u0012\u00030\u00aa\u0001\u0012\u0004\u0012\u00020\n\u0018\u00010\u00a9\u00012\u0007\u0010\u00ab\u0001\u001a\u00020\nH\u0002J:\u0010\u00ac\u0001\u001a\u00020C2\u0007\u0010\u00ad\u0001\u001a\u00020\n2\u0007\u0010\u00ae\u0001\u001a\u00020\n2\u0007\u0010\u00af\u0001\u001a\u00020\n2\u0007\u0010\u00b0\u0001\u001a\u00020\u000f2\u000b\u0008\u0002\u0010\u00b1\u0001\u001a\u0004\u0018\u00010\nH\u0002J\u001b\u0010\u00b2\u0001\u001a\u0002072\u0007\u0010\u00a2\u0001\u001a\u00020\n2\u0007\u0010\u00a5\u0001\u001a\u00020\u000fH\u0002J\u0010\u0010\u00b3\u0001\u001a\u00020\u000f2\u0007\u0010\u00a2\u0001\u001a\u00020\nJ\u0018\u0010\u00b4\u0001\u001a\u00020\u00112\u0006\u0010\u000e\u001a\u00020\n2\u0007\u0010\u00b5\u0001\u001a\u00020\u000fJ\u0007\u0010\u00b6\u0001\u001a\u00020\u000fJ\t\u0010\u00b7\u0001\u001a\u00020\u0011H\u0002J\t\u0010\u00b8\u0001\u001a\u00020GH\u0002J\t\u0010\u00b9\u0001\u001a\u000207H\u0002J\t\u0010\u00ba\u0001\u001a\u00020CH\u0002J5\u0010\u00bb\u0001\u001a\u00020W2\u0007\u0010\u00bc\u0001\u001a\u00020\n2\u0007\u0010\u00bd\u0001\u001a\u00020\n2\t\u0008\u0002\u0010\u00be\u0001\u001a\u00020\u000f2\r\u0010\u00bf\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0017H\u0002J\n\u0010\u00c0\u0001\u001a\u00030\u00c1\u0001H\u0002J\t\u0010\u00c2\u0001\u001a\u00020SH\u0002J\t\u0010\u00c3\u0001\u001a\u00020CH\u0002J\t\u0010\u00c4\u0001\u001a\u00020\u0011H\u0002J \u0010\u00c5\u0001\u001a\u00020W2\u0006\u0010\u000e\u001a\u00020\n2\r\u0010\u00bf\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0017H\u0002J7\u0010\u00c6\u0001\u001a\u00030\u00c7\u00012\u0007\u0010\u00c8\u0001\u001a\u00020\'2\u0007\u0010\u00c9\u0001\u001a\u00020%2\u0007\u0010\u00ca\u0001\u001a\u00020%2\u0007\u0010\u00cb\u0001\u001a\u00020%2\u0007\u0010\u00cc\u0001\u001a\u00020%H\u0002J\'\u0010\u00cd\u0001\u001a\u00030\u00ce\u00012\u0007\u0010\u00cf\u0001\u001a\u00020\'2\u0007\u0010\u00d0\u0001\u001a\u00020\'2\t\u0008\u0002\u0010\u00d1\u0001\u001a\u00020%H\u0002J\u0012\u0010\u00d2\u0001\u001a\u00020\n2\u0007\u0010\u00d3\u0001\u001a\u00020\nH\u0002J\t\u0010\u00d4\u0001\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000Ra\u0010\u0008\u001aI\u0012\u0013\u0012\u00110\n\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\r\u0012\u0013\u0012\u00110\n\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u000e\u0012\u0013\u0012\u00110\u000f\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u0010\u0012\u0004\u0012\u00020\u0011\u0018\u00010\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\"\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001bR\"\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\u0019\"\u0004\u0008\u001e\u0010\u001bR\"\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010\u0019\"\u0004\u0008!\u0010\u001bR\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u00103\u001a\u00020\'\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00084\u00105R\u0011\u00106\u001a\u000207\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00088\u00109R\u001e\u0010;\u001a\u00020\'2\u0006\u0010:\u001a\u00020\'@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008<\u00105R\u001e\u0010=\u001a\u00020\'2\u0006\u0010:\u001a\u00020\'@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008>\u00105R\u000e\u0010?\u001a\u00020@X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020@X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020GX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010H\u001a\u00020\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010I\u001a\u00020\'8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008J\u00105R\u0014\u0010K\u001a\u00020\'8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008L\u00105R\u0014\u0010M\u001a\u00020\'8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008N\u00105R\u000e\u0010O\u001a\u00020%X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Q\u001a\u00020CX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010R\u001a\u00020SX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020UX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010V\u001a\u00020WX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020WX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010Y\u001a\u0004\u0018\u00010WX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Z\u001a\u0008\u0012\u0004\u0012\u0002070[X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010]\u001a\u0004\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010^\u001a\u0004\u0018\u00010WX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010a\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010bR\u0012\u0010c\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010bR\u0010\u0010d\u001a\u0004\u0018\u00010eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010f\u001a\u0004\u0018\u00010gX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010h\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010iR\u000e\u0010j\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010k\u001a\u00020\u000f2\u0006\u0010:\u001a\u00020\u000f@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008k\u0010lR\u000e\u0010m\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010n\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00d7\u0001"
    }
    d2 = {
        "Lcom/mastermod/survey/ChatOverlay;",
        "",
        "context",
        "Landroid/content/Context;",
        "windowManager",
        "Landroid/view/WindowManager;",
        "<init>",
        "(Landroid/content/Context;Landroid/view/WindowManager;)V",
        "onUserMessage",
        "Lkotlin/Function3;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "prompt",
        "label",
        "",
        "needsScreen",
        "",
        "getOnUserMessage",
        "()Lkotlin/jvm/functions/Function3;",
        "setOnUserMessage",
        "(Lkotlin/jvm/functions/Function3;)V",
        "onMemoryClick",
        "Lkotlin/Function0;",
        "getOnMemoryClick",
        "()Lkotlin/jvm/functions/Function0;",
        "setOnMemoryClick",
        "(Lkotlin/jvm/functions/Function0;)V",
        "onAccountClick",
        "getOnAccountClick",
        "setOnAccountClick",
        "onChatClosed",
        "getOnChatClosed",
        "setOnChatClosed",
        "main",
        "Landroid/os/Handler;",
        "dpScale",
        "",
        "dp",
        "",
        "v",
        "BG",
        "CARD",
        "BTN",
        "ACCENT",
        "USER_BUBBLE",
        "TEXT",
        "MUTED",
        "ACCENT_LT",
        "GREEN",
        "AMBER",
        "ballSize",
        "getBallSize",
        "()I",
        "ballView",
        "Landroid/view/View;",
        "getBallView",
        "()Landroid/view/View;",
        "value",
        "ballX",
        "getBallX",
        "ballY",
        "getBallY",
        "ballParams",
        "Landroid/view/WindowManager$LayoutParams;",
        "ballAttached",
        "chatPanel",
        "Landroid/widget/LinearLayout;",
        "chatParams",
        "chatAttached",
        "pointerHost",
        "Landroid/widget/FrameLayout;",
        "lastPointerHostWidth",
        "pointerWidth",
        "getPointerWidth",
        "pointerHeight",
        "getPointerHeight",
        "pointerOverlapHeight",
        "getPointerOverlapHeight",
        "CHAT_HEIGHT_FRACTION",
        "tailCenterX",
        "messagesLayout",
        "scrollView",
        "Landroid/widget/ScrollView;",
        "inputField",
        "Landroid/widget/EditText;",
        "statusDot",
        "Landroid/widget/TextView;",
        "statusLabel",
        "sendButton",
        "actionChips",
        "",
        "requestBusy",
        "currentBubbleParent",
        "currentBubbleText",
        "suspended",
        "useScreen",
        "savedBallY",
        "Ljava/lang/Integer;",
        "savedBallX",
        "ballAnim",
        "Landroid/animation/ValueAnimator;",
        "keyboardListener",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "lastKeyboardVisible",
        "Ljava/lang/Boolean;",
        "pendingInsetsAdjust",
        "isChatOpen",
        "()Z",
        "BALL_FLAGS",
        "CHAT_FLAGS",
        "start",
        "x",
        "y",
        "suspend",
        "resume",
        "onScreenConfigurationChanged",
        "destroy",
        "openChat",
        "onOpened",
        "closeChat",
        "restorePosition",
        "enterChatMode",
        "attachChatWindow",
        "detachChatWindow",
        "startKeyboardListener",
        "detectKeyboardHeight",
        "applyKeyboardVisibility",
        "visible",
        "reportedImeHeight",
        "stopKeyboardListener",
        "applyBallMode",
        "moveBall",
        "cancelBallAnimation",
        "animateBall",
        "toX",
        "toY",
        "duration",
        "",
        "onEnd",
        "chatHeight",
        "realScreenH",
        "realScreenW",
        "chatTopForBall",
        "currentBallBoundsInChat",
        "Landroid/graphics/RectF;",
        "alignChatWindowToBall",
        "updatePointerPosition",
        "systemSafeInsets",
        "Landroid/graphics/Rect;",
        "navBarHeight",
        "applyChatSystemPadding",
        "navigationBarResourceHeight",
        "navigationBarResourceWidth",
        "minimumChatWindowHeight",
        "dockTop",
        "pushBallParams",
        "pushChatParams",
        "hideKeyboard",
        "addUserBubble",
        "startAssistantBubble",
        "updateStream",
        "text",
        "finalizeAssistantBubble",
        "fullText",
        "isError",
        "parseResponseSections",
        "Lcom/mastermod/survey/ChatOverlay$ParsedResponse;",
        "parseResponseHeading",
        "Lkotlin/Pair;",
        "Lcom/mastermod/survey/ChatOverlay$ResponsePart;",
        "line",
        "buildResponseCard",
        "title",
        "icon",
        "body",
        "isPrimary",
        "copyText",
        "buildPlainResponseCard",
        "addNoteRow",
        "setStatus",
        "busy",
        "clearMessages",
        "buildUI",
        "buildPointerRow",
        "buildHandle",
        "buildHeader",
        "headerIcon",
        "symbol",
        "description",
        "muted",
        "onClick",
        "buildChips",
        "Landroid/widget/HorizontalScrollView;",
        "buildMessages",
        "buildInputBar",
        "doSend",
        "chip",
        "corners",
        "Landroid/graphics/drawable/GradientDrawable;",
        "color",
        "tl",
        "tr",
        "br",
        "bl",
        "llp",
        "Landroid/widget/LinearLayout$LayoutParams;",
        "w",
        "h",
        "weight",
        "clean",
        "t",
        "scrollBottom",
        "ResponsePart",
        "ParsedResponse",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final ACCENT:I

.field private final ACCENT_LT:I

.field private final AMBER:I

.field private final BALL_FLAGS:I

.field private final BG:I

.field private final BTN:I

.field private final CARD:I

.field private final CHAT_FLAGS:I

.field private final CHAT_HEIGHT_FRACTION:F

.field private final GREEN:I

.field private final MUTED:I

.field private final TEXT:I

.field private final USER_BUBBLE:I

.field private final actionChips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private ballAnim:Landroid/animation/ValueAnimator;

.field private ballAttached:Z

.field private ballParams:Landroid/view/WindowManager$LayoutParams;

.field private final ballSize:I

.field private final ballView:Landroid/view/View;

.field private ballX:I

.field private ballY:I

.field private chatAttached:Z

.field private chatPanel:Landroid/widget/LinearLayout;

.field private chatParams:Landroid/view/WindowManager$LayoutParams;

.field private final context:Landroid/content/Context;

.field private currentBubbleParent:Landroid/widget/LinearLayout;

.field private currentBubbleText:Landroid/widget/TextView;

.field private final dpScale:F

.field private inputField:Landroid/widget/EditText;

.field private isChatOpen:Z

.field private keyboardListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private lastKeyboardVisible:Ljava/lang/Boolean;

.field private lastPointerHostWidth:I

.field private final main:Landroid/os/Handler;

.field private messagesLayout:Landroid/widget/LinearLayout;

.field private onAccountClick:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private onChatClosed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private onMemoryClick:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private onUserMessage:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private pendingInsetsAdjust:Z

.field private pointerHost:Landroid/widget/FrameLayout;

.field private volatile requestBusy:Z

.field private savedBallX:Ljava/lang/Integer;

.field private savedBallY:Ljava/lang/Integer;

.field private scrollView:Landroid/widget/ScrollView;

.field private sendButton:Landroid/widget/TextView;

.field private statusDot:Landroid/widget/TextView;

.field private statusLabel:Landroid/widget/TextView;

.field private suspended:Z

.field private tailCenterX:I

.field private useScreen:Z

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/WindowManager;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    .line 42
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->dpScale:F

    .line 47
    const-string p2, "#0f1117"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->BG:I

    .line 48
    const-string p2, "#1a1d27"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    .line 49
    const-string p2, "#2a2f42"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    .line 50
    const-string p2, "#6366f1"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT:I

    .line 51
    const-string p2, "#4f46e5"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->USER_BUBBLE:I

    .line 52
    const-string p2, "#e8eaf0"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    .line 53
    const-string p2, "#8b90a0"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->MUTED:I

    .line 54
    const-string p2, "#a5b4fc"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    .line 55
    const-string p2, "#34d399"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->GREEN:I

    .line 56
    const-string p2, "#fbbf24"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->AMBER:I

    const/16 p2, 0x41

    .line 58
    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    .line 59
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/mastermod/survey/R$layout;->floating_ball:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const p1, 0x3f4ccccd    # 0.8f

    .line 84
    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->CHAT_HEIGHT_FRACTION:F

    const/16 p1, 0x78

    .line 86
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->tailCenterX:I

    .line 94
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->actionChips:Ljava/util/List;

    const/4 p1, 0x1

    .line 101
    iput-boolean p1, p0, Lcom/mastermod/survey/ChatOverlay;->useScreen:Z

    const/16 p1, 0x208

    .line 118
    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->BALL_FLAGS:I

    const/16 p1, 0x120

    .line 127
    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->CHAT_FLAGS:I

    return-void
.end method

.method public static final synthetic access$currentBallBoundsInChat(Lcom/mastermod/survey/ChatOverlay;)Landroid/graphics/RectF;
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->currentBallBoundsInChat()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$dp(Lcom/mastermod/survey/ChatOverlay;F)F
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getBG$p(Lcom/mastermod/survey/ChatOverlay;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->BG:I

    return p0
.end method

.method public static final synthetic access$getPointerHeight(Lcom/mastermod/survey/ChatOverlay;)I
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerHeight()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getPointerWidth(Lcom/mastermod/survey/ChatOverlay;)I
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerWidth()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTailCenterX$p(Lcom/mastermod/survey/ChatOverlay;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->tailCenterX:I

    return p0
.end method

.method static final addNoteRow$lambda$57(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V
    .locals 5

    .line 1125
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const-string v0, "messagesLayout"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1126
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1127
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 1128
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 1129
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0x8

    .line 1130
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-virtual {v1, v2, v3, v4, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1125
    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1132
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->scrollBottom()Z

    return-void
.end method

.method static final addUserBubble$lambda$32(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V
    .locals 8

    .line 820
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    move-object v2, p0

    .line 821
    invoke-static/range {v2 .. v7}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    move-object v1, v2

    const/16 v2, 0x32

    .line 825
    invoke-direct {v1, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {v1, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/4 v7, 0x2

    invoke-direct {v1, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v2, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 824
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    .line 821
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    new-instance p0, Landroid/widget/TextView;

    iget-object v2, v1, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {p0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 829
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 830
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 831
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0xe

    .line 832
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {v1, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-direct {v1, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2, v4, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 833
    iget v2, v1, Lcom/mastermod/survey/ChatOverlay;->USER_BUBBLE:I

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay;->corners(IFFFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 834
    invoke-virtual {p0, v7}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 835
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800005

    invoke-direct {p1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    check-cast p0, Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 841
    iget-object p0, v1, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    if-nez p0, :cond_0

    const-string p0, "messagesLayout"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 842
    invoke-direct {v1}, Lcom/mastermod/survey/ChatOverlay;->scrollBottom()Z

    return-void
.end method

.method private final alignChatWindowToBall()V
    .locals 7

    .line 632
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x2

    .line 634
    :try_start_0
    new-array v1, v0, [I

    .line 635
    new-array v0, v0, [I

    .line 636
    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 637
    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    const-string v2, "chatPanel"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_1
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    const/4 v2, 0x1

    .line 638
    aget v1, v1, v2

    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/2addr v1, v4

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerOverlapHeight()I

    move-result v4

    sub-int/2addr v1, v4

    .line 639
    aget v0, v0, v2

    sub-int/2addr v1, v0

    .line 640
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    if-gt v0, v4, :cond_2

    goto/16 :goto_3

    .line 642
    :cond_2
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "chatParams"

    if-nez v0, :cond_3

    :try_start_1
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_3
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v5, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v3

    :cond_4
    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    add-int/2addr v0, v5

    .line 643
    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v5, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v3

    :cond_5
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v6, v1

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 644
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v1, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_6
    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 645
    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v2, :cond_7

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    move-object v3, v2

    :goto_0
    iget v2, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v0, v2

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    goto :goto_2

    .line 647
    :cond_8
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v0

    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v2, :cond_9

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    move-object v3, v2

    :goto_1
    iget v2, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v0, v2

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 644
    :goto_2
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 649
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushChatParams()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 651
    const-string/jumbo v0, "\u062a\u0639\u0630\u0631\u062a \u0645\u062d\u0627\u0630\u0627\u0629 \u0633\u0647\u0645 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0645\u0639 \u0627\u0644\u0643\u0631\u0629"

    check-cast p0, Ljava/lang/Throwable;

    const-string v1, "MastermoD"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    :goto_3
    return-void
.end method

.method public static synthetic animateBall$default(Lcom/mastermod/survey/ChatOverlay;IIJLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 517
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    .line 518
    iget p2, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    const-wide/16 p3, 0x12c

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    const/4 p5, 0x0

    :cond_3
    move-object p7, p5

    move-wide p5, p3

    move p3, p1

    move p4, p2

    move-object p2, p0

    .line 516
    invoke-virtual/range {p2 .. p7}, Lcom/mastermod/survey/ChatOverlay;->animateBall(IIJLkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method static final animateBall$lambda$16$lambda$15(Lcom/mastermod/survey/ChatOverlay;IIIILandroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "a"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 534
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p5

    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float/2addr p1, p5

    add-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p2, p3

    sub-int/2addr p4, p3

    int-to-float p3, p4

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    float-to-int p2, p2

    .line 535
    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/ChatOverlay;->moveBall(II)V

    return-void
.end method

.method private final applyBallMode()V
    .locals 2

    .line 487
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 488
    const-string v0, "ballParams"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 489
    :cond_1
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 490
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x33

    .line 491
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 492
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->BALL_FLAGS:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 493
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 494
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 496
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushBallParams()V

    return-void
.end method

.method private final applyChatSystemPadding()V
    .locals 4

    .line 754
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 755
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->systemSafeInsets()Landroid/graphics/Rect;

    move-result-object v0

    .line 756
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 757
    :goto_0
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p0, :cond_2

    const-string p0, "chatPanel"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_2
    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0, v3, v2, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private final applyKeyboardVisibility(ZI)V
    .locals 5

    .line 434
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 435
    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    .line 436
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v0

    .line 437
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navBarHeight()I

    move-result v1

    .line 439
    const-string v2, "chatParams"

    const/4 v3, 0x0

    if-eqz p1, :cond_9

    int-to-float p1, v0

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr p1, v4

    float-to-int p1, p1

    add-int/2addr p1, v1

    .line 444
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 445
    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/16 v4, 0x64

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    if-le v1, v4, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, v3

    :goto_0
    if-eqz p2, :cond_3

    .line 444
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 446
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p2, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v3

    :cond_2
    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int p2, v0, p2

    const/16 v1, 0x78

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    sub-int/2addr p2, v4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {p2, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    :cond_3
    sub-int/2addr v0, p1

    .line 448
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p1, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_4
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    const/16 p2, 0xa0

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    add-int/2addr p1, v1

    invoke-static {v0, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 449
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_5
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 450
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->systemSafeInsets()Landroid/graphics/Rect;

    move-result-object p2

    .line 451
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    const-string v0, "chatPanel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_6
    iget v1, p2, Landroid/graphics/Rect;->left:I

    iget p2, p2, Landroid/graphics/Rect;->right:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, p2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 452
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p2, :cond_7

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v3

    :cond_7
    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p2, p1, :cond_d

    .line 453
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p2, :cond_8

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    move-object v3, p2

    :goto_1
    iput p1, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 454
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushChatParams()V

    return-void

    .line 458
    :cond_9
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p1, :cond_a

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_a
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v0, p1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result p1

    invoke-static {v0, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 459
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyChatSystemPadding()V

    .line 460
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p2, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v3

    :cond_b
    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p2, p1, :cond_d

    .line 461
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p2, :cond_c

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_c
    move-object v3, p2

    :goto_2
    iput p1, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 462
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushChatParams()V

    :cond_d
    :goto_3
    return-void
.end method

.method private final attachChatWindow()V
    .locals 11

    .line 309
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_0

    return-void

    .line 313
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->dockTop()I

    move-result v0

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 314
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenW()I

    move-result v0

    const/16 v1, 0x8

    .line 315
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    .line 316
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int/2addr v0, v3

    sub-int/2addr v0, v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-static {v2, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 317
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "ballParams"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 318
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 319
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushBallParams()V

    .line 320
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 322
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->chatTopForBall()I

    move-result v0

    .line 323
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v7

    .line 327
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyChatSystemPadding()V

    .line 328
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const-string v4, "chatPanel"

    if-nez v3, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_3
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 330
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    .line 331
    iput-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    .line 333
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    .line 337
    iget v9, p0, Lcom/mastermod/survey/ChatOverlay;->CHAT_FLAGS:I

    const/4 v10, -0x3

    const/4 v6, -0x1

    const/16 v8, 0x7f6

    .line 333
    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v3, 0x33

    .line 342
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v3, 0x30

    .line 343
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 344
    iput v1, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 345
    iput v0, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 333
    iput-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    .line 348
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_4
    check-cast v1, Landroid/view/View;

    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v3, :cond_5

    const-string v3, "chatParams"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_5
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 349
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    .line 351
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->updatePointerPosition()V

    .line 352
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    move-object v2, v0

    :goto_0
    new-instance v0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda27;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 361
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->startKeyboardListener()V

    return-void
.end method

.method static final attachChatWindow$lambda$7(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 353
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_0

    .line 354
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->alignChatWindowToBall()V

    .line 355
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyChatSystemPadding()V

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->pointerHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const-string v0, "pointerHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda19;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final attachChatWindow$lambda$7$lambda$6(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 357
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->updatePointerPosition()V

    return-void
.end method

.method private final buildChips()Landroid/widget/HorizontalScrollView;
    .locals 6

    .line 1344
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1345
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1346
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1347
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xc

    .line 1348
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v1, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1349
    sget-object v1, Lcom/mastermod/survey/Constants;->INSTANCE:Lcom/mastermod/survey/Constants;

    invoke-virtual {v1}, Lcom/mastermod/survey/Constants;->getACTIONS()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1498
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1350
    new-instance v5, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0, v3, v4}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda18;-><init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v4, v5}, Lcom/mastermod/survey/ChatOverlay;->chip(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    .line 1353
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->actionChips:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1354
    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 1346
    :cond_0
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static final buildChips$lambda$85$lambda$84$lambda$83$lambda$82(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    .line 1351
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onUserMessage:Lkotlin/jvm/functions/Function3;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, p1, p2, v0}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1352
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final buildHandle()Landroid/view/View;
    .locals 8

    .line 1248
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1249
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1250
    const-string v2, "#3a3d50"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 1251
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1249
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x28

    .line 1253
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    const/4 v1, 0x1

    .line 1254
    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v1, 0xa

    .line 1255
    invoke-direct {v2, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v1, 0x16

    .line 1257
    invoke-direct {v2, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1253
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private final buildHeader()Landroid/widget/LinearLayout;
    .locals 14

    .line 1266
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1267
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, 0x4

    .line 1268
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1270
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1271
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1272
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1273
    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x2

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0xc

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v7, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1275
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1276
    const-string/jumbo v6, "\u2728 Magic Translation"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1277
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41700000    # 15.0f

    .line 1278
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1279
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    .line 1280
    invoke-direct {p0, v4, v6, v7}, Lcom/mastermod/survey/ChatOverlay;->llp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1275
    check-cast v5, Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1283
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1284
    const-string/jumbo v6, "\u25cf"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1285
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->GREEN:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41300000    # 11.0f

    .line 1286
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1287
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v5, v4, v4, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1283
    iput-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->statusDot:Landroid/widget/TextView;

    .line 1289
    check-cast v5, Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1291
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1292
    const-string/jumbo v6, "\u062c\u0627\u0647\u0632"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1293
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->MUTED:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 1294
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1295
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v5, v4, v4, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1291
    iput-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->statusLabel:Landroid/widget/TextView;

    .line 1297
    check-cast v5, Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1270
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1300
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1301
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800015

    .line 1302
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1303
    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1305
    new-instance v11, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda7;

    invoke-direct {v11, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda7;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string/jumbo v8, "\ud83d\udc64"

    const-string/jumbo v9, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a"

    const/4 v10, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Lcom/mastermod/survey/ChatOverlay;->headerIcon$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroid/widget/TextView;

    move-result-object p0

    move-object v4, v7

    check-cast p0, Landroid/view/View;

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1308
    new-instance v8, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda8;

    invoke-direct {v8, v4}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda8;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    const/4 v9, 0x4

    const/4 v10, 0x0

    const-string/jumbo v5, "\ud83e\udde0"

    const-string/jumbo v6, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629 \u0648\u0627\u0644\u062a\u0641\u0627\u0635\u064a\u0644"

    const/4 v7, 0x0

    invoke-static/range {v4 .. v10}, Lcom/mastermod/survey/ChatOverlay;->headerIcon$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroid/widget/TextView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1311
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda9;

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda9;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    const-string/jumbo v2, "\u2715"

    const-string/jumbo v5, "\u0625\u063a\u0644\u0627\u0642 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    invoke-direct {v4, v2, v5, v1, p0}, Lcom/mastermod/survey/ChatOverlay;->headerIcon(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1300
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static final buildHeader$lambda$77$lambda$76$lambda$73(Lcom/mastermod/survey/ChatOverlay;)Lkotlin/Unit;
    .locals 0

    .line 1306
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onAccountClick:Lkotlin/jvm/functions/Function0;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 1307
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final buildHeader$lambda$77$lambda$76$lambda$74(Lcom/mastermod/survey/ChatOverlay;)Lkotlin/Unit;
    .locals 0

    .line 1309
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onMemoryClick:Lkotlin/jvm/functions/Function0;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 1310
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final buildHeader$lambda$77$lambda$76$lambda$75(Lcom/mastermod/survey/ChatOverlay;)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1312
    invoke-static {p0, v2, v0, v1}, Lcom/mastermod/survey/ChatOverlay;->closeChat$default(Lcom/mastermod/survey/ChatOverlay;ZILjava/lang/Object;)V

    .line 1313
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final buildInputBar()Landroid/widget/LinearLayout;
    .locals 14

    .line 1371
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1372
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1373
    const-string v2, "#0a0c14"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1375
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1376
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800015

    .line 1377
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0xc

    .line 1378
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0x10

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v9

    const/4 v10, 0x2

    invoke-direct {p0, v10}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v2, v5, v7, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1379
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1380
    const-string/jumbo v7, "\ud83d\udc41 \u064a\u0631\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1381
    iget v7, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 1382
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1383
    new-instance v7, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, v5}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1379
    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1375
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1391
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1392
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1393
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0xa

    .line 1394
    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v2, v7, v6, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1396
    new-instance v5, Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1397
    const-string/jumbo v6, "\u0627\u0633\u0623\u0644 \u0639\u0646 \u0623\u064a \u0634\u064a\u0621 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629..."

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1398
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->MUTED:I

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1399
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 1400
    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1401
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1402
    iget v7, p0, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x41b00000    # 22.0f

    .line 1403
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v9

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1404
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    iget v9, p0, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    invoke-virtual {v6, v1, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1401
    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1406
    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v5, v1, v6, v8, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    const/4 v1, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1407
    invoke-direct {p0, v3, v1, v4}, Lcom/mastermod/survey/ChatOverlay;->llp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x4

    .line 1408
    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1409
    invoke-virtual {v5, v10}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 1410
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda11;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1396
    iput-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    .line 1419
    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1421
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1422
    const-string/jumbo v3, "\u27a4"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1423
    const-string/jumbo v3, "\u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0633\u0624\u0627\u0644"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v3, -0x1

    .line 1424
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 1425
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v3, 0x11

    .line 1426
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x2c

    .line 1427
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v9

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v11, 0x0

    move v10, v9

    move-object v8, p0

    .line 1428
    invoke-static/range {v8 .. v13}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    const/16 v3, 0x8

    invoke-direct {v8, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1429
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1430
    iget v3, v8, Lcom/mastermod/survey/ChatOverlay;->ACCENT:I

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1431
    invoke-direct {v8, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v3

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1429
    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1433
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda22;

    invoke-direct {p0, v8}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda22;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1435
    iput-object v1, v8, Lcom/mastermod/survey/ChatOverlay;->sendButton:Landroid/widget/TextView;

    .line 1436
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1391
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lcom/mastermod/survey/LensChip;->attach(Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method static final buildInputBar$lambda$99$lambda$90$lambda$89$lambda$88(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 1384
    iget-boolean p2, p0, Lcom/mastermod/survey/ChatOverlay;->useScreen:Z

    xor-int/lit8 v0, p2, 0x1

    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->useScreen:Z

    if-nez p2, :cond_0

    .line 1385
    const-string/jumbo p2, "\ud83d\udc41 \u064a\u0631\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    goto :goto_0

    :cond_0
    const-string/jumbo p2, "\u270f\ufe0f \u0646\u0635 \u0641\u0642\u0637"

    :goto_0
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1386
    iget-boolean p2, p0, Lcom/mastermod/survey/ChatOverlay;->useScreen:Z

    if-eqz p2, :cond_1

    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    goto :goto_1

    :cond_1
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->MUTED:I

    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method static final buildInputBar$lambda$99$lambda$98$lambda$93$lambda$92(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x4

    if-ne p2, p1, :cond_0

    .line 1412
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->doSend()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static final buildInputBar$lambda$99$lambda$98$lambda$97$lambda$96(Lcom/mastermod/survey/ChatOverlay;Landroid/view/View;)V
    .locals 0

    .line 1433
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->doSend()V

    return-void
.end method

.method private final buildMessages()Landroid/widget/ScrollView;
    .locals 5

    .line 1360
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x1

    .line 1361
    invoke-direct {p0, v3, v1, v2}, Lcom/mastermod/survey/ChatOverlay;->llp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1360
    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->scrollView:Landroid/widget/ScrollView;

    .line 1363
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1364
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x8

    .line 1365
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1363
    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    .line 1367
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->scrollView:Landroid/widget/ScrollView;

    const-string v1, "scrollView"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    if-nez v3, :cond_1

    const-string v3, "messagesLayout"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_1
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1368
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->scrollView:Landroid/widget/ScrollView;

    if-nez p0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    return-object v2

    :cond_2
    return-object p0
.end method

.method private final buildPlainResponseCard(Ljava/lang/String;Z)Landroid/view/View;
    .locals 7

    .line 1110
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1111
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_0

    .line 1112
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->AMBER:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 1113
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x2

    .line 1114
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 p1, 0x3

    .line 1115
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/16 p1, 0xe

    .line 1116
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_1

    .line 1117
    const-string p1, "#2a2116"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_1
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    :goto_1
    move v2, p1

    const/high16 v5, 0x41700000    # 15.0f

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v3, 0x41700000    # 15.0f

    const/high16 v4, 0x41700000    # 15.0f

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay;->corners(IFFFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1118
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    const/4 p2, -0x2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x8

    .line 1121
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    .line 1118
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1110
    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final buildPointerRow()Landroid/widget/FrameLayout;
    .locals 8

    .line 1234
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1235
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerHeight()I

    move-result v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v3, -0x1

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p0, 0x0

    .line 1236
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1237
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1238
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1239
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda34;

    invoke-direct {p0, v0, v2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda34;-><init>(Landroid/widget/FrameLayout;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1234
    iput-object v0, v2, Lcom/mastermod/survey/ChatOverlay;->pointerHost:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static final buildPointerRow$lambda$65$lambda$64(Landroid/widget/FrameLayout;Lcom/mastermod/survey/ChatOverlay;Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_0

    .line 1241
    new-instance p2, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda1;

    invoke-direct {p2, p1}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static final buildPointerRow$lambda$65$lambda$64$lambda$63(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 1241
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->updatePointerPosition()V

    return-void
.end method

.method private final buildResponseCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    .line 1036
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1037
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xe

    .line 1038
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1039
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz p4, :cond_0

    .line 1040
    const-string v4, "#191d2d"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    goto :goto_0

    :cond_0
    iget v4, p0, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    :goto_0
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 1041
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1042
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    if-eqz p4, :cond_1

    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT:I

    goto :goto_1

    :cond_1
    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    :goto_1
    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1039
    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1044
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x9

    .line 1047
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 1044
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x3

    .line 1048
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 1051
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1052
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "  "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_2

    .line 1053
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    goto :goto_2

    :cond_2
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    :goto_2
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 1054
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1055
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p2, 0x800013

    .line 1056
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x2

    .line 1057
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 v5, 0x7

    .line 1058
    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v6, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1060
    check-cast v4, Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1062
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1063
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_3

    .line 1064
    iget p3, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    goto :goto_3

    :cond_3
    const-string p3, "#d4d7e0"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    :goto_3
    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_4

    const/high16 p1, 0x41700000    # 15.0f

    .line 1065
    :cond_4
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1066
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v4, p1, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const p1, 0x800003

    .line 1067
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1068
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 1069
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1070
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1072
    check-cast v4, Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1074
    move-object p1, p5

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_6

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto/16 :goto_4

    .line 1075
    :cond_5
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1076
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const p2, 0x800015

    .line 1077
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 p2, 0xa

    .line 1078
    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    invoke-virtual {p1, v6, p2, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1080
    new-instance p2, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1081
    const-string/jumbo p3, "\ud83d\udccb \u0646\u0633\u062e \u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1082
    iget p3, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT_LT:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41480000    # 12.5f

    .line 1083
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p3, 0x11

    .line 1084
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p3, 0x28

    .line 1085
    invoke-direct {p0, p3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1086
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p3

    const/16 p4, 0x8

    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p4

    invoke-virtual {p2, p3, v3, v2, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1087
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1088
    iget p4, p0, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p4, 0x41400000    # 12.0f

    .line 1089
    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1090
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p4

    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->ACCENT:I

    invoke-virtual {p3, p4, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1087
    check-cast p3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1092
    const-string/jumbo p3, "\u0646\u0633\u062e \u0627\u0644\u0625\u062c\u0627\u0628\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1093
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1094
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1095
    new-instance p3, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;

    invoke-direct {p3, p2, p5, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;-><init>(Landroid/widget/TextView;Ljava/lang/String;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1104
    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1105
    check-cast p1, Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    :goto_4
    return-object v0
.end method

.method static synthetic buildResponseCard$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 1029
    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static final buildResponseCard$lambda$53$lambda$52(Landroid/widget/TextView;Ljava/lang/String;Lcom/mastermod/survey/ChatOverlay;Landroid/view/View;)V
    .locals 2

    .line 1096
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "clipboard"

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    const-string v0, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroid/content/ClipboardManager;

    .line 1098
    const-string v0, "Magic Translation answer"

    check-cast v0, Ljava/lang/CharSequence;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 1097
    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1100
    const-string/jumbo p1, "\u2713 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1101
    iget-object p1, p2, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance p2, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda14;-><init>(Landroid/widget/TextView;)V

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static final buildResponseCard$lambda$53$lambda$52$lambda$51(Landroid/widget/TextView;)V
    .locals 1

    .line 1101
    const-string/jumbo v0, "\ud83d\udccb \u0646\u0633\u062e \u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final buildUI()V
    .locals 4

    .line 1162
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$buildUI$1;

    invoke-direct {v1, p0, v0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;-><init>(Lcom/mastermod/survey/ChatOverlay;Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 1217
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setOrientation(I)V

    const/4 v2, 0x0

    .line 1218
    invoke-virtual {v1, v2}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x0

    .line 1219
    invoke-virtual {v1, v3}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setWillNotDraw(Z)V

    .line 1220
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setClipChildren(Z)V

    .line 1221
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setClipToPadding(Z)V

    const/16 v0, 0x8

    .line 1222
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->setVisibility(I)V

    .line 1216
    check-cast v1, Landroid/widget/LinearLayout;

    .line 1162
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    .line 1225
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildPointerRow()Landroid/widget/FrameLayout;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1226
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const-string v1, "chatPanel"

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildHandle()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1227
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildHeader()Landroid/widget/LinearLayout;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1228
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildChips()Landroid/widget/HorizontalScrollView;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1229
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_3
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildMessages()Landroid/widget/ScrollView;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1230
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v2, v0

    :goto_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildInputBar()Landroid/widget/LinearLayout;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private final chatHeight()I
    .locals 3

    .line 565
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v0

    const/16 v1, 0x140

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 566
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navBarHeight()I

    move-result v1

    sub-int/2addr v0, v1

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    sub-int/2addr v0, v1

    const/16 v1, 0xf0

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    int-to-float v1, v0

    .line 567
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->CHAT_HEIGHT_FRACTION:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 568
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result p0

    invoke-static {v1, p0, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    return p0
.end method

.method private final chatTopForBall()I
    .locals 2

    .line 603
    iget v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    add-int/2addr v0, v1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerOverlapHeight()I

    move-result p0

    sub-int/2addr v0, p0

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0
.end method

.method private final chip(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 1452
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1453
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1454
    iget p1, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1455
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0xe

    .line 1456
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1457
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1458
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 1459
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1457
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v2, -0x2

    const/4 v3, -0x2

    const/4 v4, 0x0

    move-object v1, p0

    .line 1461
    invoke-static/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    const/16 p1, 0x8

    .line 1464
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    .line 1461
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1465
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda4;

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda4;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static final chip$lambda$103$lambda$102(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    .line 1465
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 1483
    const-string v1, "**"

    const-string v2, ""

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    .line 1484
    const-string v7, "`"

    const-string v8, ""

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    .line 1485
    new-instance p1, Lkotlin/text/Regex;

    const-string v0, "(?m)^\\s*[\\*\\-]\\s+"

    invoke-direct {p1, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "\u2022 "

    invoke-virtual {p1, p0, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1486
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static final clearMessages$lambda$61(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 1155
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    if-nez p0, :cond_0

    const-string p0, "messagesLayout"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    return-void
.end method

.method public static synthetic closeChat$default(Lcom/mastermod/survey/ChatOverlay;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 267
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->closeChat(Z)V

    return-void
.end method

.method private final corners(IFFFF)Landroid/graphics/drawable/GradientDrawable;
    .locals 5

    .line 1469
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1470
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1472
    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p1

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p2

    invoke-direct {p0, p3}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v1

    invoke-direct {p0, p3}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p3

    .line 1473
    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v2

    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p4

    invoke-direct {p0, p5}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result v3

    invoke-direct {p0, p5}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p0

    const/16 p5, 0x8

    new-array p5, p5, [F

    const/4 v4, 0x0

    aput p1, p5, v4

    const/4 p1, 0x1

    aput p2, p5, p1

    const/4 p1, 0x2

    aput v1, p5, p1

    const/4 p1, 0x3

    aput p3, p5, p1

    const/4 p1, 0x4

    aput v2, p5, p1

    const/4 p1, 0x5

    aput p4, p5, p1

    const/4 p1, 0x6

    aput v3, p5, p1

    const/4 p1, 0x7

    aput p0, p5, p1

    .line 1471
    invoke-virtual {v0, p5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-object v0
.end method

.method private final currentBallBoundsInChat()Landroid/graphics/RectF;
    .locals 5

    .line 611
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 614
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const-string v2, "chatPanel"

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    if-gtz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    .line 618
    :try_start_0
    new-array v3, v0, [I

    .line 619
    new-array v0, v0, [I

    .line 620
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 621
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v4, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v1

    :cond_4
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    const/4 v2, 0x0

    .line 622
    aget v4, v3, v2

    aget v2, v0, v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    const/4 v4, 0x1

    .line 623
    aget v3, v3, v4

    aget v0, v0, v4

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 624
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v2

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p0, v0

    invoke-direct {v3, v2, v0, v4, p0}, Landroid/graphics/RectF;-><init>(FFFF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    :cond_5
    :goto_0
    return-object v1
.end method

.method private final detachChatWindow()V
    .locals 2

    .line 365
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->stopKeyboardListener()V

    .line 366
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-nez v0, :cond_0

    return-void

    .line 368
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    const-string v1, "chatPanel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1
    check-cast v1, Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 371
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    return-void
.end method

.method private final detectKeyboardHeight()I
    .locals 2

    .line 426
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 427
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    const-string v1, "chatPanel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 428
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result p0

    .line 429
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    sub-int/2addr p0, v0

    .line 430
    invoke-static {p0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0
.end method

.method private final doSend()V
    .locals 4

    .line 1445
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->requestBusy:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1446
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    const/4 v1, 0x0

    const-string v2, "inputField"

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1447
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 1448
    :cond_2
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    if-nez v3, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v1, v3

    :goto_0
    const-string v2, ""

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1449
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->onUserMessage:Lkotlin/jvm/functions/Function3;

    if-eqz v1, :cond_4

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay;->useScreen:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v1, v0, v0, p0}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_1
    return-void
.end method

.method private final dockTop()I
    .locals 3

    .line 791
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v0

    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->chatHeight()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navBarHeight()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    invoke-static {v0, p0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0
.end method

.method private final dp(F)F
    .locals 0

    .line 45
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->dpScale:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private final dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 44
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->dpScale:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private final enterChatMode()V
    .locals 1

    .line 302
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    .line 304
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->attachChatWindow()V

    return-void
.end method

.method public static synthetic finalizeAssistantBubble$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 875
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/ChatOverlay;->finalizeAssistantBubble(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static final finalizeAssistantBubble$lambda$38(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Z)V
    .locals 11

    .line 876
    invoke-direct/range {p0 .. p1}, Lcom/mastermod/survey/ChatOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 877
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->parseResponseSections(Ljava/lang/String;)Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    move-result-object v8

    .line 878
    iget-object v9, p0, Lcom/mastermod/survey/ChatOverlay;->currentBubbleParent:Landroid/widget/LinearLayout;

    if-eqz v9, :cond_6

    .line 883
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz p2, :cond_0

    const/4 v1, 0x1

    .line 886
    invoke-direct {p0, v3, v1}, Lcom/mastermod/survey/ChatOverlay;->buildPlainResponseCard(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1

    .line 887
    :cond_0
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getHasTranslationHeading()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getHasAnswerHeading()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 924
    :cond_1
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 930
    const-string/jumbo v2, "\ud83d\udca1"

    const/4 v4, 0x1

    .line 928
    const-string/jumbo v1, "\u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    move-object v5, v3

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 927
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1

    :cond_2
    :goto_0
    move-object v10, v3

    .line 888
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getOther()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 893
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getOther()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x10

    const/4 v7, 0x0

    .line 890
    const-string/jumbo v1, "\u062a\u0641\u0627\u0635\u064a\u0644 \u0625\u0636\u0627\u0641\u064a\u0629"

    const-string/jumbo v2, "\u2139\ufe0f"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 889
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 898
    :cond_3
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getTranslation()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 903
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getTranslation()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x10

    const/4 v7, 0x0

    .line 900
    const-string/jumbo v1, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    const-string/jumbo v2, "\ud83c\udf10"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 899
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 908
    :cond_4
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getAnswer()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 913
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getAnswer()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    .line 915
    invoke-virtual {v8}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->getAnswer()Ljava/lang/String;

    move-result-object v5

    .line 910
    const-string/jumbo v1, "\u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    const-string/jumbo v2, "\ud83d\udca1"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 909
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 921
    :cond_5
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-nez v1, :cond_6

    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x0

    .line 922
    invoke-direct {p0, v10, v1}, Lcom/mastermod/survey/ChatOverlay;->buildPlainResponseCard(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    :goto_1
    const/4 v1, 0x0

    .line 939
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->currentBubbleParent:Landroid/widget/LinearLayout;

    .line 940
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->currentBubbleText:Landroid/widget/TextView;

    .line 941
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->scrollBottom()Z

    return-void
.end method

.method private final getPointerHeight()I
    .locals 1

    const/16 v0, 0x10

    .line 79
    invoke-direct {p0, v0}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method private final getPointerOverlapHeight()I
    .locals 1

    const/4 v0, 0x6

    .line 82
    invoke-direct {p0, v0}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method private final getPointerWidth()I
    .locals 1

    const/16 v0, 0x24

    .line 78
    invoke-direct {p0, v0}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method private final headerIcon(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/TextView;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 1323
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1324
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1325
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 1326
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p3, :cond_0

    .line 1327
    iget p2, p0, Lcom/mastermod/survey/ChatOverlay;->MUTED:I

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1328
    const-string/jumbo p2, "\u2715"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/high16 p1, 0x41a00000    # 20.0f

    goto :goto_1

    :cond_1
    const/high16 p1, 0x41b00000    # 22.0f

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x2c

    .line 1329
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1330
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1331
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    const/4 p1, 0x5

    .line 1332
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1331
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1334
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1335
    iget p1, v1, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1336
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    .line 1337
    invoke-direct {v1, p1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p2

    iget p3, v1, Lcom/mastermod/survey/ChatOverlay;->BTN:I

    invoke-virtual {p0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1334
    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1339
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1340
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1341
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda24;

    invoke-direct {p0, p4}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda24;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static synthetic headerIcon$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroid/widget/TextView;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    .line 1318
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mastermod/survey/ChatOverlay;->headerIcon(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static final headerIcon$lambda$81$lambda$80(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    .line 1341
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final hideKeyboard()V
    .locals 2

    .line 810
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    .line 811
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 812
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    if-nez p0, :cond_1

    const-string p0, "inputField"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_1
    invoke-virtual {p0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private final llp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 1478
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 p1, 0x0

    cmpl-float p1, p3, p1

    if-lez p1, :cond_0

    .line 1479
    iput p3, p0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    :cond_0
    return-object p0
.end method

.method static synthetic llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 1477
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/ChatOverlay;->llp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method private final minimumChatWindowHeight()I
    .locals 2

    .line 786
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v0

    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int/2addr v0, v1

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    sub-int/2addr v0, v1

    const/16 v1, 0x78

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    const/16 v1, 0x118

    .line 787
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private final navBarHeight()I
    .locals 0

    .line 750
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->systemSafeInsets()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    return p0
.end method

.method private final navigationBarResourceHeight()I
    .locals 6

    .line 762
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenW()I

    move-result v0

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    .line 763
    const-string v1, "navigation_bar_height_landscape"

    goto :goto_1

    :cond_1
    const-string v1, "navigation_bar_height"

    .line 764
    :goto_1
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "dimen"

    const-string v5, "android"

    invoke-virtual {v3, v1, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/16 v3, 0x18

    if-eqz v1, :cond_4

    .line 766
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/mastermod/survey/ChatOverlay;

    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_2
    if-eqz v0, :cond_2

    move p0, v2

    goto :goto_3

    .line 767
    :cond_2
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    :goto_3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v1, p0

    :cond_3
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 768
    invoke-static {p0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0

    :cond_4
    if-eqz v0, :cond_5

    return v2

    .line 770
    :cond_5
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method private final navigationBarResourceWidth()I
    .locals 4

    .line 775
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_width"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x18

    if-eqz v0, :cond_1

    .line 777
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/mastermod/survey/ChatOverlay;

    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 778
    :goto_0
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, p0

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x0

    .line 779
    invoke-static {p0, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    return p0

    .line 781
    :cond_1
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method static final onScreenConfigurationChanged$lambda$3(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 6

    .line 181
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v0, 0x8

    .line 182
    invoke-direct {p0, v0}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v0

    .line 183
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenW()I

    move-result v1

    .line 184
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->lastPointerHostWidth:I

    if-lez v2, :cond_2

    .line 188
    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iget v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    div-int/lit8 v5, v4, 0x2

    add-int/2addr v3, v5

    div-int/lit8 v2, v2, 0x2

    if-lt v3, v2, :cond_1

    sub-int v2, v1, v4

    sub-int/2addr v2, v0

    .line 190
    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 189
    :cond_1
    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    goto :goto_0

    .line 195
    :cond_2
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int v3, v1, v3

    sub-int/2addr v3, v0

    invoke-static {v3, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    invoke-static {v2, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 197
    :goto_0
    iput v1, p0, Lcom/mastermod/survey/ChatOverlay;->lastPointerHostWidth:I

    .line 198
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 201
    iget v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallX:Ljava/lang/Integer;

    .line 202
    iput-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallY:Ljava/lang/Integer;

    .line 203
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->dockTop()I

    move-result v0

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    goto :goto_1

    .line 205
    :cond_3
    iget v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v4

    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int/2addr v4, v5

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navBarHeight()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    invoke-static {v4, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    invoke-static {v0, v3, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 198
    :goto_1
    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 207
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "ballParams"

    if-nez v0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_4
    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 208
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_5
    iget v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 209
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushBallParams()V

    .line 211
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_b

    .line 212
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyChatSystemPadding()V

    .line 213
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "chatParams"

    if-nez v0, :cond_6

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_6
    const/4 v3, -0x1

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 214
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_7

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_7
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->chatTopForBall()I

    move-result v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 215
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_8

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_8
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v3

    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v4, :cond_9

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_9
    iget v1, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v3, v1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result v1

    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 216
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushChatParams()V

    .line 217
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_a

    const-string v0, "chatPanel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_a
    move-object v2, v0

    :goto_2
    new-instance v0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda6;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_b
    :goto_3
    return-void
.end method

.method static final onScreenConfigurationChanged$lambda$3$lambda$2(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 218
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_0

    .line 219
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->alignChatWindowToBall()V

    .line 220
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyChatSystemPadding()V

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->pointerHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const-string v0, "pointerHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda10;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final onScreenConfigurationChanged$lambda$3$lambda$2$lambda$1(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 222
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->updatePointerPosition()V

    return-void
.end method

.method public static synthetic openChat$default(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 248
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->openChat(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method static final openChat$lambda$4(Lcom/mastermod/survey/ChatOverlay;IIILkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    .line 260
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallX:Ljava/lang/Integer;

    if-eq p2, p3, :cond_0

    .line 261
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallY:Ljava/lang/Integer;

    .line 262
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->enterChatMode()V

    if-eqz p4, :cond_1

    .line 263
    invoke-interface {p4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 264
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final parseResponseHeading(Ljava/lang/String;)Lkotlin/Pair;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Lcom/mastermod/survey/ChatOverlay$ResponsePart;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 997
    new-instance p0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p0}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^#{1,6}\\s*"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 998
    iget-object p1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "^\\*\\*(.*)\\*\\*$"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 999
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "^__(.*)__$"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda13;

    invoke-direct {v2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda13;-><init>()V

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 1000
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "^[^\\p{L}\\p{N}]+"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1001
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 998
    iput-object p1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const/16 p1, 0xc

    .line 1004
    new-array p1, p1, [Ljava/lang/String;

    const-string/jumbo v0, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const-string/jumbo v0, "\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0633\u0624\u0627\u0644"

    const/4 v2, 0x1

    aput-object v0, p1, v2

    const-string/jumbo v0, "\u0627\u0644\u0646\u0635 \u0627\u0644\u0645\u062a\u0631\u062c\u0645"

    const/4 v3, 0x2

    aput-object v0, p1, v3

    const-string/jumbo v0, "\u0627\u0644\u0646\u0635 \u0627\u0644\u0623\u0635\u0644\u064a"

    const/4 v4, 0x3

    aput-object v0, p1, v4

    const-string/jumbo v0, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    const/4 v5, 0x4

    aput-object v0, p1, v5

    const-string/jumbo v0, "\u062a\u0631\u062c\u0645\u0629"

    const/4 v6, 0x5

    aput-object v0, p1, v6

    .line 1005
    const-string v0, "Translation"

    const/4 v7, 0x6

    aput-object v0, p1, v7

    const-string v0, "Translated text"

    const/4 v8, 0x7

    aput-object v0, p1, v8

    const/16 v0, 0x8

    const-string v9, "Translated question"

    aput-object v9, p1, v0

    const/16 v0, 0x9

    const-string v9, "Question translation"

    aput-object v9, p1, v0

    const/16 v0, 0xa

    const-string v9, "Original text"

    aput-object v9, p1, v0

    const/16 v0, 0xb

    const-string v9, "Original question"

    aput-object v9, p1, v0

    .line 1003
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1496
    new-instance v0, Lcom/mastermod/survey/ChatOverlay$parseResponseHeading$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/mastermod/survey/ChatOverlay$parseResponseHeading$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 1008
    new-array v0, v8, [Ljava/lang/String;

    const-string/jumbo v8, "\u0627\u0644\u0625\u062c\u0627\u0628\u0629 \u0627\u0644\u0646\u0647\u0627\u0626\u064a\u0629"

    aput-object v8, v0, v1

    const-string/jumbo v1, "\u0627\u0644\u0625\u062c\u0627\u0628\u0629"

    aput-object v1, v0, v2

    const-string/jumbo v1, "\u0627\u0644\u062c\u0648\u0627\u0628 \u0627\u0644\u0646\u0647\u0627\u0626\u064a"

    aput-object v1, v0, v3

    const-string/jumbo v1, "\u0627\u0644\u062c\u0648\u0627\u0628"

    aput-object v1, v0, v4

    .line 1009
    const-string v1, "Final answer"

    aput-object v1, v0, v5

    const-string v1, "Answer"

    aput-object v1, v0, v6

    const-string v1, "Response"

    aput-object v1, v0, v7

    .line 1007
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1497
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$parseResponseHeading$$inlined$sortedByDescending$2;

    invoke-direct {v1}, Lcom/mastermod/survey/ChatOverlay$parseResponseHeading$$inlined$sortedByDescending$2;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1025
    sget-object v1, Lcom/mastermod/survey/ChatOverlay$ResponsePart;->TRANSLATION:Lcom/mastermod/survey/ChatOverlay$ResponsePart;

    invoke-static {p0, p1, v1}, Lcom/mastermod/survey/ChatOverlay;->parseResponseHeading$match(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Lcom/mastermod/survey/ChatOverlay$ResponsePart;)Lkotlin/Pair;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1026
    sget-object p1, Lcom/mastermod/survey/ChatOverlay$ResponsePart;->ANSWER:Lcom/mastermod/survey/ChatOverlay$ResponsePart;

    invoke-static {p0, v0, p1}, Lcom/mastermod/survey/ChatOverlay;->parseResponseHeading$match(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Lcom/mastermod/survey/ChatOverlay$ResponsePart;)Lkotlin/Pair;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method static final parseResponseHeading$lambda$40(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 998
    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method static final parseResponseHeading$lambda$41(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 999
    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final parseResponseHeading$match(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Lcom/mastermod/survey/ChatOverlay$ResponsePart;)Lkotlin/Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mastermod/survey/ChatOverlay$ResponsePart;",
            ")",
            "Lkotlin/Pair<",
            "Lcom/mastermod/survey/ChatOverlay$ResponsePart;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1013
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1014
    iget-object v2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v2, v0, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p0, ""

    invoke-static {p2, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0

    .line 1015
    :cond_1
    iget-object v2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1016
    iget-object v2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "substring(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1017
    const-string v2, ":"

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v0, v2, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string/jumbo v2, "\uff1a"

    invoke-static {v0, v2, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1018
    const-string v2, "-"

    invoke-static {v0, v2, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string/jumbo v2, "\u2014"

    invoke-static {v0, v2, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1019
    :cond_2
    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->drop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v1
.end method

.method private final parseResponseSections(Ljava/lang/String;)Lcom/mastermod/survey/ChatOverlay$ParsedResponse;
    .locals 21

    .line 956
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 957
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 958
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 959
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    sget-object v4, Lcom/mastermod/survey/ChatOverlay$ResponsePart;->OTHER:Lcom/mastermod/survey/ChatOverlay$ResponsePart;

    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 971
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 1494
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    move v10, v5

    move v11, v10

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object/from16 v6, p0

    .line 972
    invoke-direct {v6, v5}, Lcom/mastermod/survey/ChatOverlay;->parseResponseHeading(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 974
    invoke-virtual {v7}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 975
    iget-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Lcom/mastermod/survey/ChatOverlay$ResponsePart;

    sget-object v8, Lcom/mastermod/survey/ChatOverlay$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v5}, Lcom/mastermod/survey/ChatOverlay$ResponsePart;->ordinal()I

    move-result v5

    aget v5, v8, v5

    const/4 v8, 0x1

    if-eq v5, v8, :cond_3

    const/4 v9, 0x2

    if-eq v5, v9, :cond_2

    const/4 v8, 0x3

    if-ne v5, v8, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_2
    move v11, v8

    goto :goto_1

    :cond_3
    move v10, v8

    .line 980
    :goto_1
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v3, v0, v1, v2, v5}, Lcom/mastermod/survey/ChatOverlay;->parseResponseSections$append(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 982
    :cond_4
    invoke-static {v3, v0, v1, v2, v5}, Lcom/mastermod/survey/ChatOverlay;->parseResponseSections$append(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 986
    :cond_5
    new-instance v6, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    .line 987
    move-object v12, v0

    check-cast v12, Ljava/lang/Iterable;

    const-string v0, "\n"

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    const/16 v19, 0x3e

    const/16 v20, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 988
    move-object v12, v1

    check-cast v12, Ljava/lang/Iterable;

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 989
    move-object v12, v2

    check-cast v12, Ljava/lang/Iterable;

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 986
    invoke-direct/range {v6 .. v11}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object v6
.end method

.method private static final parseResponseSections$append(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/mastermod/survey/ChatOverlay$ResponsePart;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 964
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/mastermod/survey/ChatOverlay$ResponsePart;

    sget-object v0, Lcom/mastermod/survey/ChatOverlay$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/mastermod/survey/ChatOverlay$ResponsePart;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1

    const/4 p1, 0x3

    if-ne p0, p1, :cond_0

    .line 967
    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3, p4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void

    .line 964
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 966
    :cond_1
    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2, p4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void

    .line 965
    :cond_2
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1, p4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final pushBallParams()V
    .locals 2

    .line 794
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 796
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p0, :cond_1

    const-string p0, "ballParams"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_1
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v1, p0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method private final pushChatParams()V
    .locals 3

    .line 802
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 804
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const-string v1, "chatPanel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_1
    check-cast v1, Landroid/view/View;

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p0, :cond_2

    const-string p0, "chatParams"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, p0

    :goto_0
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private final realScreenH()I
    .locals 3

    .line 573
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 574
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/mastermod/survey/ChatOverlay;

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 575
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    return v0

    .line 578
    :cond_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 579
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/mastermod/survey/ChatOverlay;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    :goto_1
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_3

    .line 581
    :cond_3
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v1, 0x140

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    invoke-static {v0, p0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    :goto_3
    return p0
.end method

.method private final realScreenW()I
    .locals 3

    .line 586
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 587
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/mastermod/survey/ChatOverlay;

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 588
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    return v0

    .line 591
    :cond_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 592
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/mastermod/survey/ChatOverlay;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    :goto_1
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_3

    .line 594
    :cond_3
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0xf0

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result p0

    invoke-static {v0, p0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    :goto_3
    return p0
.end method

.method private final scrollBottom()Z
    .locals 4

    .line 1488
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda15;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p0

    return p0
.end method

.method static final scrollBottom$lambda$106(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 1

    .line 1489
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->scrollView:Landroid/widget/ScrollView;

    if-nez p0, :cond_0

    const-string p0, "scrollView"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    const/16 v0, 0x82

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method static final setStatus$lambda$60(Lcom/mastermod/survey/ChatOverlay;ZLjava/lang/String;)V
    .locals 4

    .line 1138
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->statusDot:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "statusDot"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    if-eqz p1, :cond_1

    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->AMBER:I

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->GREEN:I

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1139
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->statusLabel:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const-string v0, "statusLabel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1140
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_6

    .line 1141
    const-string v2, "inputField"

    if-nez p2, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v1

    :cond_3
    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 1142
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->inputField:Landroid/widget/EditText;

    if-nez p2, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v1, p2

    :goto_1
    if-eqz p1, :cond_5

    const p2, 0x3f3851ec    # 0.72f

    goto :goto_2

    :cond_5
    move p2, v0

    :goto_2
    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setAlpha(F)V

    .line 1144
    :cond_6
    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->sendButton:Landroid/widget/TextView;

    const v1, 0x3f0ccccd    # 0.55f

    if-eqz p2, :cond_8

    xor-int/lit8 v2, p1, 0x1

    .line 1145
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz p1, :cond_7

    move v2, v1

    goto :goto_3

    :cond_7
    move v2, v0

    .line 1146
    :goto_3
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1148
    :cond_8
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->actionChips:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 1500
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    xor-int/lit8 v2, p1, 0x1

    .line 1149
    invoke-virtual {p2, v2}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_9

    move v2, v1

    goto :goto_5

    :cond_9
    move v2, v0

    .line 1150
    :goto_5
    invoke-virtual {p2, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_4

    :cond_a
    return-void
.end method

.method static final startAssistantBubble$lambda$36(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 8

    .line 846
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 847
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    move-object v2, p0

    .line 848
    invoke-static/range {v2 .. v7}, Lcom/mastermod/survey/ChatOverlay;->llp$default(Lcom/mastermod/survey/ChatOverlay;IIFILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    move-object v1, v2

    const/4 v7, 0x2

    .line 852
    invoke-direct {v1, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    const/16 v3, 0x32

    invoke-direct {v1, v3}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {v1, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v5, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 851
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    .line 848
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    new-instance p0, Landroid/widget/TextView;

    iget-object v2, v1, Lcom/mastermod/survey/ChatOverlay;->context:Landroid/content/Context;

    invoke-direct {p0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 856
    const-string v2, "..."

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 857
    iget v2, v1, Lcom/mastermod/survey/ChatOverlay;->TEXT:I

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 858
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0xe

    .line 859
    invoke-direct {v1, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v1, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v5

    invoke-direct {v1, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    invoke-direct {v1, v4}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v4

    invoke-virtual {p0, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 860
    iget v2, v1, Lcom/mastermod/survey/ChatOverlay;->CARD:I

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay;->corners(IFFFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 861
    invoke-virtual {p0, v7}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 863
    move-object v2, p0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 864
    iget-object v2, v1, Lcom/mastermod/survey/ChatOverlay;->messagesLayout:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    const-string v2, "messagesLayout"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    move-object v3, v0

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 865
    iput-object v0, v1, Lcom/mastermod/survey/ChatOverlay;->currentBubbleParent:Landroid/widget/LinearLayout;

    .line 866
    iput-object p0, v1, Lcom/mastermod/survey/ChatOverlay;->currentBubbleText:Landroid/widget/TextView;

    .line 867
    invoke-direct {v1}, Lcom/mastermod/survey/ChatOverlay;->scrollBottom()Z

    return-void
.end method

.method private final startKeyboardListener()V
    .locals 4

    .line 379
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->stopKeyboardListener()V

    const/4 v0, 0x0

    .line 380
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    .line 382
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    const-string v3, "chatPanel"

    if-lt v0, v1, :cond_2

    .line 383
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda29;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 400
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p0, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v2, p0

    :goto_0
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    return-void

    .line 402
    :cond_2
    new-instance v0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda30;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    iput-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->keyboardListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 416
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object v2, v0

    :goto_1
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->keyboardListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static final startKeyboardListener$lambda$11(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 4

    .line 403
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 404
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->detectKeyboardHeight()I

    move-result v0

    const/16 v1, 0x50

    .line 405
    invoke-direct {p0, v1}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    .line 406
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    if-nez v1, :cond_2

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_2
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 407
    iput-boolean v2, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    .line 408
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_3

    const-string v0, "chatPanel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_3
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda25;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_1
    return-void
.end method

.method static final startKeyboardListener$lambda$11$lambda$10(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 3

    const/4 v0, 0x0

    .line 409
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    .line 410
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 411
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->detectKeyboardHeight()I

    move-result v1

    const/16 v2, 0x50

    .line 412
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v2

    if-le v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/ChatOverlay;->applyKeyboardVisibility(ZI)V

    :cond_2
    :goto_0
    return-void
.end method

.method static final startKeyboardListener$lambda$9(Lcom/mastermod/survey/ChatOverlay;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "insets"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 384
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p1

    .line 385
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :cond_0
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    .line 386
    iput-boolean p1, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    .line 388
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p1, :cond_1

    const-string p1, "chatPanel"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_1
    new-instance v0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda23;-><init>(Lcom/mastermod/survey/ChatOverlay;Landroid/view/WindowInsets;)V

    const-wide/16 v1, 0x78

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-object p2
.end method

.method static final startKeyboardListener$lambda$9$lambda$8(Lcom/mastermod/survey/ChatOverlay;Landroid/view/WindowInsets;)V
    .locals 3

    const/4 v0, 0x0

    .line 389
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    .line 390
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-nez v1, :cond_0

    goto :goto_1

    .line 391
    :cond_0
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    const-string v1, "chatPanel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    move-object p1, v1

    .line 392
    :goto_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v1

    .line 393
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    if-eqz v1, :cond_3

    .line 394
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navBarHeight()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 395
    :cond_3
    invoke-direct {p0, v1, v0}, Lcom/mastermod/survey/ChatOverlay;->applyKeyboardVisibility(ZI)V

    :cond_4
    :goto_1
    return-void
.end method

.method private final stopKeyboardListener()V
    .locals 4

    .line 468
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 469
    const-string v2, "chatPanel"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 470
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->keyboardListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v0, :cond_2

    .line 472
    :try_start_0
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 477
    :catch_0
    :cond_2
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->keyboardListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 478
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->lastKeyboardVisible:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 479
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->pendingInsetsAdjust:Z

    return-void
.end method

.method private final systemSafeInsets()Landroid/graphics/Rect;
    .locals 9

    .line 712
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navigationBarResourceHeight()I

    move-result v0

    .line 713
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenW()I

    move-result v1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-eqz v1, :cond_1

    .line 714
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->navigationBarResourceWidth()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v4

    .line 716
    :goto_1
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1e

    if-lt v5, v6, :cond_6

    .line 718
    :try_start_0
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const-string v1, "getWindowInsets(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 719
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    const-string v3, "getInsetsIgnoringVisibility(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 720
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    .line 721
    new-instance v3, Landroid/graphics/Rect;

    .line 722
    iget v5, v1, Landroid/graphics/Insets;->left:I

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v6

    goto :goto_2

    :cond_2
    move v6, v4

    :goto_2
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 723
    iget v6, v1, Landroid/graphics/Insets;->top:I

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v7

    goto :goto_3

    :cond_3
    move v7, v4

    :goto_3
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 724
    iget v7, v1, Landroid/graphics/Insets;->right:I

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v8

    goto :goto_4

    :cond_4
    move v8, v4

    :goto_4
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 725
    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p0

    goto :goto_5

    :cond_5
    move p0, v4

    :goto_5
    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 721
    invoke-direct {v3, v5, v6, v7, p0}, Landroid/graphics/Rect;-><init>(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 728
    :catch_0
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v4, v4, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 732
    :cond_6
    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_10

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz p0, :cond_10

    const/4 p0, 0x0

    if-nez v5, :cond_7

    .line 733
    const-string v5, "chatPanel"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, p0

    :cond_7
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v5

    if-eqz v5, :cond_10

    .line 735
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v2, v6, :cond_8

    invoke-virtual {v5}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    .line 736
    :cond_8
    invoke-virtual {v5}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v2

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v6

    goto :goto_6

    :cond_9
    move v6, v4

    :goto_6
    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 737
    invoke-virtual {v5}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v6

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v7

    goto :goto_7

    :cond_a
    move v7, v4

    :goto_7
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 738
    invoke-virtual {v5}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v7

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v8

    goto :goto_8

    :cond_b
    move v8, v4

    :goto_8
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 739
    invoke-virtual {v5}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v5

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p0

    goto :goto_9

    :cond_c
    move p0, v4

    :goto_9
    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-eqz v1, :cond_d

    if-gt v2, p0, :cond_e

    if-le v7, p0, :cond_d

    goto :goto_a

    :cond_d
    move v3, v4

    :cond_e
    :goto_a
    if-nez p0, :cond_f

    if-nez v3, :cond_f

    goto :goto_b

    :cond_f
    move v0, p0

    .line 744
    :goto_b
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v2, v6, v7, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 747
    :cond_10
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v4, v4, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private final updatePointerPosition()V
    .locals 11

    .line 657
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->pointerHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 658
    const-string v0, "pointerHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 659
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenW()I

    move-result v2

    .line 662
    :goto_1
    const-string v3, "chatPanel"

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-lez v0, :cond_c

    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->lastPointerHostWidth:I

    if-lez v6, :cond_c

    if-eq v0, v6, :cond_c

    iget-boolean v7, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v7, :cond_c

    .line 663
    iget v7, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iget v8, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    div-int/2addr v8, v5

    add-int/2addr v7, v8

    div-int/2addr v6, v5

    if-lt v7, v6, :cond_4

    const/4 v6, 0x1

    goto :goto_2

    :cond_4
    move v6, v4

    :goto_2
    const/16 v7, 0x10

    .line 664
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v7

    .line 665
    iget v8, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int v8, v0, v8

    sub-int/2addr v8, v7

    const/16 v9, 0x8

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v10

    invoke-static {v8, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    if-eqz v6, :cond_5

    .line 666
    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    sub-int v6, v0, v6

    sub-int v7, v6, v7

    .line 667
    :cond_5
    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    invoke-static {v7, v6, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 666
    iput v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 668
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->dockTop()I

    move-result v6

    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v7

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    iput v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 670
    iget-object v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v6, :cond_8

    iget-boolean v7, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v7, :cond_8

    .line 671
    const-string v7, "ballParams"

    if-nez v6, :cond_6

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v1

    :cond_6
    iget v8, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iput v8, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 672
    iget-object v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v6, :cond_7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v1

    :cond_7
    iget v7, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 673
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushBallParams()V

    .line 675
    :cond_8
    iget-boolean v6, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v6, :cond_c

    iget-object v6, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v6, :cond_c

    .line 676
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->chatTopForBall()I

    move-result v6

    .line 677
    iget-object v7, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    const-string v8, "chatParams"

    if-nez v7, :cond_9

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v1

    :cond_9
    iput v6, v7, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 678
    iget-object v7, p0, Lcom/mastermod/survey/ChatOverlay;->chatParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v7, :cond_a

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v1

    :cond_a
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->realScreenH()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->minimumChatWindowHeight()I

    move-result v6

    invoke-static {v8, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    iput v6, v7, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 679
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushChatParams()V

    .line 680
    iget-object v6, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v6, :cond_b

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v1

    :cond_b
    new-instance v7, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda2;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_c
    if-lez v0, :cond_d

    .line 686
    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->lastPointerHostWidth:I

    .line 688
    :cond_d
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->getPointerWidth()I

    move-result v0

    div-int/2addr v0, v5

    const/16 v6, 0x14

    .line 689
    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatOverlay;->dp(I)I

    move-result v6

    add-int v7, v6, v0

    .line 690
    div-int/lit8 v8, v2, 0x2

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v7

    sub-int/2addr v2, v6

    sub-int/2addr v2, v0

    .line 691
    invoke-static {v2, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 692
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/mastermod/survey/ChatOverlay;

    .line 693
    new-array v2, v5, [I

    .line 694
    new-array v6, v5, [I

    .line 695
    iget-object v8, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v8, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 696
    iget-object v8, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v8, :cond_e

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v1

    :cond_e
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 697
    aget v2, v2, v4

    aget v4, v6, v4

    sub-int/2addr v2, v4

    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, v5

    add-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 692
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v2

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 698
    :goto_3
    iget v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    iget v6, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    div-int/2addr v6, v5

    add-int/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    move-object v2, v4

    :cond_f
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 699
    invoke-static {v2, v7, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->tailCenterX:I

    .line 702
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p0, :cond_10

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_10
    move-object v1, p0

    :goto_4
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->invalidate()V

    :cond_11
    :goto_5
    return-void
.end method

.method static final updatePointerPosition$lambda$25(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 681
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->alignChatWindowToBall()V

    .line 682
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->pointerHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const-string v0, "pointerHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda31;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final updatePointerPosition$lambda$25$lambda$24(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 682
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->updatePointerPosition()V

    return-void
.end method

.method static final updateStream$lambda$37(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V
    .locals 1

    .line 871
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->currentBubbleText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 872
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->scrollBottom()Z

    return-void
.end method


# virtual methods
.method public final addNoteRow(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1124
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda26;-><init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final addUserBubble(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 819
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;-><init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final animateBall(IIJLkotlin/jvm/functions/Function0;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJ",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 522
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 523
    :cond_0
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 528
    :cond_1
    iget v3, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 529
    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    const/4 v0, 0x2

    .line 530
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 531
    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 532
    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast p3, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 533
    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda16;

    move-object v2, p0

    move v4, p1

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda16;-><init>(Lcom/mastermod/survey/ChatOverlay;IIII)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 540
    new-instance p0, Lcom/mastermod/survey/ChatOverlay$animateBall$1$2;

    invoke-direct {p0, p5}, Lcom/mastermod/survey/ChatOverlay$animateBall$1$2;-><init>(Lkotlin/jvm/functions/Function0;)V

    check-cast p0, Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 549
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 530
    iput-object v0, v2, Lcom/mastermod/survey/ChatOverlay;->ballAnim:Landroid/animation/ValueAnimator;

    return-void

    :cond_2
    :goto_0
    if-eqz p5, :cond_3

    .line 524
    invoke-interface {p5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final cancelBallAnimation()V
    .locals 0

    .line 513
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public final clearMessages()Z
    .locals 2

    .line 1155
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda3;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final closeChat(Z)V
    .locals 3

    .line 268
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 269
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->stopKeyboardListener()V

    .line 270
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->hideKeyboard()V

    .line 272
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallX:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 273
    :goto_0
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallY:Ljava/lang/Integer;

    const/4 v2, 0x0

    .line 274
    iput-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallX:Ljava/lang/Integer;

    .line 275
    iput-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->savedBallY:Ljava/lang/Integer;

    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    .line 278
    iput v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 279
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    :cond_2
    const/4 p1, 0x0

    .line 282
    iput-boolean p1, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    .line 283
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->detachChatWindow()V

    .line 285
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->onChatClosed:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 287
    :cond_3
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 288
    :cond_4
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->applyBallMode()V

    .line 290
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 291
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 292
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 293
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 294
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 295
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    .line 296
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 297
    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p1, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    check-cast p1, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 298
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public final destroy()V
    .locals 3

    .line 228
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->stopKeyboardListener()V

    .line 229
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 230
    :cond_0
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 231
    iput-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    .line 232
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->detachChatWindow()V

    .line 234
    :cond_1
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v0, :cond_2

    .line 236
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :catch_0
    :cond_2
    iput-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    .line 241
    iput-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    return-void
.end method

.method public final finalizeAssistantBubble(Ljava/lang/String;Z)Z
    .locals 2

    const-string v0, "fullText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 875
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1, p2}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda17;-><init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final getBallSize()I
    .locals 0

    .line 58
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    return p0
.end method

.method public final getBallView()Landroid/view/View;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    return-object p0
.end method

.method public final getBallX()I
    .locals 0

    .line 61
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    return p0
.end method

.method public final getBallY()I
    .locals 0

    .line 63
    iget p0, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    return p0
.end method

.method public final getOnAccountClick()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onAccountClick:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final getOnChatClosed()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onChatClosed:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final getOnMemoryClick()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onMemoryClick:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final getOnUserMessage()Lkotlin/jvm/functions/Function3;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->onUserMessage:Lkotlin/jvm/functions/Function3;

    return-object p0
.end method

.method public final isChatOpen()Z
    .locals 0

    .line 113
    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    return p0
.end method

.method public final moveBall(II)V
    .locals 3

    .line 504
    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 505
    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 506
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 507
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    const-string v2, "ballParams"

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 508
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez p1, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 509
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->pushBallParams()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final onScreenConfigurationChanged()Z
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda33;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final openChat(Lkotlin/jvm/functions/Function0;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 249
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_2

    .line 250
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    .line 253
    :cond_0
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 254
    :cond_1
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 255
    iget v4, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 256
    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 257
    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->dockTop()I

    move-result v6

    .line 259
    new-instance v2, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;

    move-object v3, p0

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;-><init>(Lcom/mastermod/survey/ChatOverlay;IIILkotlin/jvm/functions/Function0;)V

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v7, 0x0

    const-wide/16 v9, 0xfa

    move-object v11, v2

    move v8, v6

    move-object v6, v3

    invoke-static/range {v6 .. v13}, Lcom/mastermod/survey/ChatOverlay;->animateBall$default(Lcom/mastermod/survey/ChatOverlay;IIJLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final resume()V
    .locals 2

    .line 173
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    .line 175
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 176
    :cond_1
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->isChatOpen:Z

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p0, :cond_2

    const-string p0, "chatPanel"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_2
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final setOnAccountClick(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->onAccountClick:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final setOnChatClosed(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->onChatClosed:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final setOnMemoryClick(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->onMemoryClick:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final setOnUserMessage(Lkotlin/jvm/functions/Function3;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->onUserMessage:Lkotlin/jvm/functions/Function3;

    return-void
.end method

.method public final setStatus(Ljava/lang/String;Z)V
    .locals 2

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1136
    iput-boolean p2, p0, Lcom/mastermod/survey/ChatOverlay;->requestBusy:Z

    .line 1137
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p2, p1}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda32;-><init>(Lcom/mastermod/survey/ChatOverlay;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final start(II)V
    .locals 7

    .line 135
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatOverlay;->buildUI()V

    .line 138
    :cond_1
    iput p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballX:I

    .line 139
    iput p2, p0, Lcom/mastermod/survey/ChatOverlay;->ballY:I

    .line 140
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    .line 141
    iget v2, p0, Lcom/mastermod/survey/ChatOverlay;->ballSize:I

    .line 144
    iget v5, p0, Lcom/mastermod/survey/ChatOverlay;->BALL_FLAGS:I

    const/4 v6, -0x3

    const/16 v4, 0x7f6

    move v3, v2

    .line 140
    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x33

    .line 147
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 148
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 149
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 140
    iput-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    .line 152
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 153
    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay;->windowManager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_2

    const-string v0, "ballParams"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_2
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 154
    iput-boolean p1, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    :cond_3
    :goto_0
    return-void
.end method

.method public final startAssistantBubble()Z
    .locals 2

    .line 845
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda35;-><init>(Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final suspend()V
    .locals 3

    .line 162
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 163
    :cond_0
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->ballAttached:Z

    if-nez v0, :cond_1

    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    .line 164
    iput-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay;->suspended:Z

    .line 167
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay;->ballView:Landroid/view/View;

    const/4 v2, 0x4

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 168
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatOverlay;->chatAttached:Z

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay;->chatPanel:Landroid/widget/LinearLayout;

    if-nez p0, :cond_3

    const-string p0, "chatPanel"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_3
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final updateStream(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 870
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda28;-><init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method
