?BANK 1B

---------------------------------------------

; Bank $1B command-pool spans, $8000-$FFFF. 464 primary spans cover $8042-$FFEB; $8000-$8041 is the continuation of wrap span 408 and $FFEC-$FFFF is the start of wrap span 873. 23 of the 39 dead spans are in this bank.
; rs1-baserom region `command_pool_1b` (script, partial): 0x0D8000..0x0E0000.

command_pool_1b |[OP4A:9,3,2][OP48][OP2A:4A][ENTA:3][SW2:48]|

poolstring_0D800B |[OP29:1B,1]ベ[OP13:C]われわれは[N]\
いっしょにいけない[OP10]さらばだ[OP12][OP15][S:47,10][S:47,15][OP2B:A0][OP2B:A0][OP29:9D,3][OP29:9C,3][OP3B:AC,7][OP28:40,EE][SW0:FF]|

poolstring_0D803F |[OP3B:AC,88]|

poolstring_0D8042 |[OP28:72,9][SW0:FF]|

poolstring_0D8047 |[OP28:9C,EE][SW0:FF]|

poolstring_0D804C |[OP4A:A,3,2][OP48][OP29:1B,1]ベ[OP13:C]私は[N]\
ごいっしょできません[OP10]さようなら[OP12][OP15][OP3B:AC,7][S:47,15][OP2B:A0][OP29:9C,0]|

poolstring_0D8078 |[JOB:3,A8][OP28:8A,1][SW1:9E]|

poolstring_0D8080 |[OP4A:A,1,F0][OP28:8A,0][SW1:9E]|

poolstring_0D8089 |[OP47:11,6E,0][OP4A:A,1,29][OP4A:20,2,E9][SW0:40]|

poolstring_0D8097 |ギ[ENT9:F][SW1:47]|

poolstring_0D809C |[OP11]デ[S:F][ENTA:30]べ[OP13:D]バカヤロー！|

poolstring_0D80AB |[JOB:3,A8][OP28:8A,1][SW1:9E]|

poolstring_0D80B3 |[OP4A:B,1,F0][OP28:8A,0][SW1:9E]|

poolstring_0D80BC |[OP47:11,70,0][OP4A:B,1,29][OP4A:20,2,E9][SW0:40]|

poolstring_0D80CA |ギ[ENT9:F][SW1:47]|

poolstring_0D80CF |[OP11]ド[S:49]0に|

poolstring_0D80D5 |[JOB:3,A8][OP28:8A,1][SW1:9E]|

poolstring_0D80DD |[OP4A:C,1,F0][OP28:8A,0][SW1:9E]|

poolstring_0D80E6 |[OP47:11,71,0][OP4A:C,1,29][OP4A:20,2,E9][SW0:40]|

poolstring_0D80F4 |ギ[ENT9:F][SW1:47]|

poolstring_0D80F9 |[OP11]バ[S:49]0に|

poolstring_0D80FF |生きわかれの[N]\
弟を[N]\
さがしているんです|

poolstring_0D8114 |[OP29:8A,0]|

poolstring_0D8117 |[OP47:17,1,C][OP4A:20,3,1B][OP45][SW0:40]|

poolstring_0D8122 |ギ[OP10][ENTF:1][OP47:11,6B,80][OP47:10,17,7F][OP47:10,18,7F][OP4A:2,3,2]ポポ[ENTF:90][EVT:B][OP4A:20,2,47][SW0:40]|

poolstring_0D8142 |ギ[ENT8:F][01]|

poolstring_0D8146 |[OP29:3F,1]|

poolstring_0D8149 |[OP2D:FC][OP2C:0]！[N]\
いいひびきだ|

poolstring_0D8155 |[OP2C:0]さん[OP14:10]‥‥[OP14:10][N]\
[OP2D:F9]|

poolstring_0D8162 |[OP47:11,6C,0][OP4A:7,6,2][SW3:1C]|

poolstring_0D816C |[OP41:21,30][ENTF:1][OP30:A7][OP10][OP13:C][OP2C:13]！！[OP12][N]\
なぜおまえが‥‥[OP12][OP15][OP10]‥‥[OP14:5]ギルド[OP14:5]‥‥ばんざい‥‥[OP10][OP14:20]‥‥[OP14:10][OP2C:7]！！[N]\
死にたくない！！‥‥[OP14:10][OP10]‥‥[OP14:10][OP2D:B4]の‥‥[OP14:10]西に‥‥[OP14:10][OP15][OP47:11,74,40][ENTF:1][OP13:D][OP2C:13]ーーーーーーー[OP12][OP15][OP13:D]‥‥[OP14:20]ゆるさねえ！[OP12][OP15][OP47:11,6C,0][OP4A:7,1,32][JOB:1,74][OP47:11,6C,40][ENTF:A][OP3B:AD,81][OP28:59,22][SW0:FF]|

poolstring_0D81FF |[OP3B:7,82]|

poolstring_0D8202 |[OP15][OP10]どれを[N]\
おぼえますか？[OP12][OP15][OP13:F][OP17][OP18][S:42,DD][OP22:B][OP1D][OP13:0][OP22:5]ジュエル[OP32][OP10][ENT8:10][OP18][S:42,DF][OP22:B][OP1D][OP13:2][OP22:5]金[S:58][OP10][ENT6:10][OP18][S:42,E1][OP22:B][OP1D][OP13:4][OP10][OP18][S:42,E3][OP22:B][OP1D][OP13:6][OP10][OP18][S:42,E5][OP22:B][OP1D][OP13:8][OP10][OP18][S:42,E7][OP22:B][OP1D][OP13:A][OP10][OP18][S:42,E9][OP22:B][OP1D][OP13:C]|

poolstring_0D826A |それをてにいれるには[OP10]なかなかほねをおったろう[OP10][OP12]おまえたちの[N]\
しんぎにこたえて[OP10]これをおくろう[OP12][OP15]|

poolstring_0D829C |これを[N]\
戦いのときにつかえば[OP10]わが[N]\
ぶんしんをよびだせる[OP10][OP12]3かいだけ[N]\
おまえの[OP10]てだすけを[N]\
してやろう[OP10][OP12]では[N]\
さらばだ|

poolstring_0D82DA |やろう|

poolstring_0D82DD |やつ|

poolstring_0D82DF |わかりました！|

poolstring_0D82E6 |はーい！|

poolstring_0D82EA |いっちょ[N]\
やるか！|

poolstring_0D82F3 |‥わかったわ|

poolstring_0D82F9 |ふっ[N]\
わかった|

poolstring_0D8300 |おう！|

poolstring_0D8303 |おとおりください[OP4A:B,1,81]|

poolstring_0D830F |わ|

poolstring_0D8310 |ぞ|

poolstring_0D8311 |ぜ|

poolstring_0D8312 |だすんだ|

poolstring_0D8316 |だして|

poolstring_0D8319 |まだ[N]\
そのときでは[N]\
ない！|

poolstring_0D8326 |だしなさい|

poolstring_0D832B |だせ[OP28:41,FF][SW0:FF]|

poolstring_0D8332 |よ|

poolstring_0D8333 |[OP1F:0,64][OP1F:1,0]北[OP2D:B3][JOB:0,15][OP4A:20,2,21][SW0:F]|

poolstring_0D8346 |[SW1:F]|

poolstring_0D8348 |こ[OP4A:20,3,36][OP2C:0][S:63,12][ENTF:1][SW0:1F]|

poolstring_0D8356 |てめえ|

poolstring_0D8359 |[OP1F:0,32][OP1F:1,0]南[OP2D:B3][JOB:0,15][OP47:11,67,80][OP4A:2,3,2][OP39][OP30:47][OP11]ヂ[S:4A][OP20:2,11][SW0:F]|

poolstring_0D837A |[SW1:F]|

poolstring_0D837C |こ[ENTF:A][OP4A:20,5,14][OP35][OP1F:16,0][S:63,1E][ENTF:1][ENT8:44][OP3B:3,82][OP3B:6,82][OP4A:20,4,1B][OP46][OP11][SW0:40]|

poolstring_0D839C |ギ[OP12][ENTF:1][ENTF:90][OP47:17,1,1A][OP4A:20,2,11][SW0:F]|

poolstring_0D83AC |[SW1:28]|

poolstring_0D83AE |[OP41:E,1]さ[EVT:B]|

poolstring_0D83B4 |皇帝は[N]\
げんきだぞ！|

poolstring_0D83C0 |いつも[N]\
めいわくばかり[N]\
かけちゃって[N]\
すまないね|

poolstring_0D83D8 |[OP15][OP13:B]けいこく！！[OP10]じょそうのまま[N]\
[OP2D:B3]から[N]\
でない！！|

poolstring_0D83F4 |[OP47:12,8A,1][OP10][OP2C:0]‥‥[OP10]やはり[N]\
あなたの道は[N]\
ここへつづいていたのね[OP10][OP12]オウルが[N]\
あなたをこの森につれてきたとき[OP10]この子だけは[N]\
[OP2D:B0]に[OP10]ひきよせられることがないようにと[OP10]ねがっていたのですが‥‥[OP12][OP11]シルベン[N]\
あなたが‥‥[OP12]エリス‥‥[OP12][OP15][OP10][OP15]私は[N]\
あなたが[N]\
この森で[N]\
一生おだやかに[OP10]くらしていければと[N]\
のぞんでいました‥‥[OP10][OP12]しかし[N]\
[OP2D:B0]は[N]\
あなたのうんめいも[OP10]ひきよせて[N]\
からみあわせて[N]\
いくようです‥‥[OP10][OP12]‥‥ああ[N]\
やはり[N]\
エロールは[N]\
あんなものを[OP10]つくるべきでは[N]\
なかったわ！[OP10][OP12][OP2C:0][OP10]あなたに[N]\
このシンボルを[N]\
さずけますが[OP10]あなたが[N]\
[OP2D:B0]の[N]\
くびきからのがれ[OP10]その生を[N]\
まっとうすることをいのります[OP12][OP15][OP1F:B7,EC][EVT:4][OP13:B][OP2D:EC]をてにいれた[OP12][OP15][OP47:11,6B,40][ENTF:A]|

poolstring_0D8542 |くれ[OP28:41,FF][SW0:FF]|

poolstring_0D8549 |よ|

poolstring_0D854A |[OP3A:2A,4][SW1:73]|

poolstring_0D854F |[JOB:1,BD][OP12][OP15][OP4A:20,2,21][SW0:F]|

poolstring_0D855A |[01]|

poolstring_0D855B |[OP10][S:73,D8][S:73,D7]うだ[OP10][S:73,D6]っておこう！[OP10][OP12]いくぞ！[N]\
[OP2C:1B]！！[OP12][OP49:26,5D]|

poolstring_0D857D |ね|

poolstring_0D857E |[OP29:65,A][OP4A:6,1,F4][JOB:1,74][JOB:1,23][OP47:15,F0,97][OP49:6B,62]|

poolstring_0D8592 |あんた[N]\
どこの[N]\
むすめさんだい？[OP10]うちの[N]\
ファラと[N]\
おなじぐらい[N]\
きりょうがいいね|

poolstring_0D85BB |す[OP49:86,16]|

poolstring_0D85BF |[OP11][OP17][OP18]べつにようはない[OP11][OP18]めいふにいくから[FE]とおせ！[OP17][OP19][SW0:FF]|

poolstring_0D85DD |[SW0:FF]|

poolstring_0D85DF |[OP10]ものずきなやつだな[OP10]まあ[N]\
いきたいのならば[N]\
おれは[N]\
とめないぞ[OP12][OP15][OP11][OP15][OP4A:6,1,82]|

poolstring_0D8607 |だ|

poolstring_0D8608 |よ|

poolstring_0D8609 |お金が[N]\
たりません[40][OP4B]|

poolstring_0D8615 |う[OP28:41,E][SW1:B2]|

poolstring_0D861B |[OP28:42,E][SW1:B2]|

poolstring_0D8620 |[OP28:43,E][SW1:B2]|

poolstring_0D8625 |よ|

poolstring_0D8626 |[OP29:3F,1]生あるものが[N]\
ここになにをしにきた！[OP12][OP11][OP17][OP18]なんでもありません[OP11][OP18][OP2D:FB]の[FE]いばしょをおしえろ[OP11][OP18]つよいぶきをくれ！[OP28:49,DD][SW1:CD]|

poolstring_0D8668 |[OP11][OP18][OP2C:F]を生きかえらせろ[SW1:CD]|

poolstring_0D8677 |んですか|

poolstring_0D867B |[OP17][OP19][SW0:FF]|

poolstring_0D867F |[SW0:FF]|

poolstring_0D8681 |[SW2:39]|

poolstring_0D8683 |[SW2:B]|

poolstring_0D8685 |[OP15][OP10][OP15]つまらんことのためにきたなー[OP10]わざわざ[N]\
ここまできたのだ[OP10]てぶらでかえすわけにも[N]\
いくまい[OP10][OP12]ねがいはかなえてやるが[N]\
だいしょうはいただくぞ[OP10]それでもいいか？[N]\
きさまなら[N]\
ぜったいこうかいするような[N]\
だいしょうだが[OP12][OP11][OP17][OP18]やっぱり[FE]やめとく[OP11][OP18]かまわん！[FE]やれ[OP17][OP19][SW0:FF]|

poolstring_0D870E |[SW0:FF]|

poolstring_0D8710 |[OP15][OP10][OP15][OP29:49,C][OP29:B6,9][OP2A:B7][EVT:26]これで[N]\
やつは生きかえったぞ[OP10][OP12]‥‥[OP10][OP12][OP2D:C7]に[N]\
凍りついた城がある[OP10]そこに[N]\
きょうりょくなぶきがある[N]\
いってみろ！[OP29:75,7]|

poolstring_0D875C |の|

poolstring_0D875D |んだ|

poolstring_0D875F |なんですか？[OP10]しごとのじゃまを[N]\
しないでください|

poolstring_0D8777 |ら|

poolstring_0D8778 |やめろ|

poolstring_0D877B |やめて|

poolstring_0D877E |[OP28:9F,C][SW1:67]|

poolstring_0D8783 |[OP3A:33,4][SW1:67]|

poolstring_0D8788 |[OP3A:88,2][SW1:67]|

poolstring_0D878D |[OP2C:0]さま！[OP10]ほんとうに[OP2D:FB]と戦うおつもりですか？[OP12][OP11][OP17][OP18]もちろんだよ[FE][OP2D:F3][OP11][OP18]そんなつもりは[FE]ない[OP17][OP19][SW0:FF]|

poolstring_0D87C3 |[SW1:62]|

poolstring_0D87C5 |[OP15][OP11][OP15]そうきいて[N]\
ほっとしましたわ[OP10][OP2C:0]さまには[N]\
死んでほしくありません！|

poolstring_0D87EB |やめなさい|

poolstring_0D87F0 |まて|

poolstring_0D87F2 |まちなさい|

poolstring_0D87F7 |まてい|

poolstring_0D87FA |まちな|

poolstring_0D87FD |おまえ|

poolstring_0D8800 |あなた|

poolstring_0D8803 |あんた|

poolstring_0D8806 |ぼく|

poolstring_0D8808 |[OP28:A0,1]たち|

poolstring_0D880D |おれ|

poolstring_0D880F |[OP28:40,E][SW1:DD]|

poolstring_0D8814 |[OP28:41,E][SW1:DF]|

poolstring_0D8819 |[OP28:42,E][SW1:DF]|

poolstring_0D881E |[OP28:43,E][SW1:DF]|

poolstring_0D8823 |私|

poolstring_0D8825 |[OP28:40,E][SW1:DA]|

poolstring_0D882A |[OP28:44,E][SW1:DB]|

poolstring_0D882F |[OP28:41,E][SW1:B9]|

poolstring_0D8834 |[OP28:45,E][SW1:DB]|

poolstring_0D8839 |[OP28:42,E][SW1:DA]|

poolstring_0D883E |[OP28:46,E][SW1:DC]|

poolstring_0D8843 |[OP28:47,E][SW1:DC]|

poolstring_0D8848 |きさま|

poolstring_0D884B |[OP28:40,E][SW1:DB]|

poolstring_0D8850 |[OP28:44,E][SW1:DB]|

poolstring_0D8855 |[OP28:45,E][SW1:DB]|

poolstring_0D885A |[OP28:41,E][SW1:DC]|

poolstring_0D885F |[OP28:42,E][SW1:DC]|

poolstring_0D8864 |[OP28:46,E][SW1:DC]|

poolstring_0D8869 |[OP28:43,E][SW1:DC]|

poolstring_0D886E |[OP28:47,E][SW1:DC]|

poolstring_0D8873 |[OP28:44,E][SW1:D3]|

poolstring_0D8878 |[OP28:45,E][SW1:D5]|

poolstring_0D887D |[OP28:42,E][SW1:D6]|

poolstring_0D8882 |[OP28:46,E][SW1:D7]|

poolstring_0D8887 |[OP28:43,E][SW1:D8]|

poolstring_0D888C |[OP28:47,E][SW1:D9]|

poolstring_0D8891 |やめろ[OP28:41,FF][SW0:FF]|

poolstring_0D8899 |い|

poolstring_0D889A |[OP28:44,E][SW1:DA]|

poolstring_0D889F |[OP28:41,E][SW1:DC]|

poolstring_0D88A4 |[OP28:45,E][SW1:DB]|

poolstring_0D88A9 |[OP28:46,E][SW1:DC]|

poolstring_0D88AE |[OP28:43,E][SW1:DC]|

poolstring_0D88B3 |[OP28:47,E][SW1:DC]|

poolstring_0D88B8 |きみ|

poolstring_0D88BA |[OP28:41,E][SW1:A7]|

poolstring_0D88BF |[OP28:42,E][SW1:A8]|

poolstring_0D88C4 |[OP28:46,E][SW1:A8]|

poolstring_0D88C9 |[OP28:43,E][SW1:A7]|

poolstring_0D88CE |[OP28:47,E][SW1:A8]|

poolstring_0D88D3 |ひと|

poolstring_0D88D5 |[OP28:44,E][SW1:CE]|

poolstring_0D88DA |[OP28:45,E][SW1:E7]|

poolstring_0D88DF |[OP28:42,E][SW1:E7]|

poolstring_0D88E4 |[OP28:46,E][SW1:E7]|

poolstring_0D88E9 |[OP28:47,E][SW1:E7]|

poolstring_0D88EE |んだ[OP28:41,E][SW1:C8]|

poolstring_0D88F5 |の[OP28:45,E][SW1:C8]|

poolstring_0D88FB |[OP28:46,E][SW1:C8]|

poolstring_0D8900 |[OP28:42,E][SW1:C7]|

poolstring_0D8905 |さ|

poolstring_0D8906 |る[OP28:44,E][SW0:FF]|

poolstring_0D890C |[OP28:45,E][SW0:FF]|

poolstring_0D8911 |[OP28:46,E][SW0:FF]|

poolstring_0D8916 |[OP28:47,E][SW0:FF]|

poolstring_0D891B |か|

poolstring_0D891C |[OP28:40,E][SW1:EA]|

poolstring_0D8921 |[OP28:45,E][SW1:EA]|

poolstring_0D8926 |[OP28:42,E][SW1:EA]|

poolstring_0D892B |じゃあ|

poolstring_0D892E |では|

poolstring_0D8930 |しらないか？|

poolstring_0D8936 |しらねーか？|

poolstring_0D893C |しりませんか？|

poolstring_0D8943 |ごぞんじですか？|

poolstring_0D894B |[OP28:41,E][SW1:D1]|

poolstring_0D8950 |[OP28:43,E][SW1:D1]|

poolstring_0D8955 |[OP28:47,E][SW1:D1]|

poolstring_0D895A |たち|

poolstring_0D895C |[OP28:44,E][SW1:CE]|

poolstring_0D8961 |[OP28:45,E][SW1:CE]|

poolstring_0D8966 |[OP28:46,E][SW1:CE]|

poolstring_0D896B |んだ[OP28:42,FF][SW0:FF]|

poolstring_0D8972 |[OP28:41,FF][SW0:FF]|

poolstring_0D8977 |[OP28:43,FF][SW0:FF]|

poolstring_0D897C |い|

poolstring_0D897D |[OP28:40,E][SW1:CC]|

poolstring_0D8982 |[OP28:44,E][SW1:CE]|

poolstring_0D8987 |[OP28:45,E][SW1:CC]|

poolstring_0D898C |[OP28:42,E][SW1:CC]|

poolstring_0D8991 |[OP28:46,E][SW1:CC]|

poolstring_0D8996 |んだ[OP28:47,FF][SW0:FF]|

poolstring_0D899D |い|

poolstring_0D899E |[OP28:41,E][SW1:CA]|

poolstring_0D89A3 |[OP28:42,E][SW1:CA]|

poolstring_0D89A8 |[OP28:46,E][SW1:CA]|

poolstring_0D89AD |[OP28:43,E][SW1:CA]|

poolstring_0D89B2 |[OP28:47,E][SW1:CA]|

poolstring_0D89B7 |います|

poolstring_0D89BA |[OP28:40,E][SW1:C7]|

poolstring_0D89BF |[OP28:44,E][SW1:C8]|

poolstring_0D89C4 |[OP28:41,E][SW1:C7]|

poolstring_0D89C9 |[OP28:45,E][SW1:C8]|

poolstring_0D89CE |[OP28:42,E][SW1:C7]|

poolstring_0D89D3 |[OP28:46,E][SW1:C8]|

poolstring_0D89D8 |[OP28:43,E][SW1:C7]|

poolstring_0D89DD |[OP28:47,E][SW1:C7]|

poolstring_0D89E2 |[OP28:41,E][SW1:C5]|

poolstring_0D89E7 |[OP28:42,E][SW1:C5]|

poolstring_0D89EC |[OP28:46,E][SW1:C5]|

poolstring_0D89F1 |[OP28:43,E][SW1:C5]|

poolstring_0D89F6 |[OP28:47,E][SW1:C5]|

poolstring_0D89FB |します|

poolstring_0D89FE |[OP28:44,E][SW1:C2]|

poolstring_0D8A03 |[OP28:45,E][SW1:C2]|

poolstring_0D8A08 |だ[OP28:46,E][SW1:C2]|

poolstring_0D8A0E |[OP28:47,E][SW1:C2]|

poolstring_0D8A13 |な|

poolstring_0D8A14 |[OP28:44,E][SW1:CE]|

poolstring_0D8A19 |[OP28:41,E][SW1:CF]|

poolstring_0D8A1E |[OP28:43,E][SW1:CF]|

poolstring_0D8A23 |[OP28:47,E][SW1:CF]|

poolstring_0D8A28 |んです|

poolstring_0D8A2B |[OP28:44,E][SW0:FF]|

poolstring_0D8A30 |[OP28:45,E][SW0:FF]|

poolstring_0D8A35 |[OP28:41,E][SW1:BF]|

poolstring_0D8A3A |[OP28:42,E][SW1:BF]|

poolstring_0D8A3F |[OP28:43,E][SW1:BF]|

poolstring_0D8A44 |[OP28:46,E][SW1:C8]|

poolstring_0D8A49 |[OP28:47,E][SW1:C8]|

poolstring_0D8A4E |ください|

poolstring_0D8A52 |[OP28:40,E][SW1:CC]|

poolstring_0D8A57 |の[OP28:44,FF][SW0:FF]|

poolstring_0D8A5D |[OP28:45,FF][SW0:FF]|

poolstring_0D8A62 |か[OP28:41,E][SW0:FF]|

poolstring_0D8A68 |[OP28:42,E][SW0:FF]|

poolstring_0D8A6D |[OP28:43,E][SW0:FF]|

poolstring_0D8A72 |い|

poolstring_0D8A73 |[OP28:40,E][SW1:B3]|

poolstring_0D8A78 |[OP28:44,E][SW1:B4]|

poolstring_0D8A7D |[OP28:41,E][SW1:B7]|

poolstring_0D8A82 |[OP28:45,E][SW1:B6]|

poolstring_0D8A87 |[OP28:42,E][SW1:B7]|

poolstring_0D8A8C |[OP28:46,E][SW1:B6]|

poolstring_0D8A91 |[OP28:43,E][SW1:B7]|

poolstring_0D8A96 |だしなよ|

poolstring_0D8A9A |[OP28:44,E][SW1:CE]|

poolstring_0D8A9F |[OP28:45,E][SW1:CE]|

poolstring_0D8AA4 |[OP28:46,E][SW1:CE]|

poolstring_0D8AA9 |んだ[OP28:47,FF][SW0:FF]|

poolstring_0D8AB0 |い|

poolstring_0D8AB1 |[OP28:40,E][SW1:B1]|

poolstring_0D8AB6 |[OP28:44,E][SW0:FF]|

poolstring_0D8ABB |[OP28:41,E][SW1:B2]|

poolstring_0D8AC0 |[OP28:45,E][SW0:FF]|

poolstring_0D8AC5 |[OP28:42,E][SW1:B1]|

poolstring_0D8ACA |[OP28:46,E][SW1:C8]|

poolstring_0D8ACF |[OP28:43,E][SW1:B2]|

poolstring_0D8AD4 |[OP28:47,E][SW1:C8]|

poolstring_0D8AD9 |[OP28:40,E][SW1:C8]|

poolstring_0D8ADE |[OP28:44,E][SW1:B0]|

poolstring_0D8AE3 |[OP28:41,E][SW1:B2]|

poolstring_0D8AE8 |[OP28:45,E][SW1:B0]|

poolstring_0D8AED |[OP28:42,E][SW0:FF]|

poolstring_0D8AF2 |[OP28:46,E][SW1:C8]|

poolstring_0D8AF7 |[OP28:43,E][SW1:B2]|

poolstring_0D8AFC |[OP28:47,E][SW1:C8]|

poolstring_0D8B01 |[OP28:40,E][SW1:A9]|

poolstring_0D8B06 |[OP28:44,E][SW1:AA]|

poolstring_0D8B0B |[OP28:41,E][SW1:AB]|

poolstring_0D8B10 |[OP28:45,E][SW1:AC]|

poolstring_0D8B15 |[OP28:42,E][SW1:AD]|

poolstring_0D8B1A |[OP28:43,E][SW1:AE]|

poolstring_0D8B1F |わかったよ|

poolstring_0D8B24 |[OP28:40,E][SW1:EE]|

poolstring_0D8B29 |[OP28:44,E][SW1:ED]|

poolstring_0D8B2E |[OP28:41,E][SW1:EC]|

poolstring_0D8B33 |[OP28:45,E][SW1:EE]|

poolstring_0D8B38 |[OP28:42,E][SW1:EB]|

poolstring_0D8B3D |[OP28:43,E][SW1:EC]|

poolstring_0D8B42 |しらないかい？|

poolstring_0D8B49 |[40][OP4B]|

poolstring_0D8B4B |おとまりに[N]\
なりますか？[OP11][OP17][OP18]やめておく[OP11][OP18]とまる[OP17][OP19][SW0:FF]|

poolstring_0D8B68 |[SW0:FF]|

poolstring_0D8B6A |[OP15][OP10][OP15][OP4A:20,6,24][OP36][OP11][OP31:10][SW0:40]|

poolstring_0D8B77 |ギ[ENTD:F][SW1:2]|

poolstring_0D8B7C |[21]|

poolstring_0D8B7D |[OP3A:1C,1][SW2:C]|

poolstring_0D8B82 |やあ[N]\
[OP2C:0]！[OP10][S:73,DF][JOB:2,F][SW2:D]|

poolstring_0D8B91 |[OP3A:1C,4][SW2:14]|

poolstring_0D8B96 |よお[N]\
[OP2C:0]！[OP10][S:73,DF][JOB:2,F][SW2:15]|

poolstring_0D8BA5 |[OP28:42,66][SW2:18]|

poolstring_0D8BAA |‥‥‥|

poolstring_0D8BAD |[OP3A:1D,4][SW2:32]|

poolstring_0D8BB2 |よお[N]\
[OP2C:0]！[OP10]いっしょにいくか？[JOB:2,F][JOB:2,E][OP49:99,CE]|

poolstring_0D8BCB |[OP3A:1C,2][SW2:37]|

poolstring_0D8BD0 |[OP2C:0]！[OP10]いっしょにいこう！[JOB:2,F][OP49:9C,E1]|

poolstring_0D8BE3 |[OP28:45,66][SW2:3C]|

poolstring_0D8BE8 |‥‥‥|

poolstring_0D8BEB |[OP3A:1D,2][SW2:44]|

poolstring_0D8BF0 |やあ[N]\
[OP2C:0]！[OP10][S:73,DF][JOB:2,F][OP49:A0,54]|

poolstring_0D8C00 |[OP3A:1D,8][SW2:49]|

poolstring_0D8C05 |よお[N]\
[OP2C:0]！[OP10][S:73,DF][JOB:2,F][OP49:A2,89]|

poolstring_0D8C15 |[OP28:76,44][EVT:22][OP28:76,44][SW0:FF]|

poolstring_0D8C1F |[OP28:45,EF][EVT:22][OP28:45,EF][SW0:FF]|

poolstring_0D8C29 |[OP47:17,0,1][OP47:17,1,6][OP47:17,2,F][EVT:F][OP28:45,EE][SW1:56]|

poolstring_0D8C3C |[OP13:B]‥‥ディア‥‥ーディア‥‥[OP2C:B]！！[OP12][OP15][OP4A:20,2,41][SW0:F]|

poolstring_0D8C57 |[SW1:11]|

poolstring_0D8C59 |いまのこえは‥‥‥[OP12][OP15][OP1F:0,B][EVT:21][OP4A:B,1,21][JOB:1,74][OP47:12,8A,0][OP10]オウル！！[OP12][OP15][OP13:B]‥かえってくるのじゃ[N]\
かえってくるのじゃ[OP10]‥‥じかんが‥‥ない‥‥クローデ‥‥[OP12][OP15][OP47:11,70,80][OP4A:B,1,10][OP4A:20,3,20]ヨ[SW0:F]|

poolstring_0D8CB6 |[SW1:10]|

poolstring_0D8CB8 |[OP2C:0][N]\
ごめんなさい[OP10][OP12]私は[N]\
[OP2D:BE]に[N]\
かえらなければならないわ[OP10][OP12]オウルが[N]\
よんでいるの[OP12][OP11][OP17][OP18]いっしょにいく[OP11][OP18]いかせてやる[OP11][OP18]いかせない[OP3C][OP19][SW0:FF]|

poolstring_0D8D02 |[SW1:57]|

poolstring_0D8D04 |[SW1:58]|

poolstring_0D8D06 |[OP15][OP10][OP15]オウルは[N]\
私をそだててくれたの[OP10][OP2C:0][N]\
わかって！[OP12][OP11][OP17][OP18]いっしょにいく[OP11][OP18]いかせてやる[OP11][OP18]いかないでくれ[OP3C][OP19][SW0:FF]|

poolstring_0D8D42 |[SW1:57]|

poolstring_0D8D44 |[SW1:58]|

poolstring_0D8D46 |[OP15][OP10][OP15]オウルをすてて[N]\
あなたといくわけには[N]\
いかないわ[OP10]さようなら[N]\
[OP2C:0][OP12][OP15][OP47:11,70,80][OP4A:B,3,43][OP16][SW0:4A]|

poolstring_0D8D77 |[OP20:2,EA][SW0:40]|

poolstring_0D8D7C |ギ[ENTA:F][SW1:47]|

poolstring_0D8D81 |[OP11]ド[S:40][OP47:5,2B,A0][OP29:45,C][OP29:76,6][EVT:22]|

poolstring_0D8D91 |[OP28:81,E][SW0:FF]|

poolstring_0D8D96 |[S:73,B5]のために[N]\
うたっていたところです[OP12][OP15][OP47:17,1,23][EVT:B]|

poolstring_0D8DB1 |[OP15][OP10][OP15]ただでは[N]\
ゆずれんぞ！[OP28:A0,2F][SW0:FF]|

poolstring_0D8DC4 |[OP10][OP2C:1]の[N]\
命をもらおう！[OP12][OP11][OP17][OP18]そんなことが[FE]できるか！[OP11][OP18]はい！[FE]どうぞ！！[OP11][OP18]てめえ[FE]ゆるさん！[FE]戦う[OP17][OP19][SW0:FF]|

poolstring_0D8DFF |[SW0:FF]|

poolstring_0D8E01 |[SW3:94]|

poolstring_0D8E03 |[OP29:3D,2][OP49:6B,62]|

poolstring_0D8E09 |ぼくは[N]\
[OP2D:C8]王国[N]\
[OP2D:BB]公[OP10][OP2D:F7]の子[N]\
[OP2C:6]です[OP10][OP12][JOB:0,45][OP12][OP15][OP10][OP15][OP2D:F0]の大軍に[N]\
[OP2D:BB]城が[OP10]うばわれてから[N]\
あちこちを旅して[N]\
やっと[OP10]ここまできました[OP12][OP11][OP17][OP18]じぶんとは[FE]みぶんがちがうな[OP11][OP18]いっしょにいこう[OP3C][OP19][SW0:FF]|

poolstring_0D8E79 |[SW0:FF]|

poolstring_0D8E7B |[OP15][OP10][OP15][OP28:40,55][SW2:D]|

poolstring_0D8E83 |これから[N]\
宮殿へいって[OP10][OP2C:17][OP2D:F8]に[N]\
おめにかかるつもりです[OP12][OP15][SW2:D]|

poolstring_0D8EA6 |[JOB:1,97][OP47:11,6B,40][OP29:40,E][OP3B:1C,81][OP3B:2,88][OP3B:D,84][OP3B:E,87][OP2A:A0][S:46,0]|

poolstring_0D8EC1 |[OP3A:28,8D][SW0:FF]|

poolstring_0D8EC6 |[OP3A:34,1][SW0:FF]|

poolstring_0D8ECB |[S:19,ED][SW2:1B]|

poolstring_0D8ED0 |[OP12][OP11][OP17][OP18]やめておく[OP11][OP18]いっしょにいく[OP17][OP19][SW1:FF]|

poolstring_0D8EE6 |[SW1:FF]|

poolstring_0D8EE8 |[OP15][OP10][OP15]|

poolstring_0D8EEB |[OP11]陛下[N]\
ごぶじですか？[OP12][OP10]おまえ[JOB:1,DE]は[N]\
私をまもりにきてくれたのか！[OP12][OP15][OP11][OP15]なんとか[N]\
かこみを[N]\
とっぱして‥‥‥[OP12][OP15][OP4A:7,3,2][OP2E][JOB:1B,1]ベ[OP30:7D][OP10][OP13:D]そうは[N]\
いかないよ！[OP12][OP15][OP47:11,6C,0][OP4A:7,1,26][OP4A:20,3,10]ル[SW0:40]|

poolstring_0D8F52 |ギ[ENT4:F][SW1:29]|

poolstring_0D8F57 |じ[ENTB:29][OP3D:2,1F]ー[OP15][OP30:78][OP13:C]ここで[N]\
なかよく死ね！|

poolstring_0D8F6F |[OP29:3D,2][OP29:59,F][OP11][JOB:1,E1]が[N]\
ギルドの[N]\
頭[JOB:1,F5]！[OP12][OP10]‥‥[OP2D:D5]の名をかりて[N]\
[OP2D:CA]を[OP10]こんらんさせるけいかくも[N]\
ここまでか‥‥‥[OP10][OP12][JOB:2,3F]おまえ[JOB:1,DE]！[OP10][OP2D:FB]さまの[N]\
ふっかつをそししようと[OP10]しているらしいが[N]\
ほんとうか！？[OP10]ならば[N]\
ようしゃはせんぞ[OP12][OP15][OP11][OP15][OP17][OP18]そのとおり！[FE]きさまこそ[FE]ゆるさん！！[OP11][OP18]そんな[FE]めっそうもない[OP3C][OP19][SW0:FF]|

poolstring_0D9013 |[SW2:17]|

poolstring_0D9015 |[OP10]そうか[N]\
では[N]\
みのがして‥‥‥[OP10][OP14:10]やるものか！！[OP14:10][N]\
やれ！[OP14:5][OP15][OP47:15,FB,3][SW2:17]|

poolstring_0D903E |[OP30:78][OP10][OP13:D]ぎゃーぎゃー|

poolstring_0D9049 |[OP2D:B3]にすんでたんだが[N]\
ちょっとばかし[OP10]いづらくなってね[N]\
ほとぼりさましに[OP10]旅をしてるって[N]\
わけさ！[OP12][OP11][OP17][OP18]つかえないタイプだな[OP11][OP18]なにかと[FE]べんりそうなタイプ！[OP3C][OP19][SW0:FF]|

poolstring_0D909E |[SW0:FF]|

poolstring_0D90A0 |[OP15][OP10][OP15]もちろん！[N]\
やくにたつぜ！！[OP12][OP15][SW2:15]|

poolstring_0D90B5 |おいら[N]\
[OP2C:7]ってんだ[N]\
よろしくな[OP10][OP28:41,99][SW2:13]|

poolstring_0D90CB |[OP49:90,7B]|

poolstring_0D90CE |[JOB:1,97][OP29:41,E][OP3B:1C,84][OP3B:2,88][OP3B:3,82][OP3B:6,82][OP3B:E,88][OP2A:A0][S:46,1][OP47:11,6C,40]|

poolstring_0D90EC |[OP47:17,1,13][EVT:B][OP29:8E,0][OP29:84,0][OP29:52,F][OP29:54,F][OP29:86,0][OP29:98,1][OP29:99,1][ENT8:1B][JOB:1,74][OP30:61][OP10][OP13:C]そなた[JOB:1,DE]は[N]\
サルーインと[OP10]たたかうつもりのようだな[OP10][OP12]ミルザは[N]\
その命をささげたが[OP10]そなた[JOB:1,DE]は[N]\
生きてもどって[OP10]くるのだぞ！[OP10][OP12]そのとき[N]\
いままでの[OP10]すべての[N]\
くろうに[N]\
むくいよう[OP12][ENTF:F1][OP15][SW3:27]|

poolstring_0D9177 |[OP11][OP15][OP4A:7,1,68][OP4A:6,1,11][OP4A:20,2,E5][SW0:40]|

poolstring_0D9187 |ギ[ENT5:F][SW1:47]|

poolstring_0D918C |[OP11]ゾ[40]|

poolstring_0D918F |[OP3A:1D,1][SW2:19]|

poolstring_0D9194 |やあ[N]\
[OP2C:0][OP10]いっしょにいくか？[JOB:2,F][JOB:1,97][OP49:92,3C]|

poolstring_0D91AC |おれのなは[N]\
[OP2C:8][OP12][OP11][OP17][OP18]すかしたやつだなー[FE]やだやだ[OP11][OP18]かっこいい男！[FE]ぜひなかまにせねば[OP17][OP19][SW0:FF]|

poolstring_0D91DE |[SW0:FF]|

poolstring_0D91E0 |[OP15][OP10][OP15][JOB:1,97]おれのなかまになれるほど[N]\
きみはつよいのか？[OP12][OP11][OP17][OP18]いやみな[FE]やつだな！[FE]もういいよ[OP11][OP18]なかまになれば[FE]わかるって！[OP17][OP19][SW0:FF]|

poolstring_0D9224 |[SW0:FF]|

poolstring_0D9226 |[OP15][OP10][OP15]‥‥フッ[OP12][N]\
よし[N]\
いっしょにいこう[OP12][OP15][OP47:11,6D,40][OP29:42,E][OP3B:1D,81][S:46,2][OP2A:A0][OP3B:5,8A][OP3B:6,82][OP3B:7,81][OP3B:8,8A][OP3B:9,82][OP3B:A,81][OP3B:B,88][OP3B:D,84][OP3B:E,8D][OP3B:F,89][OP3B:11,84][OP3B:12,81][OP3B:15,85][OP3B:16,82]|

poolstring_0D9275 |すばらしい！[N]\
おまえたちこそ[N]\
サルーインさまの[OP10]ふっかつのぎしきの[N]\
ささげものとして[N]\
ふさわしい！[OP12]われらの[N]\
おうぎで[N]\
ほうむってやろうぞ！[OP10]トライアングル[N]\
フォーメーション！！[OP29:3D,2][OP47:15,FC,0][OP1F:F6,15]|

poolstring_0D92D8 |[OP11]じつは[N]\
[OP2D:ED]を[N]\
さがしている[JOB:1,F6][OP12][OP10]おお[N]\
もってるぜ[OP10][S:73,DE][S:73,DD][OP10][S:73,DC][S:73,DB]つけるな[OP10][OP12][OP15][OP11][OP15][OP1F:B7,ED][EVT:4]|

poolstring_0D9310 |[OP2D:FB]の[N]\
ふっかつが[N]\
まぢかにせまっています[OP10]この世界も[N]\
ほろんでしまうのでしょうか‥‥？[OP12][OP11][OP17][OP18]しかたないさ[FE]うんめいだ[OP11][OP18]そんなことは[FE]ぜったいにさせない！[OP17][OP19][SW0:FF]|

poolstring_0D9365 |[SW0:FF]|

poolstring_0D9367 |[OP15][OP10][OP15]‥‥‥[OP10][OP12][OP2D:FB]は[N]\
悪神ながらも[N]\
つよい神です[OP10]ふつうのぶきでは[N]\
たおせないでしょう[OP10]ミルザも[N]\
神々のぶきをえて[N]\
戦いました[OP10]そのような[N]\
ぶきを[N]\
どこでてにいれるか‥‥[OP12][OP10][OP28:B6,9][SW2:34]|

poolstring_0D93CA |[OP28:B7,4][SW2:3A]|

poolstring_0D93CF |ウロの東の山中に[N]\
[OP2D:FB]よりもふるい城のはいきょがあるといわれています‥‥[OP3B:B4,81]|

poolstring_0D93FA |ここは[N]\
[OP2D:BC]けいびたいの[N]\
じむしょだ！|

poolstring_0D940D |[OP12][OP15][OP11][OP2D:EC]について[N]\
なにか[OP11][JOB:1,FE]？[OP12][OP10]エリスは[N]\
なぞのおおい女神です[OP10]人に[N]\
すがたをみせることは[N]\
ないといわれていますただ[N]\
森の神シリルとは[N]\
なかがよいそうです[OP12][OP15][OP11][OP15]シリルの[OP2D:FA]は[N]\
どこに[N]\
ある[JOB:1,F1]？[OP12][OP10][OP2D:FA]はありません[OP10]しかし[N]\
[OP2D:BE]が[N]\
シリルといちばんちかい[OP10]ばしょです|

poolstring_0D949D |[ENT6:CD][OP1F:0,A0][EVT:20]|

poolstring_0D94A4 |[OP29:3F,1]おとまりに[N]\
なりますか？[OP11][OP17][OP18]やめておく[OP11][OP18]とまる[OP17][OP19][SW0:FF]|

poolstring_0D94C4 |[SW0:FF]|

poolstring_0D94C6 |[OP15][OP10][OP15][OP4A:20,6,24][OP36][OP11][OP31:10][SW0:40]|

poolstring_0D94D3 |ギ[ENTD:F][SW1:28]|

poolstring_0D94D8 |ぢ[EVT:2][OP21:3A]やえ[SW2:21]|

poolstring_0D94E1 |[OP3B:AD,82][OP29:3F,3][OP29:3D,2][OP47:15,FB,3][OP47:11,73,0][OP4A:E,6,2][ENT7:21][OP26][OP34][OP10][OP4A:20,2,E8][SW0:40]|

poolstring_0D9501 |ギ[ENT8:F][SW1:47]|

poolstring_0D9506 |[OP11][OP21:12][OP30:76][OP10][OP13:D]死ね！[OP10][OP14:20][OP15][OP47:11,73,40]|

poolstring_0D951A |[ENTF:F1][OP47:17,0,1][OP47:17,1,D][OP47:17,2,F][EVT:F][EVT:5][OP14:A0][ENTF:F0][OP28:45,D][SW2:9]|

poolstring_0D9535 |[EVT:22]|

poolstring_0D9537 |[OP47:12,8A,1][OP4A:F,3,2][SW3:1B]|

poolstring_0D9541 |[OP4A:20,5,31][OP21:40]ヨ[SW0:28]|

poolstring_0D954A |[OP41:EF,2][OP2A:28]ヴ[ENTD:2][OP2A:29]ヴ[ENTD:28][OP41:FF,1]は[ENTF:1][OP11][OP2C:13]！！[OP12][N]\
なぜおまえが‥‥[OP12][OP10]‥‥[OP14:5]ギルド[OP14:5]‥‥ばんざい‥‥[OP10][OP14:20]‥‥[OP14:10][OP2C:0]！！[N]\
死にたくない！！‥‥[OP14:10][OP10]‥‥[OP14:10][OP2D:B4]の‥‥[OP14:10]西に‥‥[OP14:10][OP15][OP11][OP15][OP47:11,74,40][OP3B:7,82][ENTF:A][OP11][OP22:7][OP2C:13]ーーーーーー|

poolstring_0D95C2 |[OP29:3F,1]この術で[N]\
よろしいですか？[OP11][OP17][OP18]はい[OP11][OP18]やっぱり[FE]いらない[OP17][OP19][SW0:FF]|

poolstring_0D95E7 |[SW0:FF]|

poolstring_0D95E9 |[OP29:3F,0]|

poolstring_0D95EC |あなたは[N]\
この術を[N]\
まだつかえませんが[OP10][SW2:23]|

poolstring_0D9603 |なーんだ[N]\
もう知ってるんじゃん！[OP10]からかわないでよ！|

poolstring_0D961E |[ENT6:66][OP1F:0,90][EVT:20]|

poolstring_0D9625 |[OP15][OP10][OP15][OP28:A0,3][SW2:28]|

poolstring_0D962D |にんずうがおおいほうがいいわね！[OP12][OP15][JOB:0,3][JOB:0,45][OP12][OP15][OP10][OP15][OP47:11,6D,40][OP47:11,70,40][ENTF:A][OP29:53,3][OP2D:BF]のまちの[N]\
みぎうえの[N]\
ただのみんかが[OP10]地下への[N]\
いりぐちに[N]\
なってるわ[OP10]私は[N]\
いっしょにいけないけど[N]\
がんばってね！[OP49:92,4B]|

poolstring_0D9698 |ちょっと[N]\
にんずうが[N]\
おおすぎるわ[40][OP4B]|

poolstring_0D96AB |[OP17][OP15]|

poolstring_0D96AD |[ENTF:1][OP11]なぜ[N]\
[JOB:1,E0][JOB:1,DE]を[N]\
おそったんだ？！[OP12][OP10]‥‥[OP14:5]ギルド[OP14:5]‥‥ばんざい‥‥[OP10][OP14:20]‥‥[OP14:10]いたいよ[N]\
死にたくないよ！‥‥[OP14:10][OP10]‥‥[OP14:10][OP2D:B4]の‥‥[OP14:10]西に‥‥[OP14:10][OP15][OP11][OP15][OP3B:AD,81][OP47:11,74,40][OP28:59,22][SW0:FF]|

poolstring_0D9711 |[OP3B:7,82]|

poolstring_0D9714 |[ENT8:FF][JOB:1,74][OP28:4D,EE][SW0:FF]|

poolstring_0D971E |[OP28:46,EE][SW0:FF]|

poolstring_0D9723 |[OP47:11,6C,0][OP4A:7,4,2][OP18][OP31:20][OP4A:20,4,E4][SW0:0]|

poolstring_0D9734 |[SW0:F]|

poolstring_0D9736 |[SW1:30]|

poolstring_0D9738 |ぷ[OP10][OP13:C]おれ‥‥やくにたたないから[OP10]いかないほうが[N]\
いいとおもう[OP12][OP11][OP17][OP18]そうだな[FE]すきにしていいぜ[OP11][OP18]そんなことないぜ[OP3C][OP19][SW0:FF]|

poolstring_0D9777 |[SW2:2C]|

poolstring_0D9779 |[OP15][OP10][OP15][OP13:C]‥‥ほんとは[N]\
[OP2D:B3]から[OP10]でたくないんだ‥‥[OP10]いっしょに[N]\
いきたくない‥‥[OP12][OP11][OP17][OP18]しょうがないな[OP11][OP18]むりやりつれていく[OP3C][OP19][SW0:FF]|

poolstring_0D97BC |[SW2:2C]|

poolstring_0D97BE |[OP15][OP10][OP15][OP47:11,6C,0][OP4A:7,4,2][OP10][OP28:10,4A][OP20:4,E4][SW0:0]|

poolstring_0D97D2 |[SW0:F]|

poolstring_0D97D4 |[01]|

poolstring_0D97D5 |[OP15][OP10][OP15][S:47,D][OP2B:A0][OP29:4D,0][OP47:11,6C,0][OP4A:7,4,2][OP10][OP28:10,4A][OP20:4,E4][SW0:0]|

poolstring_0D97F1 |[SW0:F]|

poolstring_0D97F3 |[01]|

poolstring_0D97F4 |[ENT6:A4][OP28:79,33][SW1:74]|

poolstring_0D97FB |[OP3A:AB,8D][SW1:74]|

poolstring_0D9800 |[OP47:17,1,4][EVT:B][JOB:1,74][OP28:44,E][SW2:2E]|

poolstring_0D980E |[OP28:44,EE][SW2:4E]|

poolstring_0D9813 |[OP47:11,6B,0][OP4A:6,3,2][OP1F:24,1B][SW1:74]|

poolstring_0D9820 |[OP47:11,6B,0][OP4A:6,2,11][OP20:1B,1]ベ[OP30:78][OP10][OP13:C]ここが[N]\
私のむらよ！[OP12][OP15][OP47:11,6B,0][OP4A:6,1,10][JOB:1,74][OP13:D]コタソ[N]\
サイノ[OP12][OP15][OP47:11,6B,0][OP4A:6,1,1B][OP4A:20,2,EB][SW0:40]|

poolstring_0D9862 |ギ[ENTB:F][SW1:3B]|

poolstring_0D9867 |め2[SW2:4E]|

poolstring_0D986B |[OP11]へんだわ‥‥[N]\
しずかすぎる‥‥‥[OP3B:AB,82]|

poolstring_0D987F |テーイ[N]\
ナサイタ！[OP10]イニイテイナ[N]\
サアト[N]\
コエタイ[N]\
‥‥コエタイ[OP12][OP11][OP2C:A]！[N]\
おちついて！！[OP12][OP15][OP10][OP15][OP14:20]ごめんなさい‥‥[OP12]でも[N]\
みんな[N]\
いないの‥‥[OP10]みんな[N]\
どこかへ[N]\
いっちゃったの‥‥[OP12][OP11]あらされた[N]\
ようすはないし[OP11]まるで[N]\
ついさっきまで[N]\
人がいたみたい[JOB:1,F5][OP11]きっと[N]\
みんなぶじ[JOB:1,F3][OP11][OP12]げんきを[JOB:1,F9]！[OP11][JOB:1,E0][JOB:1,DE]が[N]\
ついてる[JOB:1,FB]！[OP12][OP15][OP10][OP15]‥‥[OP2D:F9][OP10][N]\
‥‥ありがと‥う‥‥[OP14:20][OP15][OP47:11,6B,0][OP4A:6,1,A1][JOB:1,74][OP47:11,6B,40]|

poolstring_0D9950 |おれは[N]\
キャプテン[OP2C:9]！[OP10][OP12]‥‥とはいっても[N]\
いまじゃ船もなくして[OP10]おかにあがった[N]\
カッパみたいなもんさ！[OP12][OP11][OP17][OP18]カッパか[FE]はっ！[OP11][OP18]なかまに[FE]ならないか[OP17][OP19][SW0:FF]|

poolstring_0D99A2 |[SW0:FF]|

poolstring_0D99A4 |[OP15][OP10][OP15]陸の上じゃ[N]\
ひとにしたがっておくほうが[OP10]りこうだろうな[N]\
オーケー[S:73,DA][OP12][OP15][JOB:1,97][OP29:43,E][S:46,3][OP2A:A0][OP3B:1,88][OP3B:15,81][OP47:11,6E,40]|

poolstring_0D99E3 |[OP11]キャプテン[OP2C:9]を[JOB:1,FE][OP12][OP10]おれが[N]\
その[OP2C:9]だ！[OP10]おまえこそ[N]\
だれだ？[OP12][OP15][OP11][OP15][JOB:0,45][OP12][OP15][OP10][OP13:B][OP2C:0]は[OP10][OP2C:9]に[N]\
じじょうをせつめいした[OP12][OP15][OP11]‥‥というわけな[JOB:1,F6][OP11][OP17][OP18]なかまにさそう[OP11][OP18][OP2D:ED]を[FE]ゆずってもらう[OP17][OP19][SW0:FF]|

poolstring_0D9A4E |[SW2:33]|

poolstring_0D9A50 |[OP10]そういわれても[N]\
ただじゃゆずれないぜ[OP10]15000金って[N]\
ところだな[OP12][OP15][OP11][OP15][OP17][OP18]はらえない[OP11][OP18]はらう[OP17][OP19][SW0:FF]|

poolstring_0D9A87 |[SW0:FF]|

poolstring_0D9A89 |[OP15][OP1F:D7,98][OP1F:D8,3A][EVT:23][OP28:3F,0][SW1:C9]|

poolstring_0D9A97 |[OP1F:B7,ED][EVT:4]|

poolstring_0D9A9C |[OP3A:34,1][SW2:30]|

poolstring_0D9AA1 |[S:19,ED][SW2:31]|

poolstring_0D9AA6 |[SW2:30]|

poolstring_0D9AA8 |[OP10]この[OP2D:ED][N]\
てにいれたはいいが[OP10][S:73,DE][S:73,DD][OP10][S:73,DC][S:73,DB]つけるな[OP10]オーケー[S:73,DA][OP12][OP15][OP11][OP15][JOB:1,97][OP1F:B7,ED][EVT:4][OP49:99,CE]|

poolstring_0D9AE0 |あなたは[N]\
いままでそうとう悪いことを[OP10]してきましたね[OP10]あなたのような人に[N]\
てをかしてくれるものは[OP10]ないでしょう[OP10][OP12]ただ[N]\
死の神ならば[N]\
なにがしかのだいしょうを[OP10]はらえば[N]\
てをかしてくれるかもしれません[OP10][OP12][S:73,BF]のすみか[OP2D:D2]の[OP10]さらに[N]\
地下ふかくに[N]\
デスのすむ[N]\
めいふが[OP10]あるといわれています[OP10][OP12][S:73,BF]と[N]\
はなしをつけ[OP10]さらに[N]\
デスと[N]\
うまくとりひきができれば‥‥‥[OP10][OP12]なかなか[N]\
むずかしいでしょうね[OP3B:B4,82][OP3B:16,84]|

poolstring_0D9BB3 |[OP3A:31,1][SW1:6E]|

poolstring_0D9BB8 |[OP29:52,F]|

poolstring_0D9BBB |こんなにとおくまできたのは[N]\
はじめて[OP10]‥‥むらに[N]\
かえりたいな[OP12][OP11][OP17][OP18]だれか[FE]ほかのひとにたのめば[OP11][OP18]いっしょにいこう！[OP17][OP19][SW0:FF]|

poolstring_0D9BFB |[SW0:FF]|

poolstring_0D9BFD |[OP15][OP10][OP15][OP2D:F9]！[OP10]ちょっとさびしかったの[N]\
うれしいな[OP10]私のむらは[N]\
[OP2D:CE]にあるの！[OP12][OP15][OP49:9C,E1]|

poolstring_0D9C29 |私[N]\
[OP2D:F2]の[OP2C:A][OP10][OP3A:AB,2][SW2:36]|

poolstring_0D9C37 |いなくなった[N]\
おじいちゃんと[N]\
むらのひとを[OP10]さがしているの[OP10][OP12]私がむらからはなれているあいだに[N]\
いなくなって‥どこにいっちゃったのかな‥‥[OP12][OP11][OP17][OP18]なんじゃ[FE]この子は？[FE]迷子か！[OP11][OP18]いっしょにさがそう！[OP17][OP19][SW0:FF]|

poolstring_0D9CA3 |[SW0:FF]|

poolstring_0D9CA5 |[OP15][OP10][OP15][OP2D:F9]！[OP10]‥‥でも[N]\
どこをさがしたらいいかも[OP10]ぜんぜんわからないの[OP12][OP11]だいじょうぶ[JOB:1,F3]！きっと[N]\
みつかる[JOB:1,FC][OP12][OP15][JOB:1,97][OP47:11,6F,40][OP29:44,E][OP3B:1C,82][OP3B:2,8C][OP3B:C,81][OP3B:D,81][OP2A:A0][S:46,4]|

poolstring_0D9CFC |おおー[OP12][N]\
しんじられぬー[OP10][OP12]こうなったら[N]\
サルーインさまに[N]\
きゅうしゅうされ[OP10]すこしでも[N]\
サルーインさまに[N]\
エネルギーを[OP10]あたえるのだー[OP12][OP15][OP4A:8,1,68][OP4A:9,1,68][OP4A:A,1,68][OP4A:20,2,E8][SW0:40]|

poolstring_0D9D54 |ギ[ENT8:F][SW1:47]|

poolstring_0D9D59 |[OP11]ヂ[S:47,11]ヅ[S:47,11]デ[40]|

poolstring_0D9D64 |[OP15][OP10][OP15][OP2D:FB]は[N]\
[OP2D:BB]城の[OP2D:D9]の中にいるぞ[OP29:74,7]|

poolstring_0D9D7C |あなたこそは[N]\
世界をすくう[N]\
そしつあり！[N]\
と[OP10]みました！！[OP10]あなたならば[N]\
ミルザのあゆんだ道を[N]\
たどれるかもしれません[OP10][OP12]かれは[N]\
[OP2D:CE]にある[N]\
たいようのさいだん[OP10]から[N]\
神々のよういした[N]\
さいごのしれんに[OP10]ちょうせんするために[N]\
旅だって[OP10]みごとに[N]\
そのしれんをくぐりぬけたのです！！！[OP3B:B4,84]|

poolstring_0D9E12 |[ENTF:B][OP3B:28,81]おまえ[JOB:1,DE]を生かしてかえしちゃ[OP10][OP2D:D7]軍が[N]\
いないあいだに[N]\
[OP2D:BC]を[OP10]おそう[N]\
けいかくが[N]\
だいなしだ！[OP10][OP12]悪いが[N]\
死んでもらうぜ！[OP47:11,6B,40][OP47:11,6C,40]|

poolstring_0D9E63 |[OP3A:1C,8][SW2:3D]|

poolstring_0D9E68 |‥‥[OP2C:0]‥‥[OP10]いっしょにいく？[JOB:2,F][JOB:1,97][OP49:9F,B]|

poolstring_0D9E80 |私は[N]\
[OP2C:B]‥‥[OP12][OP11][OP17][OP18]気どった女だな[FE]ほっとこう[OP11][OP18]おおー[FE]びじんじゃん[FE]ぜひなかまにせねば[OP17][OP19][SW0:FF]|

poolstring_0D9EB5 |[SW0:FF]|

poolstring_0D9EB7 |[OP15][OP10][OP15]人といるのは[N]\
あまりすきじゃないの‥‥[OP12][OP11][OP17][OP18]そうか‥‥[FE]ざんねん[OP11][OP18]そんなの[FE]かんけいないって[OP17][OP19][SW0:FF]|

poolstring_0D9EEF |[SW0:FF]|

poolstring_0D9EF1 |[OP15][OP10][OP15][JOB:1,97]‥‥わかったわ[N]\
いっしょにいきましょう[OP12][OP15][OP29:45,E][S:46,5][OP2A:A0][OP3B:1,81][OP3B:F,85][OP47:11,70,40]|

poolstring_0D9F1E |[OP28:9A,EE][ENT7:C2][OP28:9A,EE][SW0:FF]|

poolstring_0D9F28 |[OP47:12,8A,2][OP1F:0,6][EVT:21][OP47:11,6B,0][OP4A:6,2,11][OP20:4A,20][SW3:E3]|

poolstring_0D9F3E |[SW0:0]|

poolstring_0D9F40 |[ENTF:1][OP29:9A,0][S:47,1C][OP2B:A0]おかえりになるのでしたら[OP10]わたくしは[N]\
これで‥‥[OP12][OP15][ENT7:C2]|

poolstring_0D9F66 |[OP28:65,9][SW0:FF]|

poolstring_0D9F6B |こうなったら[N]\
ジュエルビーストをめざめさせ[OP10]てっていてきに[N]\
あばれさせるか‥‥[OP10][OP12][OP29:65,A][OP3B:4,81]|

poolstring_0D9F9A |[OP30:73][OP10][OP13:C]おとまりに[N]\
なりますか？[OP12][OP15][OP11][OP17][OP18]やめておく[OP11][OP18]とまる[OP17][OP19][SW0:FF]|

poolstring_0D9FBE |[SW0:FF]|

poolstring_0D9FC0 |[OP15][OP10][OP15][OP4A:20,6,4B][OP23][OP46][OP15][OP41:0,40]ギ[RST]|

poolstring_0D9FCF |[ENTF:1][SW2:21]|

poolstring_0D9FD3 |[OP28:84,0][SW0:FF]|

poolstring_0D9FD8 |[OP3A:28,1][SW0:FF]|

poolstring_0D9FDD |[OP28:54,4][SW0:FF]|

poolstring_0D9FE2 |[OP29:84,2][OP29:8B,0]なに！[N]\
海賊が[OP2D:BC]に[N]\
おそってくるだと！[OP10]よし！[N]\
すぐにたいさくを[N]\
たてよう！[OP10]ごくろうだった！[40][OP4B]|

poolstring_0DA01C |[OP11][OP17][OP18]いっしょに[S:73,D9][OP11][OP18]かんけいないな[OP17][OP19][SW0:FF]|

poolstring_0DA034 |[SW2:43]|

poolstring_0DA036 |[OP15][OP10][OP15]旅はみちずれってね！[N]\
なかまはおおいほうがいいさ[OP12][OP15][JOB:1,97][OP29:46,E][OP3B:1D,82][OP29:63,F][OP3B:2,8E][OP3B:3,83][OP3B:5,8A][OP3B:6,83][OP3B:7,81][OP3B:A,85][OP3B:B,89][OP3B:C,81][OP3B:D,85][OP3B:E,89][OP2A:A0][S:46,6][OP47:11,71,40]|

poolstring_0DA087 |あたしは[N]\
[OP2C:C][OP10][OP2D:CC]を旅しているんだよ[OP10][OP12][OP28:44,FF][SW2:42]|

poolstring_0DA0A2 |[OP3A:AB,2][SW2:42]|

poolstring_0DA0A7 |[OP11][OP17][OP18]ふーん[FE]そう[FE]きょうみないな[OP11][OP18]いっしょに[S:73,D9][OP11][OP18]むらに[FE]かえりたいから[FE]いっしょにいかせて[OP17][OP19][SW0:FF]|

poolstring_0DA0DD |[SW0:FF]|

poolstring_0DA0DF |[SW2:43]|

poolstring_0DA0E1 |[OP15][OP10][OP15]あんた[N]\
[OP2D:F2]だね！[OP10]いったい[N]\
なんでまた[N]\
こんなところに？[OP12][OP11]じつは[N]\
‥‥‥[OP14:20][OP11]‥‥‥[OP14:20]というわけなんです[OP12][OP15][OP10][OP15]そうかい[N]\
いろいろあったんだねー[OP10]いいよ[N]\
いっしょにいこう！[OP10][OP12][SW2:43]|

poolstring_0DA141 |[OP47:10,9,51][OP47:10,A,8][OP3B:1,82][OP3B:11,88][SW1:73]|

poolstring_0DA151 |[OP30:73][OP10][OP13:C]こびとには[N]\
ものはうらんぞ！|

poolstring_0DA164 |[EVT:B][40][OP4B]|

poolstring_0DA168 |大したじしんだねー[OP10]それじゃ[N]\
いっしょに旅して[OP10]その力が[N]\
ほんものか[N]\
たしかめさせてもらおうか？[OP12][OP11][OP17][OP18]やっぱり[FE]えんりょする[OP11][OP18]ああ[FE]いいよ[OP3C][OP19][SW0:FF]|

poolstring_0DA1B6 |[SW0:FF]|

poolstring_0DA1B8 |[OP15][OP10][OP15][OP49:A2,89]|

poolstring_0DA1BE |[OP2D:C7]からきた[N]\
シフっていうんだ[N]\
よろしくな[OP12]このあたりには[N]\
しんらいして[N]\
力をかせる[OP10]ほねのある戦士は[N]\
いないみたいだねー[OP12][OP11][OP17][OP18]てめえが[FE]つよすぎるんだよ[FE]大女め！[OP11][OP18]めのまえに[FE]いるぞ！[OP3C][OP19][SW0:FF]|

poolstring_0DA226 |[SW0:FF]|

poolstring_0DA228 |[OP15][OP10][OP15][OP28:40,E][SW2:48]|

poolstring_0DA230 |[OP28:41,E][SW2:48]|

poolstring_0DA235 |[OP28:42,E][SW2:48]|

poolstring_0DA23A |[OP28:43,E][SW2:48]|

poolstring_0DA23F |たのもしいねー[OP12][N]\
気にいったよ！[OP10]いっしょに[N]\
旅しないかい？[OP12][OP11][OP17][OP18]やっぱり[FE]やめとく[OP11][OP18]いいよ！[OP3C][OP19][SW0:FF]|

poolstring_0DA276 |[SW0:FF]|

poolstring_0DA278 |[OP15][OP10][OP15]女どうし[N]\
よろしくな！[OP12][OP15][JOB:1,97][OP47:11,72,40][OP29:47,E][OP3B:1D,88][OP3B:2,81][OP3B:9,88][OP2A:A0][S:46,7]|

poolstring_0DA2A1 |[OP29:3F,1][OP11]さいごの戦いだ！[N]\
じゅんびはこれでいいだろうか？[OP17][OP18]だめ！[OP11][OP18]オーケー[FE]やってやるぜ！[OP17][OP19][SW2:AF]|

poolstring_0DA2D5 |[SW2:AF]|

poolstring_0DA2D7 |[OP29:3F,0][OP29:3D,2][OP1F:F6,29]|

poolstring_0DA2E0 |[OP29:3F,2][OP3A:31,1][SW0:FF]|

poolstring_0DA2E8 |[OP29:83,F]|

poolstring_0DA2EB |[OP28:B3,0][SW2:4D]|

poolstring_0DA2F0 |[OP11][OP2D:FB]と戦うために[N]\
もっとつよい力が[OP11]ひつような[JOB:1,F6][N]\
てをかして[JOB:1,F7]！[OP12][OP15][OP10][OP15]この世界は[N]\
神々の戦いのすえに[OP10]いちどは死んだ‥‥[OP10][OP12]われわれは[N]\
なんとか生きのびたが[OP10]くるしい日々のれんぞくだった‥‥‥[OP10][OP12]もう神々の[N]\
かってな戦いに[OP10]かかわりあいには[N]\
なりたくないのだ[OP12][OP11][JOB:1,E0]たちに[N]\
だまって死ねという[JOB:1,F8]！[OP11]戦っているのは[N]\
神々[JOB:1,E9]なくて[OP11]にんげんな[JOB:1,F6]！[N]\
生きるための戦いな[JOB:1,F6]！[OP12][OP15][OP10][OP15]‥‥‥[OP12]りっぱな[N]\
せりふだな[OP10]なかなか[N]\
いえるものではない‥‥‥[OP10][OP12]ここには[N]\
ふるい神々がきたえたアイテムが[OP10]いくつかある[N]\
すきなものを[N]\
かっていくがいい[OP29:B3,1]|

poolstring_0DA420 |[EVT:16][OP3B:E,82]かえりは[N]\
たきを[N]\
すべっていくとはやいぞ！[OP10]サルーインは[N]\
このさんみゃくの[N]\
南のはしに[OP10]いるはずだ！|

poolstring_0DA458 |[OP11]さびしいむら[JOB:1,F5]|

poolstring_0DA462 |[OP47:10,15,C8][OP47:10,16,6][OP47:10,17,41][OP47:10,18,25][ENT6:C8][EVT:16][40][OP4B]|

poolstring_0DA478 |まちのすみっこに[N]\
うさんくさいれんちゅうを[OP10]みかけるなー|

poolstring_0DA494 |[OP28:59,0][SW3:7F]|

poolstring_0DA499 |[OP3A:29,8][SW2:52]|

poolstring_0DA49E |おれたちが[N]\
[OP2D:F4]の娘を[N]\
さらったって！？[OP10]たしかに[N]\
やつには[N]\
このまちの[N]\
ほんとうの[OP10]しはいしゃが[N]\
だれなのかを[N]\
おしえてやらなきゃ[OP10]いかんとは[N]\
おもっているが‥‥[OP10][OP12]娘なんか[N]\
さらってねえぜ！[OP10][OP12]‥‥だいいち[N]\
あいつに娘なんかいたか？|

poolstring_0DA517 |このまちの[N]\
ほんとうの[N]\
しはいしゃは[OP10]おれたち[N]\
[S:73,EB]ギルドだ！|

poolstring_0DA537 |このまちは[N]\
[OP2D:B4][OP10]いぜんは[N]\
[OP2D:CA]の首都だったんだ|

poolstring_0DA551 |みんな[N]\
はでなせいかつをもとめて[OP10][OP2D:B3]へ[N]\
うつりすんでいくんだ[OP10]とくに[N]\
わかいれんちゅうがね|

poolstring_0DA57F |[OP28:57,0][SW2:58]|

poolstring_0DA584 |[S:73,C0]のまつりが[N]\
たえてから[N]\
ひさしい‥‥[OP10][S:73,C0]さまも[N]\
さぞや[N]\
おいかりだろう‥‥|

poolstring_0DA5AE |マラル湖は世界一大きい湖だ[OP10]そこには[N]\
[S:73,C0]さまが[N]\
すんでいらっしゃるのだ[OP3B:7,84]|

poolstring_0DA5DC |[S:73,CA]さまは[N]\
このまちのたいしゅ[OP10]かつては王宮であった[N]\
セケト宮殿に[OP10]すんでいらっしゃる|

poolstring_0DA60C |[S:73,CA]さまが[N]\
[S:73,C0]のまつりを[OP10]よみがえらせたぞ！[OP10]わかい娘を[N]\
いけにえに[N]\
ささげるのだー！|

poolstring_0DA63B |[OP2D:CB]の[N]\
いちばん南[OP10][OP2D:C7]のちかくに[N]\
[OP2D:F6]さまの[OP10][OP2D:B7]のまちがあります[OP3B:9,82]|

poolstring_0DA661 |キャプテン[OP2C:9]という[N]\
きゃいぞくぎゃ[OP10]このあたりで[N]\
なんぱして[N]\
しばらくこの島にいたよそのうち[N]\
船で[N]\
[OP2D:B8]へ[N]\
いってしまった|

poolstring_0DA6A1 |[OP28:8D,0][SW2:1C]|

poolstring_0DA6A6 |私は[N]\
旅のぎんゆうしじん[OP10][OP2D:C9]から[N]\
旅してきました[OP10][OP2D:C9]は[N]\
きけんなところですが[OP10]チャンスも[N]\
おおいところですよ[OP10][OP12]あなた[OP28:A0,1]がたも[N]\
いちど[N]\
いってみては？[OP3B:3,81][OP3B:5,8A][OP3B:6,81]|

poolstring_0DA701 |このまちは[N]\
[OP2D:CC]のしゅっぱつてん！[OP10]南へいけば[N]\
[OP2D:C8]に[N]\
たどりつきます[OP3B:2,84][OP3B:A,84][OP3B:B,89]|

poolstring_0DA72E |[OP28:43,59][SW2:5E]|

poolstring_0DA733 |このあいだ[N]\
かいぞくのおじさんにあったよ！[OP10]みなみへ[N]\
いくっていってた|

poolstring_0DA756 |ねえねえ[N]\
かいぞく？[N]\
かいぞく？|

poolstring_0DA766 |[ENTF:F1][JOB:1,94][ENT6:5A][OP3B:2,88][OP3B:E,88]|

poolstring_0DA773 |[ENTF:F1][JOB:1,94][ENT6:5C][OP49:A7,6D]|

poolstring_0DA77D |[OP15][OP10][OP15][OP29:81,2]かえりは[N]\
うらのちかみちをつかっていいぞ！[OP3B:2,88][OP3B:D,82][OP47:11,6C,40][OP47:11,6D,40][ENTF:A]|

poolstring_0DA7A8 |‥‥あんた[N]\
女じゃないね！[OP12][OP15][EVT:1E][OP3B:2A,B][OP28:41,FF][SW0:FF]|

poolstring_0DA7C2 |なんだ[N]\
[OP2C:0]だったの！|

poolstring_0DA7CD |[ENTF:F1][JOB:2,E4][ENT6:6E][OP3B:3,82][OP3B:6,82][OP28:41,FF][EVT:B][OP28:41,FF][SW0:FF]|

poolstring_0DA7E4 |[SW1:94]|

poolstring_0DA7E6 |[ENTF:F1][JOB:2,E4][ENT6:70][OP49:A7,D4]|

poolstring_0DA7F0 |[ENT6:8E][40][OP4B]|

poolstring_0DA7F4 |[OP2D:CF]には[N]\
巨大な鳥がすんでいるのだ[OP10][OP12]そのはねを[N]\
もってかえってきた[OP10]ゆうしゃが[N]\
いままでに二人いる[OP10][OP12]せんせんだいの国王カール一世と[OP10]げんざいの皇太子[OP2C:17][OP2D:F8]だ！[OP3B:2B,88]|

poolstring_0DA855 |[OP15][OP4A:20,2,15][SW0:40]|

poolstring_0DA85C |ギ[ENT5:F][SW1:F]|

poolstring_0DA861 |ョ[ENT8:FF]|

poolstring_0DA864 |一人旅ですか？|

poolstring_0DA86E |[OP28:67,FF][SW0:FF]|

poolstring_0DA873 |[OP14:30][OP29:65,0][ENT8:6A][OP4A:A,1,30][OP4A:20,3,5]ラ[SW0:F]|

poolstring_0DA885 |[SW1:47]|

poolstring_0DA887 |[OP12]あ[SW1:14]|

poolstring_0DA88B |[OP30:61]くを[N]\
助けてくれた[N]\
あの人は[OP10]いま[N]\
なにをしてるの？[OP14:60][OP11]‥‥[OP14:60]あの人はね‥‥[OP14:60]星になったのよ[OP14:60][OP15][OP10][OP15][OP47:11,6F,0][OP4A:A,1,10][JOB:1,74][OP14:20]ふーん[N]\
星になったのか‥‥‥[OP14:60]いいなあー[OP14:60][ENTF:F1][OP15]|

poolstring_0DA8EF |[OP28:80,3F][SW0:FF]|

poolstring_0DA8F4 |[OP28:94,C][SW0:FF]|

poolstring_0DA8F9 |[OP14:30][OP29:94,0][ENT8:6B][OP4A:6,1,40][OP4A:20,3,5]ラ[SW0:F]|

poolstring_0DA90B |[SW1:47]|

poolstring_0DA90D |[OP12]あ[SW1:14]|

poolstring_0DA911 |[OP30:A1]え[N]\
パパ[OP10]あたしを[N]\
助けてくれた人が[OP10]サルーインを[N]\
たおしたそうね？[OP14:60][OP11]そうだよ[N]\
あんなやつだったが[OP11]すこしは[N]\
世の中のやくにたったわけだ[OP14:60][OP15][OP10][OP15][OP14:20]そんないいかたしていいの？[OP10]だって[N]\
世界をすくってくれたんでしょう[OP14:60][OP11]それも[N]\
もうすぎたことだ[OP11]せいじというのは[N]\
つねにつぎのことを[OP11]かんがえていなければ[N]\
いけないんだ[OP14:A0][ENTF:F1][OP15][OP10][OP15]|

poolstring_0DA9C2 |[OP3A:33,4][SW0:FF]|

poolstring_0DA9C7 |[OP28:9C,C][SW0:FF]|

poolstring_0DA9CC |[OP14:30][OP29:9B,B][OP29:9C,B][OP29:9E,B][ENT8:6C][OP47:12,8A,3][ENTF:F0][OP14:30]ゴホッ[N]\
ゴホッ‥‥[OP10][OP14:20][OP2C:1B][N]\
これからは[N]\
おまえが[N]\
[OP2D:D8]を[OP10]リードしていかなければならんぞ‥‥‥[OP10][OP14:60][OP2C:0]がいれば[OP10]私もあんしんできるのだが‥‥‥[OP14:60]ゴホッ[N]\
ゴホッ‥‥[OP14:20][OP11][OP14:20][OP2C:0]さまなら[OP11]きっとかえってらっしゃいますわ[OP14:60][OP15][OP10][OP15][OP4A:7,3,42][OP19][S:4A][ENT8:4][OP42:18][OP41:30,4A][OP20:6,5][OP42:18][OP41:E1,0][S:63,C][ENTF:1][OP14:20]あんなきやすめを[N]\
いっても‥‥[OP14:60][OP11]きやすめなどでは[N]\
ありません！[OP11][OP14:30][OP2C:0]さまは[N]\
かならずかえると[OP11]私に[N]\
やくそくしてくださいました[OP11]きっと[N]\
きっと‥‥かえって‥‥‥[OP14:A0][ENTF:F1][OP15][OP10][OP15]|

poolstring_0DAACF |[OP28:9F,C][SW0:FF]|

poolstring_0DAAD4 |[OP14:30][OP29:9D,0][OP29:9F,1][OP29:72,F][ENT8:6D][ENTF:F0][OP14:30][OP47:12,8A,0]やはり[N]\
もどってこなかったか‥‥[OP10][OP14:60]うんめいとはいえ[N]\
かこくだな‥‥[OP14:60][OP15][OP30:A8][OP10][OP13:C][OP14:20]私は[N]\
おなじことが[OP10]くりかえされるとは[OP10]おもいませんわ[OP10][OP14:60]きっと[N]\
なにかが[OP10]ミルザのときとは[OP10]ちがっているはずです[OP14:80][ENTF:F1][OP15]|

poolstring_0DAB56 |[OP3A:AA,2][SW0:FF]|

poolstring_0DAB5B |[OP14:30][ENT8:6E][ENTF:F0][OP47:12,8A,0][OP14:30]‥‥‥しかし[N]\
サルーインも[N]\
おろかよのー[OP10]こんな世界に[N]\
しゅうちゃくしておるから[OP10]みを[N]\
ほろぼすのだ‥‥‥[OP10][OP14:90]みずからの世界がなくては[N]\
生きてゆけぬとは[OP10]神というのも[N]\
ふじゆうなものだな[OP14:80][ENTF:F1][OP15]|

poolstring_0DABD0 |[S:19,3][SW0:FF]|

poolstring_0DABD5 |[OP14:30][ENT8:70][ENTF:F0][OP14:30][OP47:12,8A,0]おお[N]\
ニーサよ！[OP10]わざわいが[N]\
ふせがれたことに[N]\
かんしゃします[OP10][OP14:60]戦士たちに[N]\
やすらかなねむりを[N]\
あたえたまえー[OP14:80][ENTF:F1][OP15]|

poolstring_0DAC21 |[ENT8:7][ENTF:F1][OP15]|

poolstring_0DAC26 |[OP3A:AB,4][SW0:FF]|

poolstring_0DAC2B |[OP14:30][ENT8:6F][ENTF:F0][OP14:30][OP47:12,8A,0]サルーインは[N]\
さった‥‥‥[OP10]やはり[N]\
にんげんとともに[N]\
生きていくのが[OP10]われらの道なのか‥‥[OP14:80][ENTF:F1][OP15]|

poolstring_0DAC6B |[OP29:48,B][ENT8:62][ENTF:F0][OP47:12,8A,1][OP4A:20,3,5]ャ[SW0:40]|

poolstring_0DAC7D |ギ[OP10][ENTF:1][OP14:40][OP11][OP2C:0]‥‥[OP14:40][OP15][OP4A:6,5,2][OP21:1C][OP18][OP30:4A][OP20:3,5]ャ[SW0:40]|

poolstring_0DAC9A |ギ[ENTB:F][SW1:10]|

poolstring_0DAC9F |ここにいたのか‥‥[OP10]きょうは[N]\
冷える[N]\
体にさわるぞ[OP14:40][OP15][OP14:40][OP10]また[N]\
[OP2C:0]のことを[OP10]おもいだしていたのか[OP14:40][OP11]あのこが[N]\
生きているとみみにしてから[OP11]世界中を[N]\
さがしてあるいたのに[OP11]いつもすれちがいで‥‥[OP11][OP14:60]こうやって殿下のもとで[N]\
まっていれば[N]\
かならずあえると‥‥[OP11][OP14:40]あのこは[N]\
イスマスにもどり[N]\
そして‥‥[OP11][OP14:40]私には[N]\
あうべき人も[N]\
もどるべきばしょも[OP11]なくなってしまいました‥‥[OP14:40][OP15][OP10][OP15][OP14:40]どこへもいくひつようなどない[N]\
さあ[N]\
中へ[OP14:40][OP11]はい‥‥[OP14:10]殿下‥‥[OP11][OP14:20][OP15][OP10][OP15][OP47:11,6B,0][OP47:11,6C,0][OP4A:6,1,20][OP4A:7,1,20][OP4A:20,3,5]リ[SW0:F]|

poolstring_0DADB0 |[SW1:47]|

poolstring_0DADB2 |[OP11]ゾ[SW0:47]|

poolstring_0DADB6 |[OP11]ダ[SW0:4A]|

poolstring_0DADBA |[ENT6:1][OP10][OP4A:7,1,10][OP4A:20,3,5]ヨ[SW0:F]|

poolstring_0DADC8 |[SW1:11]|

poolstring_0DADCA |殿下！[N]\
雪が‥‥[OP14:20][OP10]どうりで[N]\
冷えるはずだ[N]\
ことしは[N]\
はやいな‥‥[OP10][OP14:40]どうした？[N]\
ふるえているのか？[OP14:40][OP15][OP11][OP15]‥‥いいえ‥‥[OP11][OP14:20]この雪は[N]\
エロールの[N]\
おくりもの‥‥[OP11][OP14:40]とても‥‥すばらしい‥‥[OP14:40][ENTF:F1][OP15][S:70]|

poolstring_0DAE3A |[OP29:7E,0][ENT8:63][OP4A:A,1,0][OP4A:B,1,0][OP4A:C,1,0][OP4A:D,1,0][ENTF:F0][OP14:20][OP30:3A][OP13:C]おれは[N]\
[OP2C:0]だ[OP10]サルーイン[N]\
かくご！[OP10][OP14:40]ワーーー[OP14:20][OP15][OP47:11,6F,0][OP47:11,70,0][OP47:11,71,0][OP47:11,72,0][OP4A:6,1,40][OP4A:9,1,40][OP4A:A,2,2F][OP2F:4A][ENTB:2][OP2F:2F][OP4A:C,2,2F][OP2F:4A][ENTD:2][OP2F:2F][OP4A:20,4,5]ャャ[SW0:40]|

poolstring_0DAEA7 |ギ[OP20:F,1][OP4A:20,7,5]ぎぎ[OP49:2F,21][SW0:40]|

poolstring_0DAEB6 |ギ[S:F][SW1:47]|

poolstring_0DAEBB |[OP12]あ[SW1:11]|

poolstring_0DAEBF |‥‥‥北エスタミルの[N]\
お金もちの[N]\
ぼっちゃんだよ[OP11]こんないいはなしは[N]\
めったにないよ[OP11][OP14:40][OP10]やめとくれよ[N]\
母ちゃん[OP10]あたいは[N]\
そんなきはない‥‥[OP14:60][OP15][OP11][OP15]ねえ[N]\
ファラ[N]\
あんたのきもちも[N]\
よくわかるよ[OP11][OP14:40]でもね[N]\
いくらまっても[N]\
[OP2C:0]は[OP11]かえってきやしないよ[OP14:60][N]\
もう死んじ‥‥[OP10]そんなことないよ！[OP10][OP14:20][OP2C:0]は[N]\
かならずもどってくるよ[OP10][OP14:40]きれいな指輪でも[N]\
もって[N]\
いつもみたいに‥‥[OP14:60][ENTF:F1][OP15][OP11][OP15][OP14:40][S:70]|

poolstring_0DAF8F |[OP29:74,F][ENT8:64][OP47:11,6B,40][OP47:11,6C,40][OP47:11,6D,40][OP47:11,6E,40][OP47:11,6F,40][OP47:11,70,40][OP47:11,71,40][OP47:11,72,40][JOB:3,73][OP4A:20,3,5]ラ[SW0:F]|

poolstring_0DAFBE |[SW1:14]|

poolstring_0DAFC0 |[S:11,F7]‥そらは[N]\
くろくおおわれ[OP14:40][N]\
やがて[N]\
やみになった[N]\
[OP14:40]‥‥だが[N]\
そのやみは[OP14:40][N]\
かがやく[N]\
たいように[OP14:40][OP11]ふりはらわれた[OP11][OP14:40]‥‥おお[OP14:40][N]\
おおしき[OP32][OP11]と人の[N]\
ゆうしゃは[OP11][OP14:40]こおして[N]\
おそるべき[N]\
サルーインに[OP14:40][N]\
うちかったー[OP14:40][OP15][OP30:75][OP10][OP13:C]あんた[N]\
よく[N]\
そんな[OP10]みてきたような[OP10]うたが[N]\
つくれるねー[OP10][OP14:60][OP15][OP11]ははは[OP14:20][N]\
みなさん[N]\
そうおっしゃいますなー[OP14:60][OP15][OP14:40][OP4A:14,2,40][OP10][OP4A:20,3,5]リ[SW0:F]|

poolstring_0DB088 |[SW1:F7]|

poolstring_0DB08A |‥‥[OP14:60][OP2C:0]よ[N]\
ほんとうにみていたよ[OP11][OP14:60]きみの[N]\
すばらしい[N]\
戦いを！！[OP14:60][ENTF:F1][OP15][OP11][OP15][OP14:80][S:70]|

poolstring_0DB0BA |[OP29:78,F][ENT8:65][ENTF:F0][OP14:60][OP47:12,8A,2][OP11]‥‥サンゴ海の海賊も[N]\
すっかりおちめだな‥‥[OP14:60]なんで[N]\
こんなことになっちまったんだ？‥‥[OP14:60][OP15][OP30:79][OP10][OP13:C][OP2C:0]を[OP10]いや[N]\
[OP2C:0]さんを[OP10]おいだしてからだぜ‥‥‥[OP10][OP14:60][OP15][OP11]おいらも[N]\
足をあらうかなー[OP14:60][OP15][OP10][OP13:C]おい[N]\
じょうだんだろう[N]\
おまえまで‥‥‥[OP14:60][OP15][OP30:7B][OP13:C]おいらは[N]\
のこるぜ！[OP10][OP14:60]じゆうな[N]\
海賊いがいに[OP10]おれは生きかたを[OP10]しらねーんでな！[OP10][OP14:60][OP15][OP14:60][OP11]‥‥それにしても[N]\
リーダーが[N]\
ひつようだぜ[OP11][OP14:60]キャプテン[OP2C:0]みたいな[OP11]つよいリーダーが‥‥‥[OP14:60][OP15][OP4A:20,4,5][OP1C:EF,0,40]ギ[OP1C:F,1,F]ョ[OP14:80][S:70]|

poolstring_0DB1C5 |[OP29:79,0][ENT8:66][ENTF:F0][OP4A:20,5,5]ャ[OP1F:EF,0][S:63,30][ENTF:1][ENTF:F1][ENT8:71][ENTF:F0][OP14:40][OP11][OP2C:0]よ‥‥[OP11][OP14:40]もっと[N]\
しとやかに[N]\
そだてておればなー[OP11][OP14:40]それにしても[N]\
なぜ[N]\
[OP2C:0]を！[OP11][OP14:40]まだ[N]\
こどもなのに‥‥‥[OP11][OP14:40]ニーサよ[N]\
エロールよ[OP11][OP14:40]まごを[N]\
つれていかないでください‥‥[OP11][OP14:40]かわりに[N]\
この[N]\
おいぼれの[N]\
命を[N]\
ささげます[OP11][OP14:40][OP2C:0]を[N]\
このむらに‥‥‥[OP14:60][OP15][OP14:60]‥‥[OP2C:0]が[OP14:40][N]\
かえってくる！[OP14:60][ENTF:F1][OP15][OP11][OP15][OP14:80][S:70]|

poolstring_0DB287 |[OP29:92,0][OP29:96,0][OP29:98,0][OP29:99,0][OP29:86,2][ENT8:67][ENTF:F0][OP14:40][OP11][OP2C:0]‥‥‥[OP14:40]私の娘！！‥‥‥[OP11][OP14:40][OP15][OP14:20][OP4A:8,1,41][OP4A:20,4,5][OP41:E2,0][ENTF:1][OP14:40]皇帝の娘とはいえ[OP11]なぜ[N]\
おまえだけが[N]\
これほど[N]\
うんめいに[OP11]もてあそばれねば[N]\
ならんのだ！[OP14:C0][OP15][OP14:20][OP47:11,6D,0][OP4A:8,2,10][OP32][OP4A:20,4,5][OP32]ヨ[SW0:F]|

poolstring_0DB309 |[SW1:14]|

poolstring_0DB30B |[S:11,8E]まえが[N]\
サルーインとの戦いに[N]\
いくのを[OP11]知ったときに[N]\
とめるべきであった‥‥‥[OP11][OP14:80]おまえを[N]\
えいえんに[N]\
うしなうことになるとは‥‥‥[OP14:60][OP15][OP14:20][OP47:11,6D,0][OP4A:8,1,22][OP4A:20,4,5][OP22:E1][SW0:F]|

poolstring_0DB368 |[SW1:14]|

poolstring_0DB36A |[S:11,F7]‥‥[OP14:20]雪？‥‥[OP11][OP14:20]メルビルに[N]\
雪がふるとは‥‥[OP11][OP14:30]なにか[N]\
よくないことのおきる[N]\
まえぶれか‥‥‥[OP11][OP14:50]これいじょう悪いことが[N]\
おきるはずもないが‥‥‥[OP14:60][ENTF:F1][OP15][OP11][OP15][OP14:60][S:70]|

poolstring_0DB3C9 |[OP29:65,0][ENT8:72][OP4A:20,5,5]ャ[K:EF][SW0:40]|

poolstring_0DB3D7 |ギ[OP30:F][SW1:F]|

poolstring_0DB3DC |ョ[ENT8:68][ENTF:F0][OP14:40][OP30:84][OP10][OP13:C]‥‥‥いい[N]\
おどりこだったよなー[OP14:60][OP15][OP30:B4][OP13:C]けっこう[N]\
いい[N]\
おどりこだったよ[OP14:60][OP15][OP30:84][OP13:C]すごく[N]\
よくなかったか？[OP14:60][OP15][OP30:B4][OP13:C]‥‥うん[N]\
すごくよかった‥‥[OP14:60][OP15][OP30:84][OP13:C]‥‥ふー‥‥[OP14:40]もったいない[OP14:60][OP15][OP14:40][OP4A:11,2,20][S:4A][OP20:4,5]リ[SW0:0]|

poolstring_0DB45D |[ENTF:1][OP11]いまも[N]\
これからも[N]\
いいおどりこですよ！[OP14:60][ENTF:F1][OP15][OP14:70][S:70]|

poolstring_0DB47D |[OP13:B][OP22:4]ﾛｰｻﾞﾘｱ王国と[OP10][OP22:2]ﾊﾞﾌｧﾙ[OP2D:D7]のあいだにある[OP10][OP22:7]ｲｽﾏｽ城[ENTF:F0][OP14:40][OP47:17,1,1F][EVT:B][OP15][OP3B:2,88][OP3B:D,84][OP3B:E,8A][S:17,F][S:57,50][S:18][OP3B:E,2][OP3B:D,0][ENT8:1][ENTF:F0][OP14:40][ENT8:10][OP13:B][OP22:3]この城の主[OP2D:F7]とその妻マリア[ENTF:F0][OP14:40][ENT8:11][OP15][OP13:B][OP22:9]娘の[OP2C:E][ENTF:F0][OP14:40][ENT8:12][OP15][OP13:B][OP22:5]そして[N]\
弟の[OP2C:0][SW1:74]|

poolstring_0DB516 |[OP47:11,25,50][OP47:11,26,0][EVT:16][OP13:B][OP22:4]北ﾊﾞﾌｧﾙ大陸と[OP10][OP22:3]ﾕｰｴﾝ大陸のつなぎめに[OP10]世界一のだいとしｴｽﾀﾐﾙがある[ENTF:F0][OP14:40][OP47:17,1,17][EVT:B][OP15][OP3B:2,88][OP3B:3,82][OP3B:E,88][OP3B:D,84][S:17,F][S:57,50][S:18][OP47:18,D8,FF][OP47:18,DA,FF][ENT8:0][OP3B:E,8][OP3B:D,0][OP3B:6,82][OP13:B]この都は[N]\
陸上[N]\
海上のこうつうの[OP10][OP22:5]ようしょうとして[N]\
はってんし[OP10]世界中から[N]\
物と人が[N]\
あつまってくる[ENTF:F0][OP14:50][OP15][ENT8:2][OP13:B]だが[N]\
としとくゆうの悪も[N]\
はびこっている[OP10][OP10][OP22:3]ぼうりょく[N]\
はんざい[N]\
ひんこん‥‥‥[ENTF:F0][OP14:50][OP15][ENT8:3][OP13:B][OP22:4]そんな[N]\
かんきょうのなかで[OP10][OP22:3]ちからづよくいきる[N]\
わかものがいた[OP4A:20,2,E1][SW0:F]|

poolstring_0DB639 |[SW1:14]|

poolstring_0DB63B |[S:15][OP30:A3][OP13:C][OP2C:0][N]\
このはこはー？[OP12][OP15][OP11]ああ[N]\
もってこうぜ[OP12][OP15][OP10][OP4A:6,6,23][OP16][OP32][OP44][OP31:22][OP4A:20,1B,71]ヨバヨバヨバヨバヨバヨバヨバヨ[4C][OP10]ヨ1ヨ1ヨ1ヨ1[SW0:40]|

poolstring_0DB682 |ギ[OP2D:F][SW1:30]|

poolstring_0DB687 |[OP24][OP13:C]このつぼの[N]\
なかみはー？[OP12][OP15][OP11]いいか[N]\
[OP2C:13]もってけるものは[OP11]ぜーんぶ[N]\
いただいてくんだ！[OP12][OP15][OP10][OP1F:B7,EA][EVT:4][OP13:B][JOB:1,3][OP12][OP15][OP47:11,6C,0][OP4A:7,1,21][JOB:1,74][OP30:18][OP13:C]こらー[N]\
てめえらー[OP12][OP15][OP29:4D,E][OP2A:A0][S:46,D][JOB:2,E4][ENT8:2][OP4A:7,3,2][OP36][OP37][JOB:1,74][OP11]ああ[N]\
あぶなかったぜ[OP11][OP2C:13][N]\
ぐずぐずするなよ[OP12][OP10]ごめーん[OP12][OP47:11,6C,40]|

poolstring_0DB717 |[OP47:11,25,30][OP47:11,26,0][EVT:16][OP13:B][OP22:6]世界には[N]\
あちこちに[OP10][OP22:3]ざいほうがねむっている[N]\
ところがある[OP10][OP22:5]その一つ[N]\
ﾘｶﾞｳ島[ENTF:F0][OP14:40][OP47:17,1,10][EVT:B][OP15][OP3B:0,81][S:17,4][S:57,50][S:18][OP3B:16,82][OP29:49,A][OP29:4A,A][ENT8:4][OP13:B][OP22:6]このざいほうを[N]\
めざして[OP10][OP22:5]ﾘｶﾞｳ島へ旅する[OP10][OP22:6]ぼうけんしゃのいちだん[OP4A:20,2,E1][SW0:F]|

poolstring_0DB7AC |[SW1:14]|

poolstring_0DB7AE |[S:15][OP13:B][OP22:2]ﾛｰｻﾞﾘｱ生まれの戦士[OP10][OP22:8]ｶﾞﾗﾊﾄﾞ[OP14:50][OP15][OP13:B][N]\
ｴｽﾀﾐﾙ生まれの魔術士[OP10][OP22:8]ﾐﾘｱﾑ[OP14:50][OP15][OP13:B][OP22:6]そして[N]\
[OP2C:0][OP14:50][OP15][OP29:49,E][OP29:4A,E][OP2A:A0][S:46,9][OP2A:A0][S:46,A][OP3B:1F,86][OP47:10,15,5][OP47:10,16,8][OP47:10,17,2D][OP47:10,18,A][OP29:BF,3][ENT8:5][OP4A:20,4,1C][OP32][OP11][SW0:40]|

poolstring_0DB838 |ギ[ENTF:F][SW1:F]|

poolstring_0DB83D |き[OP4A:20,2,11][SW0:F]|

poolstring_0DB844 |[SW1:49]|

poolstring_0DB846 |け[OP4B]|

poolstring_0DB848 |[OP47:11,25,20][OP47:11,26,0][EVT:16][OP13:B][OP22:8]ｻﾝｺﾞ海[OP10][N]\
その名のとおり[N]\
うつくしいサンゴのらくえん[OP10][ENTF:F0][OP14:30][OP47:17,1,9][EVT:B][OP15][OP3B:1,84][OP3B:13,86][S:17,2][S:57,50][S:18][OP47:10,19,6][OP47:10,1A,8][OP47:10,1B,45][OP47:10,1C,34][ENT8:6][OP13:B][N]\
[N]\
だが[N]\
そこは海賊のらくえんでもある！[OP10][N]\
ここにも[N]\
えものをもとめる[N]\
海賊がいる[ENTF:F0][OP14:50][OP15][ENT8:7][OP13:B][OP22:5]レイディラック号の船長[OP10][OP22:4]キャプテン[OP2C:0]だ！！[JOB:1,74][OP14:30][OP15][OP11]やろうども！[N]\
いくぞ！！[OP14:40][OP15][OP29:4B,E][OP2A:A0][S:46,B][OP29:BF,4][ENT8:6]|

poolstring_0DB91A |[OP47:11,25,40][OP47:11,26,0][EVT:16][OP13:B][OP22:4]北ﾊﾞﾌｧﾙ大陸には[OP10][N]\
こうだいなかんそうちたいが[N]\
ひろがっている[ENTF:F0][OP14:40][OP15][OP3B:2,84][OP3B:C,81][S:17,E][S:57,50][S:18][OP47:17,1,1][EVT:B][ENT8:8][OP13:B]この[OP2D:CE]にはﾀﾗｰﾙ族という[OP22:6]人々が[N]\
すんでいる[ENTF:F0][OP14:50][OP15][OP47:10,D,9][OP47:10,E,8][OP47:10,F,1F][OP47:10,10,25][ENT8:9][OP13:B][N]\
族長ニザムのまご娘[OP2C:0]は[OP10][OP22:6]そろそろとしごろなのだが[OP10][OP22:6]まだまだ[N]\
あそびたりない[JOB:1,74][OP14:50][OP15][ENTF:91][ENTF:1][OP13:B][OP22:4]きょうも[N]\
うまで[N]\
むらをでていく[OP14:40][OP15][OP4A:20,2,22][SW0:F]|

poolstring_0DB9FA |[SW1:6]|

poolstring_0DB9FC |は|

poolstring_0DB9FD |[OP47:11,25,40][OP47:11,26,0][EVT:16][OP13:B][OP22:3]ﾊﾞﾌｧﾙ[OP2D:D7]の首都[OP10][OP22:6]ﾒﾙﾋﾞﾙの南に[OP10][N]\
[OP2D:BE]とよばれる[N]\
こうだいな森がある[ENTF:F0][OP14:50][OP15][OP3B:1,81][OP3B:F,85][S:17,0][S:57,50][S:18][OP3B:F,4][OP47:17,1,7][EVT:B][ENT8:36][OP13:B][N]\
[N]\
にんげんが[N]\
この森にはいろうとしても[OP10][N]\
[N]\
[N]\
いつのまにか[N]\
そとへ[N]\
でてしまうという[OP10][OP22:9]ふしぎな森[OP10]それゆえ[N]\
鳥や[N]\
けものの[N]\
らくえんになっている[ENTF:F0][OP14:70][OP15][ENT8:37][OP13:B][OP22:4]このおいた魔女のなは[N]\
オウル[OP10][OP22:3]森の魔女として[N]\
しられている[OP10][OP22:5]ひとびとは[N]\
この魔女が[OP10][N]\
森を[N]\
まもっているのだと[N]\
おもっている[ENTF:F0][OP14:70][OP15][OP4A:20,6,5][OP24]光[OP31:0][S:63,14][ENTF:1][OP13:B][N]\
[N]\
もうひとり[N]\
こちらには[N]\
わかい娘がいる[OP10][N]\
オウルに[N]\
おさないころから[N]\
そだてられてきた[OP10][OP22:4]そのなまえは[N]\
[OP2C:0][JOB:1,74][OP14:70][OP15][OP4A:9,1,F4][OP4A:A,1,F4][OP4A:20,2,E6][SW0:40]|

poolstring_0DBB63 |ギ[ENT6:F][SW1:47]|

poolstring_0DBB68 |[OP17][SW1:C8]|

poolstring_0DBB6B |[EVT:B][OP4A:20,2,E6][SW0:40]|

poolstring_0DBB73 |ギ[ENT6:F][SW1:47]|

poolstring_0DBB78 |[OP17][SW0:F2]|

poolstring_0DBB7B |[EVT:F][OP11]なーに？[OP11][OP12][OP15][OP47:17,1,C8][EVT:B][OP4A:20,2,E8][SW0:40]|

poolstring_0DBB91 |ギ[ENT8:F][SW1:47]|

poolstring_0DBB96 |[OP17][SW0:F2]|

poolstring_0DBB99 |[EVT:F][OP11]そう[N]\
オウルがよんでるのね[N]\
わかったわ[OP4A:9,1,F1][OP4A:A,1,F1]|

poolstring_0DBBB7 |[OP47:11,25,40][OP47:11,26,0][EVT:16][OP13:B][OP22:6]ﾆｭｰﾛｰﾄﾞ[OP10][N]\
[N]\
北ﾊﾞﾌｧﾙ大陸のほくたん[OP10][OP22:7][OP2D:B8]から[OP10][OP22:3]ﾕｰｴﾝ大陸の西のはし[OP10][N]\
[N]\
[OP2D:B2]までつづく[N]\
一本の道[ENTF:F0][OP14:50][OP15][OP3B:2,8E][OP3B:3,83][OP3B:5,8A][OP3B:6,83][OP3B:7,81][OP3B:A,85][OP3B:B,89][OP3B:C,81][OP3B:D,85][OP3B:E,88][S:17,D][S:57,38][S:18][S:17,E][S:57,38][S:18][S:17,F][S:57,38][S:18][S:17,9][S:57,38][S:18][S:17,8][S:57,38][S:18][OP47:18,D8,FF][OP47:18,DA,FF][ENT8:0][OP13:B][N]\
[N]\
この道を[N]\
おおくのひとびとがいききする[OP10][N]\
[N]\
[N]\
しょうにん[N]\
旅げいにん[N]\
軍隊‥[ENTF:F0][OP14:50][OP15][ENTF:F1][OP13:B][OP22:3][OP2C:0]と[N]\
そのいっこうも[OP10][N]\
この道を[N]\
旅しては[N]\
しょうばいをしたり[OP10][OP22:3]げいをひろうしたりして[N]\
くらしている[ENTF:F0][OP14:50][OP15][OP47:17,1,B][EVT:B][OP47:10,11,B][OP47:10,12,8][OP47:10,13,38][OP47:10,14,3A][OP29:4C,1][ENT8:B][OP13:B][N]\
おどり娘で[N]\
うらないしの[OP2C:0][OP10][OP22:5]かいけいがかりの[N]\
エルマン[OP10][OP22:7]うたいての[N]\
ナタリー[JOB:1,74][OP14:50][OP15][OP4A:6,1,21][OP4A:7,1,22][OP4A:20,2,E2][SW0:F]|

poolstring_0DBD3D |[SW1:47]|

poolstring_0DBD3F |[OP11]ゾ[S:47,11]ダ[S:4A][OP20:2,40][SW0:F]|

poolstring_0DBD4C |[SW1:F]|

poolstring_0DBD4E |け[OP4A:20,8,21][OP34][OP26][OP31:24][OP31:24][SW0:40]|

poolstring_0DBD5B |ギ[OP15][ENTF:1][OP13:B][OP22:5]かれらは[N]\
旅をつづけ‥‥[OP14:20][OP15][OP29:4C,E][OP2A:A0][S:46,C][ENT8:C][OP29:63,1][JOB:1,74][OP13:B][N]\
とうとう[N]\
[OP2D:B2]まで[N]\
たどりついた|

poolstring_0DBD96 |[OP10]サルーインは[N]\
イスマス城の下にいる[OP10][OP12]ここにあった[N]\
3つのぶきは[N]\
とったか？[OP10]よければ[N]\
おまえの世界へ[N]\
おくりかえすぞ[OP12][OP15][OP11][OP15][OP17][OP18]まだ[FE]だめ[OP11][OP18]おくりかえしてくれ！[OP17][OP19][SW0:FF]|

poolstring_0DBDF1 |[SW0:FF]|

poolstring_0DBDF3 |[OP29:74,8][OP3B:2,88][OP3B:E,82][OP2A:B7][OP2A:B7][ENT8:FF][OP15][SW1:94]|

poolstring_0DBE05 |[OP3B:3,88][OP3B:9,88][SW1:73]|

poolstring_0DBE0D |[OP11][OP2C:10]さんですね？[OP12][OP10]きみ[JOB:1,DE]は[N]\
私を助けにきたのかね？[OP10]かたじけない[OP10][OP12][OP49:5F,4E]|

poolstring_0DBE38 |[OP28:47,FF][SW2:8E]|

poolstring_0DBE3D |[OP2C:0]！[OP10]ガトが[N]\
さがしてたぜ|

poolstring_0DBE4B |[OP28:75,5][SW0:26]|

poolstring_0DBE50 |[OP28:75,4][SW0:25]|

poolstring_0DBE55 |[OP28:75,3][SW0:24]|

poolstring_0DBE5A |[OP28:75,2][SW0:23]|

poolstring_0DBE5F |[OP28:75,0][SW0:22]|

poolstring_0DBE64 |西の[OP2D:D9]には[N]\
[S:73,18]が[OP10]南の[OP2D:D9]には[N]\
悪魔がすみついた[OP10]たいじしてきてくれ[OP29:75,1][OP29:50,1][OP29:51,1]|

poolstring_0DBE96 |[OP3A:31,1][SW1:2F]|

poolstring_0DBE9B |[OP2A:75][OP29:50,2]|

poolstring_0DBEA0 |[OP3A:31,1][SW1:A0]|

poolstring_0DBEA5 |[OP2A:75][OP29:51,2][OP29:3F,1]|

poolstring_0DBEAD |[OP28:B1,0][SW0:27]|

poolstring_0DBEB2 |おもしろいこと[N]\
ないかなー|

poolstring_0DBEBF |[OP3B:20,81][JOB:0,A2]だ[OP10]きみは？[SW0:28]|

poolstring_0DBECD |[OP3A:20,1][SW2:87]|

poolstring_0DBED2 |さっきのひとだな[SW0:28]|

poolstring_0DBEDC |[OP3A:21,8][SW0:2B]|

poolstring_0DBEE1 |またあったね。[OP49:10,41]|

poolstring_0DBEEB |[OP28:75,55][SW0:38]|

poolstring_0DBEF0 |[OP2D:C8]に[N]\
もどらなければならないんだ[OP10]なんとかならないだろうか！？[OP12][OP11]しょうがないね[N]\
ついてきな！[OP12][OP15][OP10][OP15][OP3B:AC,88][OP47:11,71,40][OP49:8E,AD]|

poolstring_0DBF2E |[OP3B:21,88][OP28:75,4][SW0:42]|

poolstring_0DBF36 |いまから[N]\
南の[OP2D:D9]の悪魔を[OP10]やっつけに[N]\
いくんだ[OP10]いっしょに[N]\
いくかい？[OP11][OP17][OP18]もちろん！[OP11][OP18]けがしてるし[FE]やめとくよ[OP3C][OP19][SW0:FF]|

poolstring_0DBF77 |[SW0:3B]|

poolstring_0DBF79 |[OP10][OP10]それじゃ[N]\
しょうがないね[OP29:47,2]|

poolstring_0DBF8A |[OP3A:21,8][SW0:3D]|

poolstring_0DBF8F |あんたかい[N]\
[OP49:14,51]|

poolstring_0DBF98 |[OP3A:31,1][SW1:A0]|

poolstring_0DBF9D |[OP29:75,5][OP29:50,2][OP29:3F,1]|

poolstring_0DBFA6 |南の[N]\
いちばん大きないえが[OP10]長のガトのいえだ|

poolstring_0DBFBF |[OP28:47,FF][SW2:90]|

poolstring_0DBFC4 |そらもようが[N]\
あやしいぜ[OP10]あらしになるかも|

poolstring_0DBFD9 |ここは[N]\
[OP2D:C7]|

poolstring_0DBFDF |[OP28:75,6][SW2:92]|

poolstring_0DBFE4 |こう[N]\
あったかいと[N]\
南の湖のこおりも[OP10]とけちまうかも|

poolstring_0DC000 |湖のこおりが[N]\
とけはじめたよ！|

poolstring_0DC010 |さいきん[OP2D:F0]が[N]\
おおくてねー[OP10][OP28:47,FF][SW0:FF]|

poolstring_0DC024 |なんとかしとくれよ[N]\
[OP2C:0]|

poolstring_0DC030 |[OP28:A0,5][SW0:FF]|

poolstring_0DC035 |私は[N]\
この城に[N]\
ざいほうを[N]\
さがしにきたんですいっしょにいきませんか？[OP11][OP17][OP18]いっしょにいこう[OP11][OP18]あやしいやつ！[FE]やめとこう[OP3C][OP19][SW0:FF]|

poolstring_0DC078 |[SW2:95]|

poolstring_0DC07A |[OP15][OP10][OP15]ざんねんです‥‥|

poolstring_0DC085 |[OP29:9A,E][OP2A:A0][S:46,33][OP47:11,6B,40]|

poolstring_0DC091 |[OP29:3F,1]われは[N]\
[OP2D:26]の[N]\
しゅごしゃ[OP10][OP2D:26]は[N]\
邪の[N]\
[OP2D:B0][OP10]だれにも[N]\
わたすわけにはいかん！[OP12][OP11][OP17][OP18]そんなもの[FE]いらない[OP11][OP18]戦ってうばう[OP3C][OP19][SW0:FF]|

poolstring_0DC0D8 |[SW0:FF]|

poolstring_0DC0DA |[OP49:6B,62]|

poolstring_0DC0DD |それでは[N]\
私はこれで[OP10][OP2C:0]さん[OP10]いつでも宮殿へきてください[OP12][OP15][OP47:11,75,0][OP4A:10,2,41][OP16][OP4A:20,2,E7][SW0:40]|

poolstring_0DC10E |ギ[ENT7:F][SW1:47]|

poolstring_0DC113 |[OP11]ボ[S:29]ざ[SW1:29]|

poolstring_0DC11A |け[05]|

poolstring_0DC11C |[OP28:44,FF][SW2:99]|

poolstring_0DC121 |[OP2C:0]って[N]\
あそんでばかりで[OP10]男の子[N]\
みたいね！|

poolstring_0DC13A |キャー|

poolstring_0DC13D |[OP2D:CE]にも[N]\
[OP2D:F0]がふえたなー‥‥|

poolstring_0DC14C |[OP3A:AF,8B][SW0:FF]|

poolstring_0DC151 |上からきおったな！[N]\
かえれ！！[SW0:C7]|

poolstring_0DC163 |[OP3A:AF,8B][SW0:FF]|

poolstring_0DC168 |タラールが[N]\
ここでなにをしている？！[OP10]おまえたちは[N]\
ここへは[N]\
こないという[OP10]おきてのはずだ！[OP28:79,3][SW0:C7]|

poolstring_0DC19B |[OP12][OP11]いったい[N]\
なんのはなし？[OP11]あなたたちは[N]\
だれ？[OP12][OP15][OP10][OP15]？？？[OP14:10]そうか[N]\
おまえが[N]\
ニザムのまごか[OP10]ゆくえしれずに[N]\
なっていたというな[OP12][OP11]おじいちゃんを[N]\
しっているの？[OP12][OP15][OP10][OP15]‥‥私は[N]\
ジェフティメス[OP10][OP12]われわれは[N]\
おまえたちタラールと[N]\
おなじちすじの[OP10]ものだ[OP10]あとのはなしは[N]\
湖のまちにいって[N]\
ニザムにきけ！[OP12][OP11]そこに[N]\
おじいちゃんがいるのね！[OP11][OP2D:F9][N]\
ジェフティメスさん！！|

poolstring_0DC25A |[OP13:9]ニーサの[N]\
さいだん[OP28:5F,E][SW0:FF]|

poolstring_0DC26A |[OP12][OP11]ん？[N]\
なにかある[JOB:1,FB]‥‥[OP11][OP12]この[OP2D:E2]は[N]\
[OP14:10][OP2D:B0]！[OP12][OP15][OP10][OP15][OP13:B][OP17][OP18]とりあえず[FE]おいておく[OP10][OP18]とりあえず[FE]もっていく[OP10][OP18]とりあえず[FE]ニーサにいのる[OP3C][OP19][SW0:FF]|

poolstring_0DC2B9 |[SW0:FF]|

poolstring_0DC2BB |[SW2:A9]|

poolstring_0DC2BD |[OP15][OP11]ニーサよ‥‥[N]\
われに[N]\
道を[N]\
しめしたまえ‥‥[OP12][OP15][OP14:20][OP47:15,F6,FF][OP47:15,F7,FF][OP47:11,A9,83][ENTF:F5][OP14:40][OP10][OP13:B]わがこらよ‥‥[OP10][OP2D:FB]が[N]\
かえってきます[OP10][OP12]それをとめることが[N]\
できなければ[OP10]世界はふたたび[N]\
はめつのききをむかえます[OP10][OP12]その[OP2D:B0]をもち[N]\
世界に生きるすべてのもののチャンピオンとして[OP10][OP2D:FB]を[N]\
そしするのです[OP10][OP12]あなたにできなければ[N]\
できるひとをさがしなさい[OP12][OP15][OP2A:A4][ENTF:F4][EVT:16][SW2:A9]|

poolstring_0DC37B |[OP28:44,FF][SW1:5E]|

poolstring_0DC380 |[OP28:79,3][SW0:26]|

poolstring_0DC385 |[OP29:79,4][OP11]おじいちゃん！[OP10][OP2C:0]！[OP10]きっと[N]\
ここまで[N]\
たどりつけると[N]\
おもっていたぞ[OP10]おまえも[N]\
[OP2D:F2]だからな[OP12][OP15][OP11][OP15]どうして[N]\
こんなところへ[N]\
かくれたの？[OP12][OP15][OP10]ニーサのおつげがあったのだ[OP10]みたび神々の戦いが[N]\
せまっていると[OP10][OP12]その戦いから[N]\
みをまもるために[OP10]ここにかくれたのだ[OP10][OP12]むかし[N]\
われわれのそせんは[N]\
しあわせなくらしを[OP10]おくっておったそうだ[OP10]だが[N]\
神々の戦いがはじまり[OP10]ほとんどの生きものが[N]\
死にたえた‥‥[OP10][OP12]ひとにぎりのそせんが[N]\
ニーサにみちびかれ[OP10]ここに[N]\
にげこんで生きのびたのだ[OP10][OP12]戦いがおわると[N]\
神々は[OP10]あれはてた世界を[N]\
みすててさっていった[OP10][OP12]エロールとニーサだけが[N]\
ここにのこり[OP10]あらたな世界の[N]\
父と母になったのだ[OP10][OP12]あらたな神々[N]\
あらたな大地[OP10]あらたな生きものを[N]\
うんだ[OP10][OP12]ときがながれ[N]\
そせんたちが[N]\
そとにでてみると[OP10]すっかりちがう世界に[N]\
なっていた[OP10][OP12]山もかわも[N]\
くさばなもどうぶつも[OP10]しらないものばかり[OP10][OP12]すんでいる人さえ[N]\
かれらとは[N]\
ちがっていた[OP10]ぜつぼうした人々は[N]\
地下にのこり[OP10]われわれのそせんは[OP10]地上でひっそりとくらすことにした[OP10][OP12]それが[N]\
[OP2D:F2]だ[OP12][OP11]‥‥‥[OP14:10]私たち[N]\
にんげんじゃ[N]\
ないのね‥‥‥[OP12][OP15][OP10][OP15]‥‥‥[OP28:A0,26][SW0:FF]|

poolstring_0DC5B6 |[OP14:10][OP2C:0]よ[N]\
もうどこへもいくな[OP10]ここで[N]\
戦いがおわるまで[N]\
まとう！[OP12][OP11][OP17][OP18]そうは[FE]いかないわ[OP11][OP18]そうする[OP3C][OP19][SW0:FF]|

poolstring_0DC5EF |[SW1:72]|

poolstring_0DC5F1 |[OP28:A0,2F][SW0:FF]|

poolstring_0DC5F6 |[OP15][OP10][OP15][OP13:B]‥‥なかまは[N]\
さっていった‥‥[OP1F:F1,C][OP1F:B7,1][EVT:27][S:69,1,2B]ぬ[OP28:A0,2F][N]\
[OP49:C6,A]|

poolstring_0DC61E |船で[N]\
[OP2D:C6]にいけるぜ|

poolstring_0DC629 |[OP3A:B4,1][SW2:A1]|

poolstring_0DC62E |東の山のほうで[N]\
おっきな[N]\
お城をみつけたんだ[OP3B:B,84]|

poolstring_0DC64A |さばくは[N]\
あぶないから[N]\
いっちゃだめだって[OP10]おかあさんが[N]\
いつもいうんだ|

poolstring_0DC66E |[OP2D:CE]には[N]\
[OP2D:F2]という[OP10]ゆうぼくみんが[N]\
すんでいるんだ|

poolstring_0DC688 |[OP2D:CD]は[N]\
りゅうさが[N]\
うずまいていて[OP10]はいりこんだら[N]\
けっして[N]\
でてこれんぞ|

poolstring_0DC6AD |山で[N]\
きょじんを[N]\
みたんだ！[OP10]でっかいかげが[N]\
きりのなかに[N]\
うかんでいたんだ|

poolstring_0DC6D4 |[OP2D:CC]を[N]\
北にいけば[N]\
[OP2D:B8]に[OP10]南にいけば[N]\
[OP2D:B1]に[N]\
たどりつくよ[OP3B:2,82][OP3B:2,88][OP3B:A,85][OP3B:B,81][OP3B:C,81][OP3B:D,85]|

poolstring_0DC706 |[OP2D:C8]の軍隊が[N]\
よくくるようになった‥‥[OP10]そのうち[N]\
このまちも[N]\
[OP2D:C8]のものに[OP10]なってしまうのか‥‥|

poolstring_0DC738 |西にある[N]\
ストーンサークルは[OP10]ある神が[N]\
おつくりになったものじゃ|

poolstring_0DC75A |‥‥|

poolstring_0DC75C |[OP15][OP29:5F,F][OP1F:B7,E2][EVT:4]|

poolstring_0DC765 |[OP28:44,FF][SW2:AB]|

poolstring_0DC76A |[EVT:5]あまり[N]\
とおくにいっては[N]\
いかんぞ[OP10][OP28:79,22][SW0:FF]|

poolstring_0DC783 |[OP12][OP15]‥‥といっても[N]\
むだかの[OP10]おまえには[N]\
このむらでは[N]\
せますぎるようだな[OP10][OP12]このちずをみて[N]\
ウロのオアシスまで[OP10]いってみるがいい[OP3B:B,88]|

poolstring_0DC7C7 |わたくしが[N]\
長の[N]\
ニザムです[OP28:44,EE][SW0:FF]|

poolstring_0DC7DB |[OP10]まごが[N]\
おせわになっております|

poolstring_0DC7EB |[OP3A:B4,4][SW0:FF]|

poolstring_0DC7F0 |[OP28:74,7][SW0:FF]|

poolstring_0DC7F5 |[OP13:B][N]\
[N]\
このしれんは[N]\
さいごまで[N]\
やりとげるか[OP10][OP22:3]それとも死か[N]\
どちらかしかない！[OP10][OP22:5]それでも[N]\
あえて[N]\
やるのか？[OP12][OP11][OP17][OP18]やっぱ[FE]ちょっと[FE]まって[OP11][OP18]もちろん！[FE]やるぜ！！[OP17][OP19][SW0:FF]|

poolstring_0DC852 |[SW0:FF]|

poolstring_0DC854 |[OP15][OP10][OP15][ENTF:FE][EVT:11][ENT6:A1][OP47:17,1,0][EVT:B]|

poolstring_0DC863 |[OP47:10,9,50][OP47:10,A,8][OP3B:2,88][OP3B:D,81][SW1:73]|

poolstring_0DC873 |[OP13:B][OP22:4]このさきは[N]\
[OP2D:CD]！[OP10][OP22:3]きけんですが[N]\
それでもすすみますか？[OP12][OP15][OP11][OP17][OP18]やめとく[OP11][OP18]すすむ[OP17][OP19][SW2:AF]|

poolstring_0DC8A7 |[SW2:AF]|

poolstring_0DC8A9 |[EVT:1A][OP47:10,FB,0][OP47:10,FC,0][ENT6:BE][OP15]|

poolstring_0DC8B6 |[OP15][OP4A:20,2,11][SW0:F]|

poolstring_0DC8BD |[01]|

poolstring_0DC8BE |私[N]\
騎士[OP2C:1B]の妻[OP10][OP2D:F3]ともうします[OP3B:23,84][OP49:78,47]|

poolstring_0DC8D9 |[OP28:7B,0][SW0:A7]|

poolstring_0DC8DE |ここは[OP2D:F1]の宮殿だ[OP10]よるな[N]\
よるな！|

poolstring_0DC8F2 |[OP29:3F,1]ねむっている‥‥[OP11][OP12][OP17][OP18]そっとしておく[OP11][OP18]おこす[OP11][OP18]ねているうちに[FE]なぐる[OP17][OP19][SW0:FF]|

poolstring_0DC91E |[SW0:FF]|

poolstring_0DC920 |[SW1:C3]|

poolstring_0DC922 |[OP29:65,A][JOB:1,23][OP49:6B,62]|

poolstring_0DC92B |[OP28:8D,0][SW2:1C]|

poolstring_0DC930 |[OP28:46,FF][SW0:DB]|

poolstring_0DC935 |[OP28:63,11][SW0:DC]|

poolstring_0DC93A |ねえさん[N]\
おどり娘だろう？[OP10]ひとつ[N]\
おどってくれないかい？[OP12][OP11][OP17][OP18]あんたに[FE]みせるおどりはないね！[OP11][OP18]いいよ！[FE]きにいったら[FE]はずんでおくれよ[OP3C][OP19][SW0:FF]|

poolstring_0DC986 |[SW0:FF]|

poolstring_0DC988 |[OP15][OP10][OP15][OP29:63,F][OP1F:B7,E9][EVT:4][OP47:17,0,1][OP47:17,1,26][OP47:17,2,F][EVT:F][OP4A:20,31,EC][OP30:81]ラ1ラ1ラ[S:E2]バラバラバラ[OP10]ヨ1ラ1ラぼラぼラ[OP11]ラ[OP11]ラ[OP30:30][OP20:20,40][S:10][OP10][OP30:30][OP20:E1,71]ラバル[S:10][SW0:40]|

poolstring_0DC9D6 |ギ[S:F][SW1:1E]|

poolstring_0DC9DB |[OP22:8B]やー[N]\
すばらしい！[OP10][OP12]この[OP2D:E9]のくびかざりを[N]\
あげよう|

poolstring_0DC9F8 |[OP29:3F,1][OP28:7E,0][SW0:A9]|

poolstring_0DCA00 |[OP28:67,E][SW0:E0]|

poolstring_0DCA05 |[ENTF:B]‥‥しくしく‥‥[OP3A:2D,8E][SW0:E1]|

poolstring_0DCA14 |[OP12][OP11]どうした[JOB:1,F1][OP12][OP15][OP10][OP15]こどもが[N]\
[OP2D:F0]にさらわれてしまって‥‥[OP11][OP17][OP18]かんけいないな[OP11][OP18]たすけだしてやるよ[OP3C][OP19][SW0:FF]|

poolstring_0DCA4D |[SW1:FF]|

poolstring_0DCA4F |[OP15][OP10][OP15][OP2D:F9]ございます[OP10][OP2D:F0]のすみかは[N]\
むらの北[OP10]ちずでいうと[N]\
このあたりだとおもいます[OP3B:3,81][OP3B:4,82][OP3B:2D,81][OP2A:B7]|

poolstring_0DCA86 |[OP29:3F,1][OP28:7E,0][SW0:AF]|

poolstring_0DCA8E |[OP3A:2D,1][SW0:E3]|

poolstring_0DCA93 |[OP2D:F9]|

poolstring_0DCA95 |[OP47:10,9,57][OP47:10,A,8][SW1:73]|

poolstring_0DCA9F |[OP3A:31,1][SW1:A0]|

poolstring_0DCAA4 |[OP29:66,F][OP29:3F,1][OP2B:65]|

poolstring_0DCAAC |[OP3A:31,1][SW1:A0]|

poolstring_0DCAB1 |[OP29:67,E][OP3B:2D,81][OP47:15,F2,0][OP49:CA,A7]|

poolstring_0DCABE |たすけにきてくれたんだね！[OP12][OP11]さあ[N]\
むらへかえろう[OP12][ENT8:43][OP29:67,F][JOB:1,94][OP15][OP10][OP15][OP47:12,8A,0][JOB:1,74]どうも[OP2D:F9][OP28:7E,0][SW2:A8]|

poolstring_0DCAF4 |ございました[OP10]すくないですけど[N]\
これを[OP12][OP15][OP13:B]50金[N]\
もらった[OP1F:0,32][OP1F:1,0][EVT:1B]|

poolstring_0DCB1C |[OP28:6A,0][SW0:E4]|

poolstring_0DCB21 |このあたりも[N]\
人がすめるようになりました|

poolstring_0DCB36 |[OP3B:4,84]むらの[N]\
まわりの[OP2D:F0]たちは[OP10]東にある[N]\
[OP2D:DA]からくるみたいだね|

poolstring_0DCB58 |[OP10]なんという[N]\
おもいあがりか！？[OP10]悪神といえども[N]\
かりにも[N]\
[OP2D:FB]は神！！[OP10]その神を[N]\
たかがにんげんが[N]\
たたき殺すとは！！みのほどを[N]\
知れ！！|

poolstring_0DCBA4 |[OP3A:31,8E][SW0:FF]|

poolstring_0DCBA9 |[SW1:A0]|

poolstring_0DCBAB |‥‥もういちど[N]\
でなおそう‥‥|

poolstring_0DCBBA |[OP3A:31,1][SW1:A0]|

poolstring_0DCBBF |[OP29:68,F][OP49:CA,A7]|

poolstring_0DCBC5 |[OP3A:31,1][SW1:A0]|

poolstring_0DCBCA |[OP29:69,F][OP49:CA,A7]|

poolstring_0DCBD0 |[OP3A:31,1][SW1:A0]|

poolstring_0DCBD5 |[OP29:6A,F][OP49:CA,A7]|

poolstring_0DCBDB |[OP3A:31,1][SW1:A0]|

poolstring_0DCBE0 |[OP29:6B,F][OP49:CA,A7]|

poolstring_0DCBE6 |[OP3A:31,1][SW1:A0]|

poolstring_0DCBEB |[OP29:6C,F][OP49:CA,A7]|

poolstring_0DCBF1 |[OP3A:31,1][SW1:A0]|

poolstring_0DCBF6 |[OP29:6D,F][OP49:CA,A7]|

poolstring_0DCBFC |[OP3A:31,1][SW1:6E]|

poolstring_0DCC01 |[OP29:7E,F][OP47:17,1,5][OP49:CA,A7]|

poolstring_0DCC0B |[OP3A:31,1][SW1:A0]|

poolstring_0DCC10 |[OP29:6E,F][OP49:CA,A7]|

poolstring_0DCC16 |[OP3A:31,1][SW1:A0]|

poolstring_0DCC1B |[OP29:6F,F][OP49:CA,A7]|

poolstring_0DCC21 |[OP3A:31,1][SW1:A0]|

poolstring_0DCC26 |[OP29:70,F][OP49:CA,A7]|

poolstring_0DCC2C |[OP3A:31,1][SW1:A0]|

poolstring_0DCC31 |[OP29:71,F][OP49:CA,A7]|

poolstring_0DCC37 |[OP3A:31,1][SW1:A0]|

poolstring_0DCC3C |[OP29:3F,1][OP29:89,F][OP29:65,F]|

poolstring_0DCC45 |[OP29:3D,2]また[N]\
わがしもべとなるものが[N]\
やってきたようね！[S:19,24][SW1:2F]|

poolstring_0DCC65 |[OP12][OP11]なにいってる[JOB:1,FA]！[OP11][JOB:1,E0][JOB:1,DE]は[N]\
[JOB:1,E1]に[OP11]いんどうを[N]\
わたしにきた[JOB:1,E6]！[OP12][OP15][OP10][OP15]私は[N]\
800ねん[N]\
生きている[S:73,CD]！[OP10]おまえたちごとき[N]\
にんげんは[N]\
あしもとにも[OP10]およばぬ[N]\
そんざいよ！[OP12][OP11]こっちには[N]\
これが[N]\
ある[JOB:1,E6]！[OP12][OP15][OP10][OP15]げっ‥！！[N]\
そ[N]\
それは[N]\
アグネスの[OP2D:24]！！[OP10]それでは[N]\
はなしがちがう！！[OP10][OP2D:24]には[N]\
だれもちかづかせない[N]\
という[OP10]やくそくで[N]\
めをさましたのにー！[OP10][OP12]‥‥いや[N]\
おまえたちに[N]\
アグネスほどの[OP10]法力が[N]\
そなわっているはずがない[OP10]この戦い[N]\
私が[N]\
もらった！[OP2A:B7][OP1F:F6,15][SW1:2F]|

poolstring_0DCD67 |このおくちにも[N]\
かいたくしゃのすむ[OP10]むらが[N]\
いくつかあるよ|

poolstring_0DCD84 |[OP3B:5,81]かいたくむらのひとつが[N]\
北のほうにあるよ|

poolstring_0DCD9C |[OP2D:C9]は[N]\
まだまだ[N]\
みかいたくのせかい[OP10]だから[N]\
人々は[N]\
チャンスをもとめて[OP10]やってくるの|

poolstring_0DCDC9 |[OP3B:4,88]かいたくむらのひとつが[N]\
北東のほうにあるよ|

poolstring_0DCDE3 |おくちのむらには[N]\
[OP2D:F0]もでるそうだ[OP10]ちかづきたくないね|

poolstring_0DCDFE |[OP3B:AA,82]ん？[N]\
なんだ[N]\
おまえ[JOB:1,DE]は？[OP10]どうやって[N]\
ここまできた？[OP12][OP11]50ねんまえ[N]\
[JOB:1,E1]が[N]\
つかまえた船を[OP11]おぼえて[JOB:1,E8]？[OP11]ただ[N]\
一人の生きのこりが[N]\
[JOB:1,E0]を[OP11]ここまで[N]\
つれてきてくれた[JOB:1,E6]！[OP12][OP15][OP10][OP15]ほー[N]\
あのにげた男は[N]\
まだ生きておるか‥‥[OP10][OP12]じゃが[N]\
やつのなかまも[N]\
生きておるぞ[OP10]そこになー[OP12][OP11]‥‥‥？！[OP12][OP15][OP10][OP15][EVT:16]わしは[N]\
この100ねんあまり[OP10]ふろうふしの術を[N]\
けんきゅうしておる[OP10][OP12]50ねんまえ[N]\
ついに[N]\
その術をみつけたのだ！[OP10]そして[N]\
あの船のれんちゅうに[N]\
術をほどこしたのだ[OP10][OP12]それいらい[N]\
そのものたちは[OP10]としもとらず死にもせず[N]\
ただねむったまま‥‥[OP10][OP14:40]しっぱいだ！[OP12][OP11][OP17][OP18]ゆるせないやつ！[FE]戦う[OP11][OP18]めざめさせるほうほうは？[OP11][OP18][OP2D:B0]についてたずねる[OP3C][OP19][SW0:FF]|

poolstring_0DCF5B |[SW3:F9]|

poolstring_0DCF5D |[SW3:FA]|

poolstring_0DCF5F |[OP15][OP10][OP15]おまえは[N]\
[OP2D:B0]が[N]\
ほしいのか？[OP10][OP12]では[N]\
おまえが[N]\
[OP2D:FB]と戦うのか‥‥[OP12]クックックッ！[N]\
だが[N]\
わたさんぞ！[OP10][OP2D:E8]の[OP2D:B0]は[OP10]わしの[N]\
けんきゅうにかかせない[N]\
だいじなもの[OP10]おまえにも[N]\
[OP2D:FB]のてしたにも[N]\
わたしはせん！[OP4A:6,3,2]ポポ|

poolstring_0DCFD2 |[ENTF:F1][OP47:10,FC,0][ENT8:4]|

poolstring_0DCFDA |[OP29:3F,1]命ばかりはー！！[OP11][OP17][OP18]たすける[OP11][OP18]しね！[OP17][OP19][SW1:FF]|

poolstring_0DCFF6 |[SW0:FF]|

poolstring_0DCFF8 |[OP2A:B6][OP29:3F,0]|

poolstring_0DCFFD |[OP2A:7D][EVT:19][OP13:B][OP1D][OP13:0]金[N]\
てにいれた[OP12][OP15][OP11]よし[N]\
ひきあげだ！！[OP12][OP15][ENTF:F1][OP29:BF,4][OP47:11,A1,84][ENT8:FF]|

poolstring_0DD028 |[ENT8:3A][JOB:1,74][OP28:78,2][SW1:FF]|

poolstring_0DD032 |[OP28:78,1][SW0:3C]|

poolstring_0DD037 |[OP28:78,0][SW0:FF]|

poolstring_0DD03C |[OP4A:20,2,2F][SW0:40]|

poolstring_0DD042 |ギ[ENT5:F][SW1:47]|

poolstring_0DD047 |[OP11]ゾ[SW0:4A]|

poolstring_0DD04B |[OP20:4,25][OP43]ラ[SW0:4A]|

poolstring_0DD052 |[ENT6:2][OP15][OP34][S:63,9][ENTF:1][OP30:87][OP10][OP13:C][JOB:2,D9][OP47:11,6B,0][OP4A:6,2,44][OP25][OP4A:20,2,E9][SW0:40]|

poolstring_0DD072 |ギ[ENT9:F][SW1:29]|

poolstring_0DD077 |ぷ[SW1:40]|

poolstring_0DD07A |[OP4B]|

poolstring_0DD07B |[OP28:78,11][SW0:56]|

poolstring_0DD080 |[OP4A:20,2,22][SW0:F]|

poolstring_0DD086 |[SW1:47]|

poolstring_0DD088 |[OP12]あ[SW0:30]|

poolstring_0DD08C |ビ[OP10][OP13:C]やっとおいでなすったか[OP10][OP2C:0]！[OP12][OP11]うるせーぞ[N]\
[S:73,C6][N]\
さっさとはじめろ！[OP12][OP15][OP10][OP15][OP13:C]くそっ[N]\
てめえ[N]\
いつか‥‥[OP10][OP12]きょうのあつまりはな[OP10]おれたちの[N]\
これからの[OP10]ほうしんを[N]\
きめようっていうんだ[OP12][OP11]ほー[N]\
まともな[N]\
はなしあいじゃねーか[OP12][OP15][OP10][OP15][OP13:C]海賊は[N]\
なめられちゃ[OP10]おしめえだ！[OP10][OP12]おそった船の[N]\
やつらは[OP10]かならず[OP10]みな殺しにするんだ！[OP12][OP11][OP17][OP18]さんせい！[OP11][OP18]やりすぎだ！[OP17][OP1C:0,E6,0][N]\
[SW0:E6]|

poolstring_0DD155 |[OP15][OP10][OP15][OP13:C]これからは[OP2D:D7]の軍船ともやりあわなきゃならねえ[OP10][OP12]いままでみたいに[OP10]バラバラにやってたんじゃ[OP10]だめだ！[OP10][OP12]このブッチャーさまの[OP10]めいれいでうごくんだ！[OP12][OP11][OP17][OP18][S:73,C6]ばんざい！[OP11][OP18]ふざけんじゃねえ！[OP17][OP1C:0,E7,0][N]\
[SW0:E7]|

poolstring_0DD1C6 |[OP15][OP10][OP15][OP29:78,2][OP29:A8,1][OP28:8A,11][SW0:FF]|

poolstring_0DD1D4 |[OP4A:6,4,2][OP42:1D][OP13:4A][OP20:2,EF][SW0:40]|

poolstring_0DD1E1 |ギ[OP10][ENTF:1][OP30:76][OP13:C]ばしょは[N]\
マスク島だ！[OP12][OP15][OP47:11,6B,0][OP4A:6,4,2][OP42:22][OP13:4A][OP20:2,E8][SW0:40]|

poolstring_0DD208 |ギ[ENT8:F][SW1:47]|

poolstring_0DD20D |[OP11]ゾ[S:3B][SW1:84]|

poolstring_0DD213 |[OP3B:13,88]|

poolstring_0DD216 |[OP17][OP15][OP19][SW0:FF]|

poolstring_0DD21B |[SW0:FF]|

poolstring_0DD21D |[SW1:B]|

poolstring_0DD21F |[SW1:C]|

poolstring_0DD221 |[SW1:D]|

poolstring_0DD223 |[SW1:E]|

poolstring_0DD225 |[SW1:1D]|

poolstring_0DD227 |[ENT8:3E][OP47:11,6B,40][OP47:11,6C,40][OP47:11,6D,40][OP47:11,6E,40][OP47:11,6F,40][OP47:11,70,40][OP47:11,71,40][OP47:11,72,40][OP47:11,73,40][OP47:11,74,40][OP47:11,75,40][OP47:11,76,40][OP47:11,77,40][OP47:11,78,40][OP47:11,79,40][OP47:11,7A,40][JOB:1,74][OP28:78,22][SW0:FF]|

poolstring_0DD271 |[OP11][S:73,C6]の船が[N]\
いねえ‥‥[OP12][OP15][OP47:11,6B,80][OP47:11,6C,80][OP47:11,6D,80][OP47:11,6E,80][OP47:11,6F,80][OP47:11,70,80][OP47:11,71,80][OP47:11,72,80][OP47:11,73,0][OP47:11,74,0][OP47:11,75,0][OP47:11,76,0][OP47:11,77,0][OP47:11,78,0][OP47:11,79,0][OP47:11,7A,0][JOB:1,74][OP11][OP2D:D7]軍だ！！[OP11][OP12]なかまを[N]\
うるとは[N]\
あのやろー[OP11]さいごの[N]\
いっせんを[N]\
こえやがって‥‥[OP11][OP12][OP15][OP29:78,3][OP29:A8,0][OP22:6][S:73,C6]ーーーーーーー！[40][OP4B]|

poolstring_0DD309 |[OP28:72,99][SW1:73]|

poolstring_0DD30E |[OP28:9D,EF][SW1:73]|

poolstring_0DD313 |[OP1F:0,6][EVT:21][OP47:11,6B,0][OP4A:6,2,31][S:1B][SW1:74]|

poolstring_0DD324 |[OP47:12,8A,3]いったい[N]\
どこへいこうというんだ？[OP10]いっこくもはやく[N]\
フラーマを助けなければ[OP10]ならないというのに！[OP10][OP12]もういい！[N]\
私一人でいく[OP12][OP11][OP17][OP18]しょうがない[FE]とことんいっしょにいく[OP11][OP18]なんだこいつ[FE]助けてやったのに！[FE]もうしらねー[OP3C][OP19][SW0:FF]|

poolstring_0DD39F |[SW3:7D]|

poolstring_0DD3A1 |[OP15][OP10][OP15]さらばだ[OP12][OP15][OP47:11,6B,40][ENTF:A][OP29:72,A][OP29:9F,D][JOB:3,6][OP29:9D,D][SW1:73]|

poolstring_0DD3BE |これから[N]\
しゅうかいがあります！[OP12][OP15]|

poolstring_0DD3D0 |[OP29:3F,0][OP28:78,3][SW0:FF]|

poolstring_0DD3D8 |[ENTF:B]おれたちゃ[N]\
かいぞく[OP10]おれたちゃ[N]\
かいぞく[OP10][OP29:3F,1]|

poolstring_0DD3F3 |おれたちの[N]\
だいせんぱい[N]\
キャプテンシルバーが[OP10][OP2D:C6]に[N]\
かくした[N]\
ざいほう‥‥[OP10]まだ[N]\
だれも[N]\
みつけてねー|

poolstring_0DD428 |[OP13:B]のろいを[N]\
うちけすには[N]\
[OP2D:E6]が[OP10]ひつようである|

poolstring_0DD441 |[OP13:B][OP2D:B0]のあるばしょ[OP10][OP12]火の[OP2D:E0]：[OP2D:B6][OP10]水の[OP2D:E1]：クリスタルレイク[OP10][OP12]土の[OP2D:E2]：[OP2D:CD][OP10]風の[OP2D:E3]：？[OP10][OP12]光の[OP2D:E4]：？[OP10]闇の[OP2D:E5]：？[OP10][OP12]気の[OP2D:E6]：二つの月の[OP2D:FA][OP10]邪の[OP2D:E7]：こおった城[OP10][OP12]魔の[OP2D:E8]：[OP2D:D4][OP10]幻の[OP2D:E9]：[OP2D:C9]|

poolstring_0DD4B8 |[OP13:B][OP2D:C4]には[N]\
[S:73,EE]のすむそうげんと[OP10]いまも[N]\
かつどうちゅうの[N]\
[OP2D:D2]がある[OP10][OP2D:C6]には[N]\
[OP2D:D3]がひろがり[OP10]いくつかの[N]\
[OP2D:D9]と[N]\
ふるい[OP2D:FA]がある|

poolstring_0DD4FD |[OP13:B]メケセ：あむと[OP10]ラハオピ：[OP2D:FA]‥‥‥[OP12][S:19,ED][SW0:18]|

poolstring_0DD517 |[OP11]この本で[N]\
[OP2D:ED]のかいどくが[N]\
できる[JOB:1,FC]！[OP12][OP15][OP10][OP15][OP13:B][OP2D:ED]の[N]\
かいどくを[N]\
はじめた[OP12][OP15][OP14:40][OP11]よし[N]\
わかった[JOB:1,FC]！[OP11][OP2D:D3]の[N]\
[OP2D:FA]にはいるには[OP11][OP2D:EB]と[N]\
[OP2D:EC]が[OP11]ひつようだ[JOB:1,FC]！[OP3B:28,82]|

poolstring_0DD574 |[OP13:B]世界[OP2D:FA]めぐり[OP10][OP12][OP2D:B1]：[OP10][N]\
大地の女神ニーサ[N]\
戦士の神ミルザ[OP12]北[OP2D:B3]：[OP10][N]\
愛の女神アムト[OP10][OP12]南[OP2D:B3]：[OP10][N]\
海の神ウコム[OP10][OP12][OP2D:BC]：[OP10][N]\
光の神エロール[N]\
海の神ウコム|

poolstring_0DD5D9 |本|

poolstring_0DD5DB |[OP3B:24,88]|

poolstring_0DD5DE |[OP47:10,17,7F][OP47:10,18,7F][SW1:73]|

poolstring_0DD5E8 |[OP47:11,B2,5C][OP47:11,B3,5C][OP47:10,17,10][OP47:10,18,27][OP47:17,1,1A]|

poolstring_0DD5FC |[OP1F:F6,15]|

poolstring_0DD5FF |むかし[N]\
西からきた[N]\
[S:73,CD]が[OP10]このまちを[N]\
きょうふのどんぞこに[OP10]おとしいれたんだ[OP10][OP12]そのとき[N]\
アムトのしんかんアグネスが[OP10][OP2D:24]をつかって[N]\
[S:73,CD]を[OP10]やっつけたんだよ|

poolstring_0DD652 |[OP2D:B3]王国じだいの[N]\
えらい人たちは[OP10]地下の[N]\
カタコームに[N]\
ほうむられているよ[OP10][OP2D:CA]人は[N]\
たたりをおそれて[OP10]ちかづかないけどね|

poolstring_0DD695 |[ENT8:3F][JOB:1,74][OP28:BF,44][SW0:FF]|

poolstring_0DD69F |[OP30:B3][OP10][OP13:C]海賊だ！[N]\
おいはらえ！[OP12][OP15][OP11]ここは[N]\
だめだ！[N]\
[OP2D:C1]にまわろう[OP12][JOB:1,73][40][OP4B]|

poolstring_0DD6CA |[ENT8:40][OP28:BF,44][SW0:FF]|

poolstring_0DD6D1 |[OP47:17,0,80][OP47:17,1,80][EVT:F][OP47:17,1,24][EVT:B][ENTF:FA][OP4A:20,2,EF][SW0:40]|

poolstring_0DD6E9 |ギ[ENTF:F][SW1:47]|

poolstring_0DD6EE |[OP17][SW1:FE]|

poolstring_0DD6F1 |[EVT:B][ENTF:FF][OP4A:20,2,EF][SW0:40]|

poolstring_0DD6FB |ギ[ENTF:F][SW1:F]|

poolstring_0DD700 |ョ[OP29:BF,0][ENT8:7][OP4A:20,2,EF][SW0:40]|

poolstring_0DD70C |ギ[ENTF:F][SW1:47]|

poolstring_0DD711 |[OP17][SW1:FE]|

poolstring_0DD714 |[EVT:B][ENTF:FF][OP11]もうすこしで[N]\
[OP2D:C1]だ！[N]\
もちこたえろ！[OP11][OP4A:20,2,EF][SW0:40]|

poolstring_0DD733 |ギ[ENTF:F][SW1:15]|

poolstring_0DD738 |[OP47:17,1,FE][EVT:B][ENTF:FF][ENTF:F1][ENT8:FF][OP47:11,6B,40][OP29:BF,4][OP47:17,0,80][OP47:17,1,F0][EVT:F][ENTF:FB][OP14:20][JOB:1,74][OP4A:20,3,13][OP49:0,40]ギ[ENTC:F][SW1:F]|

poolstring_0DD768 |き[OP4A:3,F,10][OP30:20][S:10][OP30:20][S:10][OP30:20][S:10][OP30:20][OP4A:20,3,30]ゥ[SW0:40]|

poolstring_0DD782 |ギ[ENTD:F][SW1:47]|

poolstring_0DD787 |[OP11]ジ[S:47,11]ゾ0[ENTF:A][OP4A:20,2,E2][SW0:F]|

poolstring_0DD796 |[SW1:47]|

poolstring_0DD798 |[OP10][OP19][SW0:47]|

poolstring_0DD79C |[OP10][RST]|

poolstring_0DD79E |[ENT8:47][OP11][OP2D:7F][OP47:11,2E,7F][OP47:10,1B,7F][OP47:10,1C,7F][OP11]いままでありがとよ[N]\
レイディラック！[OP11][OP12][OP15][JOB:1,94][OP29:78,5][OP3B:15,7][OP47:11,6B,40][OP47:11,67,40][OP47:10,15,40][OP47:10,16,8][OP47:10,17,39][OP47:10,18,2B][40][OP4B]|

poolstring_0DD7E8 |[OP3A:1F,4][SW2:FB]|

poolstring_0DD7ED |やあ[N]\
[OP2C:0]！[OP10][S:73,DF][JOB:2,F][OP49:DC,72]|

poolstring_0DD7FD |にんげんに[N]\
はなすことは[N]\
なにもない‥‥[OP28:4B,EE][SW0:FF]|

poolstring_0DD816 |[OP12][OP15][OP47:11,6B,0][OP4A:6,3,2]ズ[OP26][JOB:1,74][OP30:87][OP13:C]長[N]\
そう[N]\
いわずに[OP10]はなしてください[OP10][OP12]なぜ[N]\
にんげんを[OP10]さけるのですか？[OP12][OP15][OP10]にんげんは[N]\
においがちがうのだ[OP10][OP12]じべたを[N]\
はいまわっていた[N]\
われわれを[OP10]たちあがらせたのは[N]\
[OP2D:FB]だ[OP10][OP12]エロールの子である[N]\
にんげんとはちがうのだ[OP10]おまえは[N]\
にんげんのにおいがするぞ[OP10]ゲッコとしての[N]\
ほこりはどうした？[OP12][OP15][OP13:C]しかし[N]\
[OP2D:FB]はもういませんにんげんと生きていくのが[OP10]われらの道でしょう[OP12][OP15][OP10]にんげんは[N]\
そうはおもっておらん！[OP10]そのしょうこに[N]\
われらの[N]\
なかまをさらっていくぞ[OP10]やはり[N]\
にんげんは[N]\
しんじられん！[OP12][OP47:11,6B,40][OP3B:2C,82][OP3A:2C,1][SW0:FF]|

poolstring_0DD935 |[OP3B:2C,84]|

poolstring_0DD938 |[S:19,ED][SW0:67]|

poolstring_0DD93D |どうじゃ[N]\
よめたきゃね？[OP10]わしには[N]\
よめんきゃったのよ[N]\
[OP10]ヒュヒュー|

poolstring_0DD95F |[OP28:5C,0][SW0:68]|

poolstring_0DD964 |ぶきやのおやじが[N]\
しんがおになったよ|

poolstring_0DD976 |[OP29:3F,1][OP28:5C,0][SW0:FF]|

poolstring_0DD97E |[OP3A:2C,4][SW0:FF]|

poolstring_0DD983 |[OP29:3F,0][OP2A:B7][OP30:75][OP13:C]いらっしゃいませ[N]\
なにに‥‥[OP11]ゲッコ族を[N]\
[JOB:1,F9][OP12][OP15][OP10][OP15][OP13:C]な[N]\
なんの[N]\
ことでしょう？[OP12][OP11]とぼけても[N]\
むだ[JOB:1,F3][OP11]さあ[N]\
はやく！[OP12][OP15][OP10][OP15][OP13:C]くそっ！[N]\
みんなこい！！[OP12][OP15][OP4A:F,3,2][OP13:26][OP4A:10,3,2][OP13:28][OP4A:11,3,2][ENTF:26][OP4A:12,3,2][ENTF:28][OP4A:20,7,E2][OP30:E1][S:E1][OP10][SW0:F]|

poolstring_0DDA04 |[SW1:47]|

poolstring_0DDA06 |[OP11]ブ[S:47,11]ベ[S:47,11]ボ[S:47,11]ぱ[S:47,11]ぴ[S:28][OP43][N]\
[SW0:FF]|

poolstring_0DDA1E |[OP11]てめえら[N]\
[S:73,C6]のてしただな[OP11]トカゲを[N]\
うってもうけようとは[OP11]やつのかんがえそうな[N]\
ことだぜ！[OP11]かくごしろい！！|

poolstring_0DDA57 |[OP2C:6]と[N]\
なづける[OP49:DD,54]|

poolstring_0DDA62 |[OP30:76][OP10][OP13:C]ぶきやのうらから[OP10]トカゲのなきごえがするんだ‥‥[OP3B:2C,81][OP3A:2C,2][SW0:FF]|

poolstring_0DDA87 |[OP3B:2C,84]|

poolstring_0DDA8A |[S:19,EB][SW0:F9]|

poolstring_0DDA8F |[S:19,EC][SW0:F9]|

poolstring_0DDA94 |[EVT:15][S:19,EB][SW0:F9]|

poolstring_0DDA9B |[EVT:15][OP47:11,6B,40][ENTF:A][OP29:A9,1][OP13:B]はいれる大きさになった！|

poolstring_0DDAB5 |[ENT5:DB][SW1:94]|

poolstring_0DDAB9 |[OP28:BF,2][SW2:E8]|

poolstring_0DDABE |[OP47:10,15,C0][OP47:10,16,5][OP47:10,17,42][OP47:10,18,2E][ENT5:C0][40][OP4B]|

poolstring_0DDAD2 |[OP28:40,E][SW0:77]|

poolstring_0DDAD7 |なんだ[N]\
おまえ[JOB:1,DE]は？[OP28:40,EE][SW0:FF]|

poolstring_0DDAE8 |[OP12][OP15][OP47:11,6B,0][OP30:67][OP4A:6,3,2]月[JOB:1,74][OP13:C][JOB:0,A2]だ[OP12][OP15][OP49:2F,69]|

poolstring_0DDB04 |[OP28:BF,2][SW2:E9]|

poolstring_0DDB09 |[OP47:10,15,C6][OP47:10,16,5][OP47:10,17,39][OP47:10,18,2B][ENT5:C6][40][OP4B]|

poolstring_0DDB1D |[OP28:40,E][SW0:77]|

poolstring_0DDB22 |なんだ[N]\
おまえ[JOB:1,DE]は？[OP28:40,EE][SW0:FF]|

poolstring_0DDB33 |[OP12][OP15][OP47:11,6B,0][OP30:87][OP4A:6,3,2][S:38,49]マー|

poolstring_0DDB44 |[OP4A:20,3,31][OP25][SW0:40]|

poolstring_0DDB4B |ギ[ENT6:49]メソ|

poolstring_0DDB50 |[OP47:7,E1,F][OP47:7,E2,0][OP3A:1F,2][SW0:74]|

poolstring_0DDB5D |[OP2C:0]じゃないか！[OP12][OP11][OP2C:F]！[N]\
かわりないみたい[JOB:1,F5][OP28:83,22][SW0:FF]|

poolstring_0DDB7B |その剣は[N]\
[OP2D:F][JOB:1,F5][OP12][OP15][OP10][OP15]たったいま[N]\
てにいれたのさ[OP12][OP15][OP49:2E,DF]|

poolstring_0DDB9C |[OP28:43,EE][SW2:5A]|

poolstring_0DDBA1 |にんげんは[N]\
[OP2D:D3]に[N]\
いかないほうぎゃいい|

poolstring_0DDBB5 |[OP11]おい！[N]\
[OP2D:D3]には[N]\
キャプテンシルバーの[OP11]ざいほうが[N]\
かくされた[N]\
[OP2D:D9]が[N]\
あるはずだ[OP11]しらないか？[OP12][OP10]きいたことは[N]\
あるぎゃ[N]\
どこきゃは[N]\
知らん！[OP10][OP2D:D3]の[N]\
むらには[N]\
しっとるものぎゃおるきゃも|

poolstring_0DDC16 |あたいは[N]\
ミリアム[OP10]術法つかわせたら[N]\
ちょっとしたもんよ[OP10]どう[N]\
なかまにしてみない？[OP12][OP11][OP17][OP18]こういう[FE]かるい女は[FE]にがてだ[OP11][OP18]術がつかえるのが[FE]ほしかったんだ[OP17][OP19][SW0:FF]|

poolstring_0DDC6D |[SW0:FF]|

poolstring_0DDC6F |[OP15][OP10][OP15][JOB:1,97][OP29:4A,E][OP3B:1F,84][OP2A:A0][S:46,A][OP47:11,71,40]|

poolstring_0DDC84 |なきゃまは[N]\
南きゃら[N]\
きたれんちゅうに[OP10]つれていきゃれた！|

poolstring_0DDCA2 |[OP11][OP28:40,FF][SW2:FE]|

poolstring_0DDCA8 |父上の[N]\
[SW2:FE]|

poolstring_0DDCB0 |にっきだ‥‥[OP12][OP15][OP10][OP13:B]火竜月[N]\
3日[OP10][N]\
[OP2D:D9]を[N]\
たんさく[OP10]ふかしぎな[N]\
もんようを[N]\
はっけん[OP10]魔法に[N]\
かかわるものか？[OP12][OP15][OP13:B][S:73,C0]月[N]\
14日[OP10][N]\
たいぼうの[N]\
あとつぎたんじょう！[OP10][OP12][OP2C:17][OP2D:F8]の[N]\
よきかたうでとして[OP10]この[OP2D:BB]と[OP2D:C8]王国に[OP10]さらなる[N]\
はんえいを[N]\
もたらすことを[N]\
ねんじ[OP10][OP28:40,FF][SW2:EF]|

poolstring_0DDD4A |[OP2C:0]と[N]\
なづける[OP12][OP10][OP12][OP15][OP13:B]飛竜月[N]\
7日[OP10][N]\
さいど[N]\
[OP2D:D9]たんさく[OP10][OP12]なぞのもんようは[N]\
でんせつの[OP2D:FB]の[OP10]シンボルに[N]\
よくにている[OP10][OP2D:FB]は[N]\
そんざいするのか？[OP12][OP10][N]\
[OP2C:E]が[N]\
弟を[N]\
よくなかす[OP10]こまったものだ[OP12][OP3A:36,8E][SW0:FF]|

poolstring_0DDDBA |[OP15][OP3B:36,81][OP2A:A4][EVT:16]|

poolstring_0DDDC2 |[OP4A:20,2,25][SW0:40]|

poolstring_0DDDC8 |ギ[ENT5:F][SW1:3A]|

poolstring_0DDDCD |[OP2B:4][SW0:79]|

poolstring_0DDDD1 |[SW0:7B]|

poolstring_0DDDD3 |[JOB:3,37][OP28:53,22][SW0:FF]|

poolstring_0DDDDB |[OP11]とりあえず[OP11][OP17][OP18]あきのひのヴィオロンの‥‥[OP11][OP18]ばらのつぼみ[OP11][OP18]東の風あめ[OP17][OP19][SW0:FF]|

poolstring_0DDE06 |[SW3:38]|

poolstring_0DDE08 |[SW3:38]|

poolstring_0DDE0A |[OP15][OP10]だれに[N]\
いわれてきたの？[OP12][OP11][OP17][OP18]パトリック[OP11][OP18]ネビル[OP11][OP18]コルネリオ[OP11][OP18]わかりません[OP17][OP19][SW0:FF]|

poolstring_0DDE39 |[SW3:39]|

poolstring_0DDE3B |[SW3:3A]|

poolstring_0DDE3D |[SW3:39]|

poolstring_0DDE3F |[OP15][OP10][OP15]しょうじきな人ね|

poolstring_0DDE4B |[OP28:40,FF][ENT8:16][OP28:40,FF][SW0:FF]|

poolstring_0DDE55 |[OP3A:1,8D][ENT8:16][OP3A:1,8D][SW0:FF]|

poolstring_0DDE5F |[OP30:70][OP13:D]ちょっと[N]\
まって！[OP12][OP15][OP1F:0,20][OP1F:1,0][EVT:10][OP47:11,73,0][OP4A:E,2,41][OP15][OP4A:20,8,23]レ[SW0:0]|

poolstring_0DDE86 |[SW0:0]|

poolstring_0DDE88 |[SW0:0]|

poolstring_0DDE8A |[ENTF:1][OP10][OP30:76][OP13:C]このふきんの[N]\
ちずよ[OP10]きっと[N]\
やくにたつわ[OP12][OP15][OP3B:1,82][OP3B:11,84][OP3B:12,81][OP13:9]ちずをてにいれた[OP12][OP15][OP13:C][OP2D:BF]の兵隊には[OP10]ちゅういしてね[OP12][OP10][OP2D:C0]まで[N]\
いって[OP10]船に[N]\
のると[N]\
いいわ[OP12][OP15][OP11][OP2D:F9][OP12][ENT8:16][OP15][OP10][OP15][SW1:94]|

poolstring_0DDEF3 |[OP29:3F,1][OP28:40,E][SW0:E]|

poolstring_0DDEFB |どけ！[N]\
じゃまだ！|

poolstring_0DDF04 |[OP28:53,0][SW3:1E]|

poolstring_0DDF09 |[OP11]こんなところに[N]\
つかまっている[N]\
ばあいじゃ‥‥[OP11][OP12]ん[OP14:10][N]\
このかべは‥‥[OP12][OP15][OP4A:20,2,21][SW0:14]|

poolstring_0DDF36 |[OP10][ENTF:1]|

poolstring_0DDF39 |[JOB:0,6D][JOB:0,6F][JOB:0,70][SW0:71]|

poolstring_0DDF44 |[OP3A:1E,1][SW0:86]|

poolstring_0DDF49 |[OP29:72,5][OP2C:0]さま！[N]\
さがしましたぞ[OP10][OP2C:1B]さまがピンチなのです[OP10][OP12][OP2D:B5]のろうごくに[N]\
いれられて[OP10]さばきのひをまっています[OP10]どうか[N]\
[OP2C:1B]さまを[N]\
おたすけください|

poolstring_0DDF96 |[OP28:9D,EE][SW0:FF]|

poolstring_0DDF9B |[S:47,10][OP2B:A0]|

poolstring_0DDFA0 |[OP29:3F,1][OP28:76,11][SW0:FF]|

poolstring_0DDFA8 |[OP29:3F,0][OP29:31,1][OP2A:A0][S:46,14][OP29:76,2][SW1:2F]|

poolstring_0DDFB8 |[OP4A:20,4,31][OP13:0][SW0:F]|

poolstring_0DDFC0 |[SW1:47]|

poolstring_0DDFC2 |[OP15]：[03]|

poolstring_0DDFC5 |[OP28:76,0][SW0:9F]|

poolstring_0DDFCA |[OP2C:0][N]\
きたね[OP10][OP12]森のいりぐちあたりに[OP10][OP2D:F0]が[N]\
うろついとるようじゃ[OP10]みてきておくれ[OP10][OP2C:14][N]\
[OP2C:15]！！[N]\
あんたたちもおいき！[OP29:76,1][OP29:4E,E][OP29:4F,E][OP29:92,1][OP2A:A0][S:46,E][OP2A:A0][S:46,F][OP4A:7,1,F4][OP4A:8,1,F4]|

poolstring_0DE025 |[OP29:7B,1][OP2A:B7][OP3B:1E,84][OP4A:15,1,20][OP4A:20,6,12][OP33][OP10][SW0:0]|

poolstring_0DE039 |[SW0:F]|

poolstring_0DE03B |[SW1:47]|

poolstring_0DE03D |[OP12]あ[SW2:3F]|

poolstring_0DE041 |[OP33]生おわりかとおもった[OP10][OP2D:F9][N]\
たすかったよ[OP10][OP12]ぼくは[N]\
[OP2D:D1]しんえいたいの[OP2C:1A][OP10]きみは？[OP12][OP11]‥‥[OP2C:0]‥‥[OP12][OP15][OP10][OP15]えっ！[OP14:10][N]\
そ[N]\
そう[OP10][OP12]あ[N]\
そちらの[N]\
おふたりは[N]\
おともだち？[OP10][OP12]ちょっとかわってるけど[N]\
いいともだちだね[OP12][OP11]‥‥[OP12][OP15][OP10][OP15]まいったなー[OP14:10][OP10]そうだ！[N]\
ここに[N]\
[OP2D:D7]の[N]\
ちずがある[OP10][OP12]こんど[N]\
[OP2D:BC]まで[N]\
あそびに[N]\
きておくれよ[OP10]ふだんは[N]\
宮殿にいるから[OP10][OP12]それじゃ[N]\
また[OP10]かならず[N]\
おいでよ！！[OP12][OP29:92,0][OP2B:A0][S:47,14][ENT8:A][OP15]|

poolstring_0DE117 |ここは[OP2D:F1]の[N]\
きんこだ！|

poolstring_0DE123 |‥‥やられた‥‥|

poolstring_0DE12B |このまちは[N]\
[OP2D:F1]の[N]\
ちょくぞく[OP10]ぜいきんもないし[N]\
いいところだよ|

poolstring_0DE14B |とつぜん[OP2D:F0]がやってきて[OP10]きんこをおそってるんだ！|

poolstring_0DE164 |[OP29:3F,1][OP28:45,D][SW3:F]|

poolstring_0DE16C |[OP2C:B]という女を知らないか？|

poolstring_0DE17B |[OP29:3F,0][OP28:45,EE][SW3:10]|

poolstring_0DE183 |いっしょにいるかのじょ[N]\
[OP2C:B]さんだろう？[OP10]さがしたぜ！[OP12]|

poolstring_0DE19F |[OP2C:0]さんだね？|

poolstring_0DE1A6 |[JOB:1,74][OP4A:20,2,10][SW0:F]|

poolstring_0DE1AF |[SW1:11]|

poolstring_0DE1B1 |この上のいえから[N]\
盗まれたみたい[JOB:1,F5][OP29:52,4][OP47:11,6B,40][ENTF:1][OP11][OP17][OP18]かえしてあげよう[OP11][OP18]もらっちまおうぜ[OP3C][OP19][SW0:FF]|

poolstring_0DE1E8 |[SW0:AA]|

poolstring_0DE1EA |[OP1F:0,F4][OP1F:1,1][EVT:1B][OP2A:B6][OP3B:25,84]|

poolstring_0DE1F7 |[OP2D:F0]に[N]\
おそわれたときいてきてみれば[OP10]たいしたひがいでは[N]\
ないようだな[OP12][OP11]あなたは？[OP12][OP15][OP10][OP15]私は[N]\
[OP2D:D7]のだいじんをしておりますパトリックしかし[N]\
[OP2D:F0]が[N]\
なんのために[N]\
金を‥‥？[OP3B:23,81]|

poolstring_0DE254 |私は[N]\
モニカっていうの[N]\
あなたは？[OP12][OP11][JOB:0,45][OP12][OP15][OP10][OP15][OP3B:AA,81]|

poolstring_0DE272 |[OP28:54,66][SW2:B1]|

poolstring_0DE277 |[OP2D:F0]が[N]\
エロール[OP2D:FA]から[OP10]つぎつぎやってくる！[N]\
いったいどうしたんだ！？|

poolstring_0DE29B |[OP30:87][OP10][OP13:D]グー‥‥[OP14:20][OP15][OP13:D]フガ？[OP14:20][OP15][OP47:11,76,40][OP47:11,75,0][ENTF:A][OP4A:10,1,30][JOB:1,74]す[N]\
すみません！[OP10]つ[N]\
つい[N]\
さっきまで[N]\
おきていたんですが‥‥[OP10][OP12][OP28:A0,5][SW2:97]|

poolstring_0DE2E6 |あ[N]\
そうだ！[OP10]きょうは[N]\
あなたに[N]\
しょうかいしておきたい[OP10]男がくるんです[OP12][OP15][OP4A:12,4,2][ENT7:22][OP22:47][OP11]ボ[SW0:4A]|

poolstring_0DE319 |[OP10][SW1:40]|

poolstring_0DE31C |[OP4A:20,3,E3][SW0:0]|

poolstring_0DE322 |[ENTF:1]お[N]\
きたきた！[OP10][OP47:11,77,0][OP4A:12,2,25][OP30:47][OP11]ボ[SW0:4A]|

poolstring_0DE33A |[OP10][SW1:10]|

poolstring_0DE33D |[OP4A:20,2,E6][SW0:40]|

poolstring_0DE343 |ギ[ENT6:F][SW1:8F]|

poolstring_0DE348 |れのなは[N]\
グレイ[OP10]けっこう[N]\
なのしれたやつですよ[OP10][OP12][OP2C:8][N]\
こちらが[N]\
[OP2C:0]さん[OP12][OP15][OP30:A7][OP13:C]たしかに[N]\
おまえのいったとおりのびじんだな[OP12][OP15]お[N]\
おい[N]\
なにもこんなところでいわなくっても[OP10]すいません[N]\
こういうやつなんですが[N]\
よろしく[OP12][OP11]‥‥このひとが[N]\
なにか？‥‥[OP12][OP15][OP10][OP15]あなたの[N]\
ごえいというか[N]\
ガイドというか[OP10]そういうものです[OP12][OP11]ごえいは[N]\
いりませんけど[N]\
ガイドなら‥‥[OP12][OP15][OP10][OP15][JOB:2,97][OP47:11,77,0][OP4A:12,1,31][JOB:1,74]よろしく[N]\
おじょうさん[OP12][OP15][OP47:11,77,40][OP49:92,40]|

poolstring_0DE425 |[OP29:3F,1][OP11][JOB:1,E1][JOB:1,EF][N]\
どろぼう[JOB:1,F5][OP12][OP15][ENTF:B][OP10]なんだ[N]\
おまえは？[OP10]けがしたくなかったら[N]\
あっちいってろ！[OP10]おい[N]\
てめえらは[N]\
さっさとかたづけちまえ！[OP12][OP11][OP17][OP18]けがしたくないし[FE]ほっとこう[OP11][OP18]どろぼうを[FE]ほっとけるか！[OP3C][OP19][SW0:FF]|

poolstring_0DE494 |[SW0:A8]|

poolstring_0DE496 |[OP29:3F,2][OP29:31,1][OP29:52,3][OP29:96,0][OP47:15,FC,0][OP15][OP10][OP15]|

poolstring_0DE4A9 |[OP13:B][OP28:53,11][SW0:B0]|

poolstring_0DE4B0 |[OP3A:27,8D][SW0:31]|

poolstring_0DE4B5 |[OP22:8]娘をさがして！[OP10][OP22:6]ふつかまえの[N]\
よなかに[OP10][OP22:6]きえてしまいました[OP10][OP22:6]れいきんは[N]\
はずみます[OP10][OP12][OP10][OP22:9]としょかん上やどや[N]\
コロンボ[OP11][OP17][OP18]おもしろそうだ[OP11][OP18]きょうみないな[OP17][OP19][SW0:FF]|

poolstring_0DE512 |[SW0:B2]|

poolstring_0DE514 |[SW0:FF]|

poolstring_0DE516 |[OP28:53,11][SW0:B3]|

poolstring_0DE51B |[OP3A:27,81][SW0:B6]|

poolstring_0DE520 |さいきん[N]\
へんしじけんが[N]\
おおいのだ[OP10]しらべてくれないか？[OP12][OP11][OP17][OP18]おもしろそうだな[OP11][OP18]やなこった[OP17][OP19][SW0:FF]|

poolstring_0DE554 |[SW0:B5]|

poolstring_0DE556 |[OP3A:26,8B][SW0:B9]|

poolstring_0DE55B |[OP28:53,1][SW1:D0]|

poolstring_0DE560 |[OP3A:27,2][SW0:B7]|

poolstring_0DE565 |さかばの[N]\
けいじばんを[N]\
みてくれたのですね！[OP10][OP12]かえりがおそいので[N]\
いつもの[N]\
よあそびだろうと[OP10]ほおっておいたのですが[OP10]いつまでたっても[N]\
かえってこないんです[OP10][OP12]できの悪い娘ですが[N]\
一人娘なんです[OP10]さがしだしてください！|

poolstring_0DE5D8 |[OP3A:27,1][SW0:B8]|

poolstring_0DE5DD |朝[N]\
おとうさんが[N]\
あんまりおそいので[OP10]しんしつにみにいくと[N]\
もう[N]\
むしのいきでした[OP10]ただ[N]\
地下から[N]\
くろいものが‥‥[OP10]といっていました[OP10][OP12]となりにねていた[N]\
母さんは[OP10]なにも[N]\
きがつかなかったらしくて‥‥[OP10]そのショックで[N]\
びょうきになって‥‥[OP10][OP12]私‥‥ううっ‥‥私[OP10]どうしたら‥‥いいんでしょう‥‥[OP12][OP11]げんきを[JOB:1,F9]！[OP11]そういうひどいことをした[JOB:1,E5]は[OP11][JOB:1,E0]が[N]\
かならず[N]\
つかまえてみせる[JOB:1,FC][OP11][OP12]お父さんを[N]\
うらんでいたひとは[N]\
いるかな？[OP12][OP15][OP10][OP15]そんな！[OP10][OP12]お父さん[N]\
とっても[N]\
いい[N]\
お父さんだった[OP10]みんなが[N]\
だいすきだった‥‥[OP10]‥‥[OP14:20]そうだ！[N]\
南のどうぐやだわ！[OP10][OP12]あいつ[N]\
すごいいやなやつで[N]\
じぶんのしょうばいが[OP10]うまくいかないのを[N]\
いつもお父さんのせいにしてたきっと[N]\
あいつよ！[N]\
あいつを[N]\
あいつを‥‥[OP12][OP11]そんなふうに[N]\
おもいこんじゃ[N]\
だめ[JOB:1,F3][OP11][JOB:1,E0]に[N]\
まかせて|

poolstring_0DE76C |[OP30:57][OP13:C]北のどうぐやが[OP10]しんじまったらしいな[OP3A:27,1][SW0:FF]|

poolstring_0DE788 |[OP12][OP11][JOB:1,E1]が[N]\
やったんじゃない[JOB:1,F8]？[OP12][OP15][OP10][OP15][OP13:C]じょうだんじゃねえぜ[OP10]いくらおれでも[N]\
そこまでは[OP10][OP12]おっと[N]\
そういえば[OP10]くろいローブをきたやつが[OP10]うらみのある[N]\
あいてがいれば[OP10][OP12]のろい殺してやるとか[OP10]なんとかいって[OP10]金を[N]\
せびりにきたなー[OP12][OP11]そいつは[N]\
どこへ？[OP12][OP15][OP10][OP15][OP13:C]さあね[OP10]おおかた[N]\
下水にでも[OP10]かくれてるんじゃねえのか|

poolstring_0DE830 |[OP3B:3D,82][OP29:3F,3]おお[N]\
いだいなる[OP2D:FB]よ[OP10]この娘のしんぞうを[N]\
ささげまする[OP10]われらに[N]\
お力を！[OP12][OP11][JOB:1,E3][OP12][OP15][OP10][OP15][ENTF:B]くくっ[N]\
神をおそれぬ[N]\
ふとどきものめ！[OP10]みなのもの[N]\
生きてかえすな！|

poolstring_0DE88D |[OP28:53,22][SW0:BD]|

poolstring_0DE892 |[OP3A:27,87][SW3:3B]|

poolstring_0DE897 |[OP2D:F1]の[N]\
いもうとむこにあたる[OP10][OP2D:BF]公コルネリオというかたがいらっしゃる[OP10]私は[N]\
そのかたのしんぺんを[OP10]それとなくちょうさ[N]\
させてきた[OP10][OP12]あのかたには[N]\
よからぬうわさがおおいのだ[OP10][OP12]そのにんむにあたっていた[N]\
[OP2C:1A]が[OP10]ゆくえふめいになった[OP10][OP12][OP2D:BF]へいって[N]\
しらべてみてくれないか？[OP10]あいてが[N]\
[OP2D:BF]公では[OP10]じけんを[N]\
おおやけに[N]\
できないのだ[OP12][OP11][OP17][OP18][OP2C:1A]がしんぱいだ[FE]さっそくいこう[OP11][OP18]そんなやつのこと[FE]しったことか[OP3C][OP19][SW0:FF]|

poolstring_0DE969 |[SW0:BF]|

poolstring_0DE96B |[OP15][OP10][OP15]そうか‥‥しかたないな|

poolstring_0DE979 |[OP28:53,33][SW0:FF]|

poolstring_0DE97E |[OP47:17,0,80][OP47:17,1,40][EVT:F][OP11]このかべは[N]\
とおれる[JOB:1,FB]！[OP11][OP2C:1A]！[OP12][OP15][OP4A:6,1,20][JOB:1,74][OP30:7C][OP10][OP13:D]くるな！[N]\
わなだー！[OP14:10][OP15][OP47:17,1,88][OP4A:20,3,12]ヨ[SW0:F]|

poolstring_0DE9C1 |[SW1:1E]|

poolstring_0DE9C3 |[ENTB:14][OP10][OP47:17,1,FC][EVT:B][ENTF:C3][OP4A:20,5,11][ENT5:1F][OP16][SW0:40]|

poolstring_0DE9D7 |ギ[OP20:F,1][ENT5:3A][OP47:17,1,F0][EVT:B][OP14:40][OP47:17,1,FC][EVT:B][OP14:20][OP47:17,1,F0][EVT:B][ENTF:C1][OP14:20][S:46,14][OP2A:A0][OP29:92,E][OP2A:B7][OP29:53,4][OP4A:20,3,4]ラ[SW0:F]|

poolstring_0DEA0B |[SW1:30]|

poolstring_0DEA0D |7[OP10][OP13:C]とんだことに[N]\
まきこんでしまってどうもすみません‥‥[OP10][OP12]やつら[N]\
この[OP2D:D9]には[OP10]でぐちがないって[N]\
いってましたがきっとみつかりますよ！[OP10][OP12]やつらだって[OP10]ここにはいったことは[N]\
ないんだ！さあ[N]\
いきましょう[OP12][OP15][OP47:11,6B,40][OP47:17,1,E][EVT:B]|

poolstring_0DEA81 |[OP28:54,11][SW0:B1]|

poolstring_0DEA86 |[S:19,E6][SW0:50]|

poolstring_0DEA8B |なに！[OP10][OP2D:F1]のちりょうほうを[N]\
みつけたのか！[OP10]では[N]\
宮殿のネビルさまのところへいけ[OP29:7B,2]|

poolstring_0DEAB9 |[OP4A:20,2,15][SW0:40]|

poolstring_0DEABF |ギ[ENT6:F][SW1:30]|

poolstring_0DEAC4 |べ[OP13:C]まて！[N]\
[OP2C:0]！[OP14:10][OP15][OP14:10][OP4A:20,2,12][SW0:F]|

poolstring_0DEAD9 |[SW1:F]|

poolstring_0DEADB |ョ[SW3:2C]|

poolstring_0DEADE |[OP15][OP10][OP15][OP2D:BF]公のやしきに[N]\
つかまっていたなかまを[OP10]たすけだしたところなの[OP10]とにかく[N]\
[OP2D:BF]公の[N]\
めにふれないところに[OP10]にがさないとね！[OP10][OP12][OP28:A0,4][SW2:28]|

poolstring_0DEB28 |[OP15][JOB:0,3][JOB:0,45][OP12][OP15][OP10][OP15]たのんだわよ！[OP10][OP47:11,6D,40][OP47:11,70,40][ENTF:A][OP49:92,4B]|

poolstring_0DEB48 |[OP28:92,EE][SW0:FF]|

poolstring_0DEB4D |[OP3A:AB,8E][SW0:FF]|

poolstring_0DEB52 |[JOB:1,94][OP4A:C,3,2][ENT8:2A][JOB:1,74][OP47:11,71,0][OP4A:C,2,31][S:1B][SW1:74]|

poolstring_0DEB6A |[OP30:67][OP10][OP13:C]やっと[N]\
でられましたね[OP10][OP12]私は[N]\
[OP2D:BC]へかえりますが[OP10]みなさんは[N]\
[OP2D:D7]をはなれて[OP10][OP12]すこしほとぼりを[OP10]さましたほうが[N]\
いいとおもいます[OP12][OP15][OP11]ちょっと[N]\
まって[JOB:1,F7]！[OP11]いったい[N]\
なんのために[N]\
[OP2D:BF]公を？[OP12][OP15][OP10][OP14:20][OP13:C][OP2D:BF]公の[N]\
おくがたさまは[OP2D:F1]の[N]\
いもうと[OP10]マチルダさまです[OP10][OP12]へいかには[N]\
お子さまが[OP10]いらっしゃら‥[OP14:5]‥[OP14:5]ないので[OP10][OP12]へいかに[N]\
もしものことがあれば[OP10]マチルダさまが女帝になる[OP10]‥‥そういうことです[OP10][OP12]それでは[N]\
また[N]\
あいましょう[OP12][OP15][OP47:11,71,40][ENTF:A][OP3B:AB,81][OP29:92,0][OP2B:A0][S:47,14][EVT:16]|

poolstring_0DEC68 |[ENTF:B][OP29:3F,0][OP28:54,11][SW3:F6]|

poolstring_0DEC72 |[OP29:3F,1][S:19,E6][SW0:FA]|

poolstring_0DEC7A |それは[N]\
気の[OP2D:B0]！[OP10]それがあれば[N]\
[OP2D:F1]への[OP10]のろいをうちやぶれるわ！[N]\
いそぎましょう！！[OP12][OP49:4C,ED]|

poolstring_0DECAB |いいところに[N]\
きてくれたわね！[OP10]この人たちを[N]\
[OP2D:D7]のそとに[OP10]つれていってくれないかな？[OP12][OP11][OP17][OP18]いいけど[FE]どういうわけ？[OP11][OP18]やばそうだね[FE]やめとく[OP17][OP19][SW0:FF]|

poolstring_0DECF8 |[SW3:21]|

poolstring_0DECFA |[OP15][OP10][OP15]‥‥だめか‥‥|

poolstring_0DED04 |なんでも[N]\
[OP2D:BE]の魔女に[N]\
そだてられた[OP10]娘が[N]\
いるそうじゃないか|

poolstring_0DED26 |[OP2D:BE]には[N]\
森の神シリルがすんでいて[OP10]月の女神エリスが[N]\
ときどきあそびにくるんだよ|

poolstring_0DED53 |[OP2A:B7][EVT:16][OP47:17,0,80][OP47:17,1,0][EVT:F][ENT5:0][OP47:17,1,C][EVT:B]|

poolstring_0DED69 |[OP29:3F,1][OP28:81,0][SW0:FD]|

poolstring_0DED71 |[OP29:81,1][S:73,D0][S:73,D1][OP10]きたものだなー[OP12][SW1:32]|

poolstring_0DED85 |[OP28:45,FF][SW1:59]|

poolstring_0DED8A |[OP11]オウル！[OP12][OP15][OP10]やっとかえってきおったか[N]\
[OP2C:0][OP10]わしは[N]\
もう死ぬ[OP10][OP12]おまえの[N]\
やくにたつかどうかは[N]\
しらんが[OP10]さいごに[N]\
むかしばなしをしてやろう[OP10][OP12]ある国に[N]\
ひとりの[N]\
あかんぼうがうまれた[OP10]そのこは[N]\
国のあとつぎじゃった[OP10]それゆえに命をねらわれた‥‥[OP14:90][OP15][ENTF:FE][OP4A:20,2,5][SW0:F]|

poolstring_0DEE16 |[SW1:8]|

poolstring_0DEE18 |ヴ[JOB:1,74][OP11]ああ[N]\
どうやって皇女さまを[N]\
おまもりすれば[OP11]よいのか‥‥こんばんにも[N]\
あんさつしゃどもが[OP11]このへやにしのびいってくるかも‥‥[OP11][OP12]おきさきさまが生きていらっしゃれば[OP11]どんなにか[N]\
こころづよかったことか[OP11][OP12][OP15][OP4A:6,1,30][JOB:1,74]なにも知らずに[N]\
ねむっていらっしゃる‥‥[OP11]おきさきさまにたくされた[N]\
この皇女さま[N]\
[OP11]私がなんとしても[N]\
まもりぬかねば！[OP11][OP12]‥‥やはり[N]\
あのほうほうしか‥‥[OP12][OP15][OP47:11,6B,0][OP4A:6,2,42][OP21:4A][OP20:3,42][OP21:0][ENTF:1]森の魔女よ[N]\
森の魔女よ！[OP11]私のところへ[N]\
きておくれ[OP11][OP12]ネコの[N]\
といきを[N]\
きくみみで[OP11]私のこえが[N]\
きこえたら[OP11][OP12]よるのカラスを[N]\
みつけるまなこで[OP11]私のすがたが[N]\
みえたなら[OP11][OP12]こずえをわたる[N]\
風よりはやく[OP11]私のところへ[N]\
きておくれ[OP11][OP12]森の魔女よ[N]\
森の魔女よ！[OP11]私のところへ‥‥[OP14:20][OP15][OP13:B]もうきとるよ！[OP12][OP15][OP47:11,6B,0][OP4A:6,1,10][OP4A:7,3,2][OP32][OP12][JOB:1,74][OP30:38][OP10][OP13:C]なにを[N]\
おどろいとる[OP10]じぶんでよんどいて！[OP10][OP12]この子の命を[OP10]まもってやればいいんじゃな？[OP12][OP15][OP47:11,6B,0][OP4A:6,2,11][OP32][OP4A:20,3,11][OP32][SW0:F]|

poolstring_0DEFEF |[SW1:47]|

poolstring_0DEFF1 |[OP12]あ[SW3:11]|

poolstring_0DEFF5 |ど[N]\
どうしてそれを？[OP12][S:74][OP10]あんたのうたは[N]\
ひとつぬけとるのよ[OP10]みにくくまがったそのはなで[OP10]私のねがいをかぎとったらってね[N]\
ヘッヘッヘッ！[OP10]じゃあ[N]\
この子は[N]\
あずかっていくよ[OP12][OP15][OP11][OP15]皇女さまを[N]\
つれていくきですか！[OP12][OP10]ねがいをいうのは[N]\
あんたのかってじゃが[N]\
[OP10]どうやってかなえてやるかは[N]\
わしのかってじゃ！[OP10]だいいち[N]\
命をまもるにはそれしかないわ[OP12][OP15][OP11][OP15]そんな！[N]\
それでは[OP2D:F1]が‥‥‥[OP12][OP10]やつらは[N]\
まよなかにやってくるよ[OP10]みえるようじゃの[N]\
この子のからだに[OP10]剣がつきささって‥‥[OP12][OP15][OP11][OP15]わかりました！[N]\
どうか[N]\
どうか[N]\
皇女さまを[OP11]よろしくおねがいします[OP12][OP15][OP47:11,6E,40][ENTF:A][OP47:11,6B,0][OP47:11,6C,0][OP4A:6,1,20][OP4A:7,3,2][OP33][ENTF:1B][SW1:74]|

poolstring_0DF12F |[OP11]ああ[N]\
まって！[OP12][OP15][OP30:64][OP10][OP13:C]まだ[N]\
なにかあるのかい？[OP12][OP15][OP11]この指輪を！[N]\
皇女のしるしです[OP11]それから[N]\
このかたのおなまえは[OP11][OP2C:0]さまです[OP12][OP15][OP10][OP15][OP13:C]そんなもの[N]\
ないほうが[OP10]この子のためじゃとおもうがの[OP10]では[N]\
もういくぞ！[OP12][OP15][OP47:11,6C,0][OP4A:7,3,2]ポポ[JOB:1,74][OP11]ああ[N]\
[OP2C:0]さま‥‥[OP12][OP15][OP4A:8,5,2][OP32][OP19][OP27][S:4A][OP20:2,E9][SW0:40]|

poolstring_0DF1CB |ギ[ENT9:F][SW1:10]|

poolstring_0DF1D0 |おい！[N]\
皇女はどうした！[OP12][OP11]いってしまわれた‥‥皇女さまはいってしまわれた‥‥[OP12][OP15][OP10][OP15]くそっ[OP12][OP15][OP47:11,6D,40][ENTF:1][OP11]ああ[N]\
[OP2C:0]さま‥‥[OP14:10][ENTF:FE][ENT8:FF][OP15][OP10][OP15][OP4A:20,4,40][ENT4:E2][SW0:F]|

poolstring_0DF225 |[SW1:14]|

poolstring_0DF227 |[S:47,12]あ[SW1:40]|

poolstring_0DF22D |ブネ[S:73,D4]にきけ！[OP10][OP14:30][OP15][OP14:60]しゃべりすぎたわ‥‥[OP10][OP14:40][OP15][OP47:11,6B,40][ENTF:A][OP12][OP11]‥‥オウル‥‥[OP29:76,5][OP4A:7,3,2]ポポ[OP4A:8,3,2]ポポ|

poolstring_0DF268 |[OP29:53,2][OP29:52,4][ENT8:1B][OP47:17,1,1D][EVT:B][JOB:1,74][OP30:61][OP10][OP13:C][OP2D:FB]の地下[OP2D:FA]を[OP10]かいめつさせたこんかいのはたらきまことに[N]\
みごとであった[OP10][OP12]さいきんの[N]\
じけんは[N]\
すべて[OP10]あやつらのしわざであった！[OP10][OP12]これで[N]\
みなが[N]\
あんしんして[OP10]くらせるというものだ！[OP10]では私から[N]\
ほうびをつかわそう[OP12][OP15][OP11][OP17][OP18]ぶき[OP11][OP18]ぼうぐ[OP11][OP18]金[OP3C][OP15][OP1C:0,FF,0]ツ[SW0:CE]|

poolstring_0DF309 |[SW0:CF]|

poolstring_0DF30B |[OP3B:26,84][OP10][OP15][OP13:C]では[N]\
さがってよいぞ[OP12][OP15][SW3:27]|

poolstring_0DF320 |[ENT5:4D][OP29:3F,1][OP28:52,11][SW0:FF]|

poolstring_0DF32A |[OP4A:6,1,4A][OP4A:20,2,EA][SW0:40]|

poolstring_0DF334 |ギ[ENTA:F][SW1:47]|

poolstring_0DF339 |[OP11]ゾ[S:F][ENTA:29]ご[SW2:29]|

poolstring_0DF342 |す[SW2:3B]|

poolstring_0DF345 |[OP25]1[SW1:2F]|

poolstring_0DF349 |[ENT5:0][OP47:17,1,C][OP28:54,5A][SW2:47]|

poolstring_0DF354 |[OP47:17,1,13][OP47:11,6B,0][SW2:47]|

poolstring_0DF35E |[OP28:45,EF][SW0:FF]|

poolstring_0DF363 |[OP28:76,55][ENT8:42][OP28:76,55][SW0:FF]|

poolstring_0DF36D |[OP2A:76][OP28:45,FF][ENT8:42][OP28:45,FF][SW0:FF]|

poolstring_0DF379 |[OP4A:20,2,22][SW0:F]|

poolstring_0DF37F |[SW1:11]|

poolstring_0DF381 |[OP2C:14]！[N]\
[OP2C:15]！！[OP11][OP12][OP14:20]‥‥そう‥‥[OP12]私たち[N]\
おわかれなのね‥‥[OP11][OP12]もう私は[N]\
この森にいては[N]\
いけないのね[OP12][OP15][OP47:11,6C,0][OP47:11,6D,0][OP4A:7,3,2][OP48][OP34][OP4A:8,3,2][OP48][OP34][OP4A:20,3,10]ヨ[SW0:F]|

poolstring_0DF3D6 |[SW1:47]|

poolstring_0DF3D8 |[OP11]ダ[SW0:47]|

poolstring_0DF3DC |[OP11]ヂ[SW0:4A]|

poolstring_0DF3E0 |[ENT7:1]゛[OP4A:8,1,F4][OP4A:9,1,F4][OP4A:A,1,F4][OP4A:C,1,F4][OP4A:D,1,F4][OP4A:E,1,F4][OP4A:F,1,F4][OP4A:10,1,F4][OP4A:11,1,F4][OP4A:12,1,F4][OP4A:20,3,EF]ャ[SW0:40]|

poolstring_0DF412 |ギ[EVT:F][SW1:4A]|

poolstring_0DF417 |[OP20:1,30][ENTF:1][OP11][OP2C:14]！[N]\
[OP2C:15]！！[OP11][OP12]‥‥みんな‥‥‥[OP2D:F9]‥‥[OP11][OP12]さようなら！[OP14:20][OP28:4F,EE][SW1:73]|

poolstring_0DF442 |[OP2B:A0][S:47,F][OP29:4F,0][SW1:73]|

poolstring_0DF44C |パトリックさまの[N]\
おやしきのまわりを[OP10]あやしいやつらが[N]\
うろついていたんだ|

poolstring_0DF471 |[OP47:17,1,6][OP28:45,D][SW3:30]|

poolstring_0DF47A |[ENT5:44][EVT:B][40][OP4B]|

poolstring_0DF480 |[ENT8:A][OP28:45,FF][EVT:B][40][OP4B]|

poolstring_0DF489 |このまちは[N]\
下水が[N]\
かんびされているけど[OP10]そこは[N]\
[OP2D:F0]や[N]\
はんざいしゃの[OP10]すみかに[N]\
なってしまっているの|

poolstring_0DF4BF |ここは[N]\
[OP2D:D7]の首都ﾒﾙﾋﾞﾙ[OP10]でも[N]\
[OP2D:B3]や[OP2D:B1]にくらべると[OP10]いまいち[N]\
ぱっとしないんだよなー|

poolstring_0DF4F2 |[OP28:54,11][SW3:2E]|

poolstring_0DF4F7 |[OP2D:F1]が[N]\
ごびょうきだそうだ[OP10]しんぱいじゃ‥‥|

poolstring_0DF50D |このまちのほこりは[N]\
なんといっても[OP10]世界一の[N]\
としょかんじゃ！|

poolstring_0DF52F |まちの南がわにある[OP2D:FA]は[OP10]海神ウコムをまつっている[OP10]城のひだりには[N]\
神の父[N]\
光の王[OP10]ｴﾛｰﾙの[OP2D:FA]がある|

poolstring_0DF56F |ざいむだいじん[N]\
パトリックのやしき|

poolstring_0DF580 |[OP3A:AA,1][SW3:13]|

poolstring_0DF585 |どう[N]\
げんき？[OP10][OP28:45,66][SW3:46]|

poolstring_0DF592 |[OP28:53,3][SW3:24]|

poolstring_0DF597 |‥‥まずいところに[N]\
きたわね‥‥[OP12][OP11][OP17][OP18]どうかしたのかい？[OP11][OP18]まずいなら[FE]かえる[OP17][OP19][SW0:FF]|

poolstring_0DF5C3 |[SW3:47]|

poolstring_0DF5C5 |[40][OP4B]|

poolstring_0DF5C7 |[OP10]おもしろい人ね！|

poolstring_0DF5D1 |[OP15][OP10][OP15][OP3A:2C,87][SW3:41]|

poolstring_0DF5D9 |私[N]\
ウソつきって[N]\
だいきらいなの！[OP10][OP12]あなたの[N]\
いままでのどりょくを[OP10]すべて[N]\
むだに[N]\
してあげるわ[OP10][OP14:10][OP15][OP47:17,0,80][OP47:17,1,0][EVT:F][ENT8:0][OP14:10][ENT8:FF][OP1F:0,60][EVT:20][OP47:17,0,80][OP47:17,1,F][EVT:F][JOB:1,74]ってね！[N]\
じょうだんよ！[OP10][OP12]でも[N]\
もういちどやったら[N]\
ほんとうにやるわよ[OP3B:2C,88]|

poolstring_0DF658 |[OP15][OP29:53,3][OP10][OP15][OP2C:1A]は[N]\
[OP2D:BF]の地下に[OP10]とらわれてるみたい[OP10][OP2D:BF]のまちの[N]\
みぎうえの[N]\
ただのみんかが[OP10]地下への[N]\
いりぐちに[N]\
なってるわ[OP10][OP12]私は[N]\
れんらくのために[N]\
ここをはなれられないの[OP10][OP2C:1A]の[N]\
生死をたしかめて！[OP10][OP12]もし[N]\
死んでいたら‥‥|

poolstring_0DF6D4 |たのんだぞ！[OP10]東の風あめを[N]\
わすれるな！|

poolstring_0DF6EA |100ねんほどまえに[N]\
[OP2D:BB]城を[N]\
[OP2D:C8]にうばわれていらい[N]\
このまちが[N]\
[OP2D:D7]ぼうえいの[OP10]さいぜんせんなのだ！[OP10][OP12]おかげで[N]\
[OP2D:BF]公は[N]\
[OP2D:D7]でもっとも[OP10]力のある[N]\
きぞくだよ|

poolstring_0DF73F |このあいだ[N]\
北のそらが[N]\
まっかだったのよ！[OP10]あちらは[N]\
[OP2D:BB]城の[N]\
あるあたり‥‥|

poolstring_0DF768 |なんですか[N]\
あなたは？[OP10]おかえりください[OP28:A0,5][SW0:FF]|

poolstring_0DF781 |[OP12][OP11][OP17][OP18]かえる[OP11][OP18]かえらない[OP17][OP19][SW0:FF]|

poolstring_0DF793 |[SW0:FF]|

poolstring_0DF795 |[OP15][OP10][OP15]どうしても[N]\
おかえりいただけないのですか？[OP12][OP11][OP17][OP18]やっぱり[FE]かえる[OP11][OP18]ぜったい[FE]かえらない[OP17][OP19][SW0:FF]|

poolstring_0DF7C9 |[SW0:FF]|

poolstring_0DF7CB |[OP15][OP10][OP15]そうですか‥‥しかたありません[OP12][OP15][OP4A:C,2,42][OP30:4A][OP20:3,E3][SW0:0]|

poolstring_0DF7EA |[ENTF:1]|

poolstring_0DF7EC |[OP47:11,71,0][OP4A:C,1,31][JOB:1,74][OP47:11,71,40][OP47:15,FB,3]|

poolstring_0DF7FF |[OP13:B][JOB:1,93][OP28:54,34][SW0:FF]|

poolstring_0DF809 |[OP10][OP12]中からこえがする‥‥[OP10][OP12]おれたちゃ[N]\
か‥‥[OP10]おれたちゃ[N]\
か‥‥[OP28:54,44][SW0:FF]|

poolstring_0DF830 |[OP12][OP15][OP11][OP17][OP18]ほっとく[OP11][OP18]力ずくで[FE]あける[OP3C][OP19][SW0:FF]|

poolstring_0DF848 |[SW0:FF]|

poolstring_0DF84A |[OP15][OP4A:20,1,21][ENTF:1][ENT5:20]|

poolstring_0DF853 |2どめは[N]\
ゆるさないって[N]\
いったのに！[OP10][OP14:10]バカ！！[OP14:10][EVT:1C]|

poolstring_0DF871 |[OP28:53,0][SW3:43]|

poolstring_0DF876 |[OP30:CC][OP10][OP13:C]‥‥のろいを‥‥[OP14:5][OP15][OP14:20][OP11]ん？[N]\
いまなにか[N]\
きこえたような‥‥[OP12][OP15][OP10][OP13:C]‥‥に[N]\
[OP2D:FB]の[OP10]くろきのろいを‥‥[OP14:20][OP15][OP11]だれかが[N]\
のろいを[N]\
かけてるみたいだ！[OP11]いったい[N]\
だれに‥‥[OP12]いや[OP11]いまは[N]\
それどころじゃない！[OP11]いっこくもはやく[N]\
[OP2D:B1]へ！[OP12][OP15][SW3:43]|

poolstring_0DF8F7 |[ENT5:39][SW1:94]|

poolstring_0DF8FB |[OP28:76,6F][SW0:FF]|

poolstring_0DF900 |[OP3A:28,2][SW0:FF]|

poolstring_0DF905 |[OP28:A9,0][SW0:FF]|

poolstring_0DF90A |[S:19,EC][SW3:45]|

poolstring_0DF90F |[OP47:17,1,6][EVT:B][OP11][OP2D:C6]の[OP2D:FA]に[N]\
はいるために[OP11][OP2D:EC]が[N]\
ひつような[JOB:1,F6][OP11]なんとかして[JOB:1,F7]！[OP12][OP10]よくきたな[N]\
[OP2C:0]よ[OP10]私は[N]\
森の神シリルだ[OP10]なぜ[N]\
[OP2D:FA]にいくひつようがある？[OP12][OP15][OP11][OP15][OP17][OP18]なんとなく[OP11][OP18][OP2D:B0]をえるため[OP11][OP18]皇帝をすくうため[OP17][OP19][SW0:FF]|

poolstring_0DF989 |[SW0:FF]|

poolstring_0DF98B |[SW1:6F]|

poolstring_0DF98D |[OP28:54,11][SW1:BB]|

poolstring_0DF992 |[OP49:79,B7]|

poolstring_0DF995 |[OP28:53,44][SW0:FF]|

poolstring_0DF99A |[OP3A:AB,1][SW0:FF]|

poolstring_0DF99F |[OP2C:1A]を[N]\
助けだしてくれたのね[N]\
[OP2D:F9][OP12]|

poolstring_0DF9B2 |[OP15][OP10][OP15]‥‥じつはね[N]\
ともだちが[N]\
[OP2D:BF]の地下に[OP10]つかまってるのよ‥‥[OP2C:1A]っていうんだけど‥‥[OP10]それで[N]\
助けだすさくせんを[N]\
ねっていたのよ[OP12][OP11][OP17][OP18]きゅうしゅつさくせんに[FE]さんかする[OP11][OP18]きかなかったことにしよう[OP17][OP19][SW0:FF]|

poolstring_0DFA1F |[SW2:27]|

poolstring_0DFA21 |[OP15][OP10][OP15]そうしてくれると[N]\
たすかるわ[40][OP4B]|

poolstring_0DFA34 |[EVT:16][OP28:74,78][SW0:FF]|

poolstring_0DFA3B |[ENTF:FE][ENT7:7][OP47:17,1,1E][EVT:B]|

poolstring_0DFA45 |[OP28:74,3][SW0:26]|

poolstring_0DFA4A |[OP28:74,2][SW0:2]|

poolstring_0DFA4F |[OP28:74,0][SW0:1]|

poolstring_0DFA54 |[OP28:48,EE][SW0:0]|

poolstring_0DFA59 |[OP28:85,D][SW0:26]|

poolstring_0DFA5E |[OP47:11,72,0][OP4A:D,5,2][OP20:28,41][OP30:4A][OP20:4,E4][SW0:0]|

poolstring_0DFA70 |[SW0:F]|

poolstring_0DFA72 |[SW1:30]|

poolstring_0DFA74 |7[OP13:C]東の[N]\
[OP2D:D9]に[OP2D:F0]が[OP10]すみついたようです[OP10]ようすを[N]\
みてまいります[OP12][OP15][OP10]ふたりでか？[N]\
いかんいかん！[OP10]だいいち[N]\
としごろの娘の[N]\
することでは[N]\
なかろう[OP12][OP15][OP13:C]わが国は女も戦うのが[OP10]でんとうで[N]\
ございます[OP10][OP12]それに[N]\
[OP2C:0]の[OP10]くんれんでもあります[OP12][OP15][OP10]ふむ[N]\
しかたないの[OP10][OP12]おい[N]\
おまえたち[OP10][OP2C:E]と[N]\
いっしょにいけ！[OP12][OP15][OP30:58][OP13:D]はっ！[OP12][OP15][OP29:85,E][OP2A:A0][S:46,34][OP2A:A0][S:46,35][OP47:11,72,0][OP4A:D,1,31][OP4A:C,2,42][OP21:4A][ENTB:2][OP33][OP21:4A][OP20:4,E4][SW0:0]|

poolstring_0DFB47 |[SW0:F]|

poolstring_0DFB49 |[SW1:47]|

poolstring_0DFB4B |[OP11]ビ[S:47,11]ド[S:47,11]バ[40]|

poolstring_0DFB56 |ここから生きて[N]\
にげなさい！[OP11]母上こそ[N]\
おにげください[OP12][OP15][OP10][OP15][OP10]私は[N]\
おとうさまと[N]\
いっしょにいます|

poolstring_0DFB8C |[OP28:48,EE][SW0:6]|

poolstring_0DFB91 |[OP28:85,EE][SW0:7]|

poolstring_0DFB96 |[JOB:3,76][OP4A:8,1,71][OP4A:9,1,81]|

poolstring_0DFBA1 |けいびは[N]\
ばんぜんです[OP10][S:73,24]いっぴき[N]\
とおしはしません！|

poolstring_0DFBBE |東の[N]\
[OP2D:D9]に[N]\
[OP2D:F0]が[N]\
いるわ[OP10]やっつけに[N]\
いきましょう[OP12][OP15][OP2A:A0][S:46,8][OP29:48,E][OP47:11,72,40]|

poolstring_0DFBE8 |[OP3A:31,1][SW1:A0]|

poolstring_0DFBED |[OP29:74,1][OP29:3F,1][OP47:11,25,0][OP47:11,26,0]|

poolstring_0DFBFB |[ENTF:F1][ENT6:17][OP28:74,34][SW1:74]|

poolstring_0DFC04 |[OP47:15,F6,ED][OP47:15,F7,3D][OP47:11,A9,83][ENTF:E5]|

poolstring_0DFC12 |[OP2D:D3]の中には[OP10]でっかいピラミッドが[N]\
あるんだよ！|

poolstring_0DFC2B |[OP2D:C5]では[N]\
船が[N]\
海賊におそわれるそうねこわくて[N]\
のれないわ|

poolstring_0DFC4B |[OP3B:15,81]この島には[N]\
[OP2D:C1]というまちもあるよ|

poolstring_0DFC60 |[ENT6:2F][JOB:1,74][S:19,E1][SW0:FF]|

poolstring_0DFC6A |[OP29:5A,F][OP29:8A,0][EVT:16]|

poolstring_0DFC72 |[OP29:3F,1][OP28:82,0][SW1:3A]|

poolstring_0DFC7A |[OP29:82,1][S:73,D0][S:73,D1][OP10]きたものだなー[OP12][SW1:3B]|

poolstring_0DFC8E |[JOB:0,6E][JOB:0,70][SW0:71]|

poolstring_0DFC96 |ここの[N]\
トカゲさんは[N]\
いい人[N]\
ばっかりよ！|

poolstring_0DFCAC |[OP2D:D3]にすむトカゲは[N]\
にんげんぎらいだ[OP10]私は[N]\
ここのトカゲを[N]\
つうじて[OP10]いろんなものを[N]\
とりひきしているのさ|

poolstring_0DFCE2 |[OP3B:15,82]この島の[N]\
ほとんどが[N]\
[OP2D:D3]でおおわれているあの[N]\
トカゲたちは[N]\
ゲッコ族といって[OP10]もともとは[N]\
そこに[N]\
すんでいたんだ|

poolstring_0DFD20 |[OP3A:33,4][SW1:5F]|

poolstring_0DFD25 |[OP2C:0]さま！[N]\
さがしましたぞ[OP10][OP12][OP2C:16]さまが[N]\
軍を[N]\
ひきいて[OP10][OP2D:F5]さまのすむ[N]\
[OP2D:B6]へ[OP10]おしよせたのです[OP10][OP12][OP2D:F6]さまも[N]\
[OP2C:16]さまと[OP10]一戦まじえるかくご[OP10]このままでは[N]\
[OP2D:D8]は[N]\
ぶんれつです！[OP10][OP12]これを[N]\
とめられるのは[N]\
[OP2D:FC]である[OP10][OP2C:0]さまをおいて[N]\
ほかにございません[OP10]なにとぞ[N]\
ご助力を！！|

poolstring_0DFDB7 |[OP29:3F,1]ここまで[N]\
くるとは[N]\
おろかな‥‥[OP10][OP12]われら[N]\
サルーインさまの[N]\
ミニオンが[OP10]おもいしらせてくれようぞ！[OP12][OP11][OP17][OP18]にげる[OP11][OP18]戦う[OP17][OP19][SW0:FF]|

poolstring_0DFDFC |[SW0:FF]|

poolstring_0DFDFE |[OP29:3F,3][OP29:3D,2][OP1F:F6,15]|

poolstring_0DFE07 |おまえたちとは[N]\
戦わないように[OP10]ボスに[N]\
いわれてるぞ|

poolstring_0DFE22 |[OP28:74,24][SW0:6]|

poolstring_0DFE27 |[OP2D:F7]さま[N]\
マリアさまは[N]\
われわれが[OP10]おまもりします|

poolstring_0DFE40 |[OP28:74,24][SW0:6]|

poolstring_0DFE45 |[OP2D:F0]どもには[N]\
いっぽたりとも[OP10]足を[N]\
ふみいれさせは[N]\
しません！|

poolstring_0DFE65 |[OP28:B0,0][SW3:F7]|

poolstring_0DFE6A |[OP28:B1,C][SW3:F7]|

poolstring_0DFE6F |わしに[N]\
かまわんでくれ‥‥|

poolstring_0DFE7C |[ENTF:F1][ENT8:13][OP28:74,34][SW1:74]|

poolstring_0DFE85 |[OP47:15,F6,ED][OP47:15,F7,3D][OP47:11,A9,83][ENTF:E5]|

poolstring_0DFE93 |ここは[N]\
ﾛｰｻﾞﾘｱ王国の首都[OP10]ｸﾘｽﾀﾙｼﾃｨである|

poolstring_0DFEBE |お城の[N]\
ひだりにあるのが[OP10]大地の女神ﾆｰｻの[OP2D:FA]よ|

poolstring_0DFEDF |お城の[N]\
みぎにあるのが[OP10]戦士の神ﾐﾙｻﾞの[OP2D:FA]さ|

poolstring_0DFEFD |[OP2D:C8]が[N]\
大きくなるにつれ[OP10]このまちも[N]\
おおきくなっていく[OP10][OP2D:C8][N]\
ばんざい！|

poolstring_0DFF23 |まちの南には[N]\
クリスタルレイクという[OP10]それは[N]\
うつくしい湖が[N]\
ひろがっているわ|

poolstring_0DFF4C |[OP2C:17][OP2D:F8]の[N]\
まっくろなよろいって[OP10]かっこいいなー[OP10]それに[N]\
スッゴク[N]\
つよいんだよー|

poolstring_0DFF75 |ここから北は[N]\
かんそうちたいだ[OP10][OP2D:C8]の力も[N]\
なかなか[N]\
およばないところだ|

poolstring_0DFF9B |ごびょうきの[N]\
王さまに[N]\
かわって[OP10]皇太子の[N]\
[OP2C:17][OP2D:F8]が[OP10][OP2D:C8]を[N]\
おさめておられる|

poolstring_0DFFC7 |戦に[N]\
なるかもしれねえってよ！[OP10]どことだって？[OP10][OP12][OP2D:CA]あたりじゃねえのか|

poolstring_0DFFEC |[OP3A:2B,4][SW0:FF]|

poolstring_0DFFF1 |[OP28:40,FF][SW0:3E]|

poolstring_0DFFF6 |[OP11]こちらに[N]\
私の[3F]|