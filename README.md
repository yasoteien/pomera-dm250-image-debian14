# pomera-dm250-image-debian14（ポメラ DM250 用の Debian 14 の SD イメージ・テスト版）

**📖 マニュアル（無料の PDF、約 39MB）: [ポメラ DM250 を Debian で 100 倍活用する本](https://github.com/yasoteien/pomera-dm250-book/releases/latest)**。SD カードの作り方から、執筆、MIDI、ゲーム、カーネルの仕組みまでを、必要な所だけ引けるようにまとめています。

キングジムのポメラ DM250（日本版）で Debian 14（forky）を動かすための、SD カードのイメージのテスト版です。SD カードに書き込んで挿し、電源を入れれば起動します。

**普段使いには、安定版の Debian 13 版を使ってください:** https://github.com/yasoteien/pomera-dm250-image/releases/latest

- 中身: Debian 14（forky、armhf。開発中の testing）、独自にビルドした Linux カーネル 7.3.11（LTS〔長期サポート〕版の Linux 7.3 ＋ DM250 用のパッチ。Debian 13 版と同じ pomera-kernel）と U-Boot、日本語の表示と入力（ja_JP.UTF-8・日本語のフォント・Mozc 3.35・DM250 の JIS 配列。XFCE と fbterm のどちらも半角/全角と Ctrl+Space で切り替え）、XFCE、FDTP 1.22（文章を書くためのツール。Debian 14 用にビルドし直した物。推奨設定を適用済み）、pomera-stock（本体の純正エディタと ATOK を Debian のコンソールから使うためのパッケージ。純正のファイルは含みません）。
- Debian 14 の armhf 版には Mozc が無いため、Mozc 3.35（mozc-server・ibus-mozc・uim-mozc・設定画面・候補ウィンドウ）を独自にビルドして収録しています。
- ssh の鍵交換は、既定で耐量子暗号（PQC）の方式だけに限定しています（下の「耐量子暗号（PQC）の既定の設定」）。
- おまけ: `rmp-jukebox`（USB の外部 MIDI 音源で MIDI・RCP などの曲を再生するプレーヤー）、`tenmaho2`・`tenmaho3`・`tenmaho4`・`tenmaho5`・`tenmaho6`（ゲームの試作版）。SD イメージにのみ収録しています（下の「おまけ」）。
- 対象は **DM250 の日本版だけ**です。US 版（DM250US）・DM200 では使わないでください。
- 本体の内蔵メモリ（eMMC）には、既定では書き込みません（読み書き可能にした時だけ、文書の領域に書き込みます。下の「内蔵メモリの文書を読み書き可能にする」）。SD カードを抜けば、本体の純正のソフトで起動します。
- テスト版です。下の「テスト版について」と「免責」を読んでから使ってください。

バージョン: 2026.12.26（Release: https://github.com/yasoteien/pomera-dm250-image-debian14/releases/tag/v2026.12.26 ）

この Debian 14 テスト版は、SD カードに書き込んで起動する確認をまだ実機で行っていません（Debian 13 版は、確認用のイメージを使って実機で確認しています）。問題があった場合は、[Debian 13 版](https://github.com/yasoteien/pomera-dm250-image/releases/latest)を使ってください。

## テスト版について

- Debian 14 はまだ開発中（testing）です。Debian の testing には、セキュリティ更新がすぐには届きません（Debian の安定版と同じ速さでは届きません）。
- Debian 14 は正式リリースまで毎日のように変わります。`apt` で更新すると、ここに書いていない問題が新しく出たり、ある日突然動かなくなったりする事があります。
- 毎日の執筆に使う SD カードには、Debian 13 版（https://github.com/yasoteien/pomera-dm250-image ）を使ってください。テスト版は、予備の SD カードに書き込んで試す使い方を想定しています。
- 実機で確かめた事と、残っている問題は、下の「既知の問題・注意事項」にあります。
- 正式リリースまでに、中身や既定の設定が変わる事があります。

## 免責

- これはテスト版です。動作・品質・特定目的への適合性は保証しません（無保証です）。使うのは自己責任でお願いします。
- これを使って、ポメラの本体・SD カード・データに不具合や損失が起きても、私（yasoteien）は責任を負いません。
- キングジム、Debian プロジェクト、および ichinomoto 氏の DM250 用 Debian 13 イメージとは関係のない、非公式のイメージです。各所に問い合わせないでください。

## 必要なもの

- **8GB 以上の microSD カード**（4GB のカードには書き込めません）。書き込むとカード内のデータはすべて消去されます。
- SD カードを読み書きできる PC（Windows・Mac・Linux のどれか）。
- Release の `pomera-dm250-forky-test-2026.12.26.img.xz` と `SHA256SUMS`。

## ダウンロードしたファイルを検証する（SHA-256）

`SHA256SUMS` には、`.img.xz`（ダウンロードするファイル）と、それを展開した `.img` の 2 行があります。ダウンロードした `.img.xz` のハッシュ値が、`SHA256SUMS` の `.img.xz` の行と同じ事を確認してください。

- Windows（PowerShell）: `Get-FileHash .\pomera-dm250-forky-test-2026.12.26.img.xz -Algorithm SHA256`
- Mac: `shasum -a 256 -c --ignore-missing SHA256SUMS`
- Linux: `sha256sum -c --ignore-missing SHA256SUMS`

（`--ignore-missing` は、ダウンロードしていない `.img` の行をスキップするためです。）このバージョンのハッシュ値は次のとおりです。

```
ecaf74039bbe14a786e130466423804cca0cd017585600588aaa040c54bb1f75  pomera-dm250-forky-test-2026.12.26.img.xz
db71d78407a6ce6fc28fac82aecff8d780edbc5e3edb9ac1f37346a55c4e1768  pomera-dm250-forky-test-2026.12.26.img
```

## SD カードへの書き込み方法

### いちばん簡単な方法（Windows・Mac・Linux 共通）: Raspberry Pi Imager

Raspberry Pi Imager（https://www.raspberrypi.com/software/ ）は `.img.xz` を展開せずにそのまま書き込めます。

1. Raspberry Pi Imager をインストールして起動します。
2. 「デバイス」は選ばなくてかまいません（「No filtering」等のままで問題ありません）。
3. 「OS を選ぶ」の一覧のいちばん下の **「カスタムを使う」（Use custom）** を選び、ダウンロードした `pomera-dm250-forky-test-2026.12.26.img.xz` を選びます。
4. 「ストレージを選ぶ」で、書き込む SD カードを選びます。**容量と名前を見て、ほかのディスクを選んでいない事を確認してください。**
5. 「OS のカスタマイズ（設定を編集する）」が表示されたら **「いいえ」** を選びます（このイメージは初回起動でユーザー名とパスワードを設定するため、Imager の設定は使いません）。
6. 書き込みと検証（ベリファイ）が終わったら、SD カードを取り出します。

### Linux で dd を使う方法

```
lsblk                          # SD カードのデバイス名（例: /dev/sdX）を容量で確認する
xz -dc pomera-dm250-forky-test-2026.12.26.img.xz | sudo dd of=/dev/sdX bs=4M conv=fsync status=progress
```

### Mac で dd を使う方法

`xz` は Homebrew 等でインストールしてください（`brew install xz`）。

```
diskutil list                  # SD カードのデバイス名（例: /dev/diskN）を容量で確認する
diskutil unmountDisk /dev/diskN
xz -dc pomera-dm250-forky-test-2026.12.26.img.xz | sudo dd of=/dev/rdiskN bs=4m conv=fsync
diskutil eject /dev/diskN
```

**注意: dd の `of=` の出力先を間違えると、そのディスク（PC の内蔵ディスクを含む）のデータが消去されます。** 例の `sdX`・`diskN` はそのまま入力せず、必ず自分の SD カードのデバイス名に置き換えてください。迷う時は Raspberry Pi Imager を使ってください。

## 初回起動

SD カードを DM250 に挿し、電源を入れます。

1. 独自の U-Boot で起動し、初回起動では **SD カードの空き容量全体へ `/` パーティションが拡張され、末尾に swap（1GiB）が作成されます**（ハイバネート用イメージの保存先。普段は使いません。下の「メモリと swap」）。数十秒かかる事があります。
2. 日本語の画面で、次の項目を設定します。
   - ユーザー名とパスワード（**初期パスワードは設定されていません**。ここで設定したパスワードだけが有効です。下の「パスワードと root」）
   - Wi-Fi に接続するか（接続する時は nmtui の画面が出ます。下の「既知の問題・注意事項」）
3. 内蔵メモリ・純正辞書・純正エディタの設定が自動で行われます（6 分ほど）。完了するまで電源を切らないでください。
4. 終わるとログイン画面になります。ログインした後、`pomera` で純正エディタ、`fdtp` で FDTP、`startx` で XFCE、`fbterm` で日本語対応ターミナルが起動します（`fbterm` の中からは `startx` できません。`exit` で終了してから実行してください）。

初回ログインの直後に、USB オーディオ機器のログ（`usb_set_interface failed (-110)`）が画面に出る事があります。音は普通に出ます。

初回起動は、信頼できる Wi-Fi で行い、推測されにくいパスワードを設定してください。終わったら、電源に接続して、まずパッケージを更新してください（下の「更新」）。

### 本体の内蔵メモリと純正辞書（日本版 DM250 のみ）

初回起動でユーザーを作成した後、本体の内蔵メモリを **読み取り専用** でマウントして文書を読めるようにし、純正の電子辞書と ATOK の固有名詞を Mozc に取り込みます。続けて、純正エディタと ATOK を本体から読み取り、SD カードに保存します（いずれも自動実行・操作不要）。日本版 DM250 である事を確認してから行い、確認できない時（ほかの機種・内蔵メモリが読めない等）は何もせず、ログインの時に案内を出します。

- 取り込んだ後の SD カードには、ATOK の固有名詞のコピー（Mozc の辞書）と、純正エディタ・ATOK・電子辞書・フォントのコピー（`/var/lib/pomera-stock`、約 175MB）ができます。**その SD カードやコピーを第三者に配布・譲渡しないでください。**
- 既定では、本体の内蔵メモリには書き込みません。
- **Debian 14 テスト版では、この内蔵メモリのマウントと、純正辞書・ATOK の固有名詞の取り込み、純正エディタの設定を、まだ実機で確認していません**（仕組みは Debian 13 版と同じです）。

自動で設定できなかった時は、ログインの時にその旨を案内します。内蔵メモリと純正辞書は `sudo fdtp-pomera-setup` で設定できます。質問にはそのまま Enter を押して既定値を選んでください（このイメージの推奨設定になっています）。純正エディタと ATOK は `sudo pomera-stock-setup` で設定できます。

#### 内蔵メモリの文書を読み書き可能にする

既定は読み取り専用です。読み書き可能に切り替えると、Debian で編集した文書を本体の純正のソフトで開けます。切り替えるには、すべてのアプリで内蔵メモリのファイルを閉じた状態で、次のコマンドを実行してください。すぐに切り替わり、再起動後もこの設定が維持されます。

```
sudo sh /usr/share/fdtp/pomera/pomera_mount_internal.sh persist rw
```

- 書き込み中に電源が切れたり、本体がフリーズしたりすると、ファイルやファイルシステムが破損する事があります。大事な文書は、先にバックアップを取っておいてください。
- 起動時に、前回の書き込みが正常に終わっていない状態が残っていた時だけ、`fsck.fat -n` でチェックします。自動では修復しません。問題が見つかった時は読み取り専用でマウントし、ログインの時に通知します。

読み取り専用に戻すには、同じく内蔵メモリのファイルを閉じた状態で、次のコマンドを実行してください。

```
sudo sh /usr/share/fdtp/pomera/pomera_mount_internal.sh persist
```

この設定は `sudo fdtp-pomera-setup` でも変更できますが、Wi-Fi の省電力や辞書など、ほかの設定もまとめて質問されます。選択を誤るとほかの設定まで既定から変わってしまうため、内蔵メモリの設定だけを変更する時は、上のコマンドを使ってください。

## 使い方のポイント

### 電源ボタン・蓋とハイバネート

- **電源ボタンを短く押すか、蓋を閉じると、サスペンド（一時停止）します。** 電源ボタンを押すか蓋を開けると、復帰します。サスペンドの間もバッテリーを少しずつ消費します。
- **電源ボタンを長押しすると、強制的に電源が切れます（非常時のみ）。** 保存していない文書は失われ、ファイルが壊れる原因にもなります。通常は `sudo poweroff` か、XFCE のログアウト画面で電源を切ってください。
- **ハイバネートは、XFCE のログアウト画面か、`systemctl hibernate` で行います。** メモリの内容を SD カード末尾の swap に書き込んでから電源を切ります。電源を入れると、元の状態に戻ります。バッテリーを消費せずに作業を中断したい時に使います。
- メモリがほぼいっぱいの時は、ハイバネートに失敗する事があります。その場合は電源が切れず、元の画面に戻ります。
- **Debian 14 テスト版では、ハイバネートをまだ実機で確認していません**（仕組みは Debian 13 版と同じです）。

### 無変換キーとの組み合わせ

DM250 のキーボードには PageUp・PageDown・Home・End のキーがありません。これらのキーの入力と画面の明るさの調整は、無変換キーを押しながら、対応するキーを押して行います。

| キー | 動作 |
|---|---|
| 無変換+↑ | PageUp |
| 無変換+↓ | PageDown |
| 無変換+← | Home |
| 無変換+→ | End |
| 無変換+F1 | 画面を暗くする |
| 無変換+F2 | 画面を明るくする |

無変換キーを単独で押した時は、そのまま無変換キーとして動作します。

### GPU のサスペンドとバッテリー

GPU がサスペンドするまでの時間を、0.2 秒から 15 分に変更しています。キー入力の後に FDTP の応答が止まるのを防ぐためですが、その分バッテリーの消費が増えます。DM250 で Debian を動かすと純正のソフトよりバッテリーの消費が多いため、バッテリーの駆動時間を優先したい場合は、次のコマンドを実行してから再起動してください（元の 0.2 秒に戻ります）。

```
sudo rm /etc/udev/rules.d/91-pomera-gpu.rules
```

15 分に戻すには、次のコマンドを実行してから再起動してください。

```
echo 'ACTION=="bind", SUBSYSTEM=="platform", KERNEL=="10090000.gpu", ATTR{power/autosuspend_delay_ms}="900000"' | sudo tee /etc/udev/rules.d/91-pomera-gpu.rules
```

### メモリと swap

DM250 のメモリ（RAM）は 1GB です。このイメージでは、通常の swap にメモリの一部を圧縮する zram（384MB、lzo-rle）を採用しています。圧縮により、実質およそ 200MB 分のメモリ増に相当します。

- SD カードへの swap は極端に遅く、メモリ不足の時に本体がフリーズする事がありました。zram を使うと、メモリ不足でも動作が極端に遅くなりません。
- それでもメモリが足りない時は、本体がフリーズする代わりに、アプリが強制終了されます。
- SD カード末尾の swap（1GiB）は、ハイバネートの時だけ使います。

### PC とのファイル受け渡し（SD カードの FAT パーティション）

SD カードの第 1 パーティション（FAT32、1GiB、ラベルは POMERA）は、PC とのファイル受け渡し用です。SD カードを PC に挿すと、このパーティションが認識されます。Debian からは、次のコマンドでマウントします（起動時には自動でマウントしません）。

```
sudo mkdir -p /mnt/sd
sudo mount -o uid=$(id -u),gid=$(id -g) /mnt/sd
```

使い終わったら、`sudo umount /mnt/sd` でアンマウントしてください。SD カードを抜く時は、電源を切ってから抜いてください。

### コンソールの表示言語

ログインした直後のコンソールでは日本語を表示できないため、表示言語を英語にしています。日本語は `fbterm` 上か、`startx` で起動した XFCE 上で表示されます。日本語の入力（Mozc）は、どちらでも半角/全角キーか Ctrl+Space で切り替えます。

### パスワードと root

- root のアカウントはロックしています。管理者の操作は、初回起動で作成したユーザーで `sudo` を使います（パスワードを聞かれます）。
- **パスワードを忘れると、ログインも `sudo` もできなくなります。** その時は、イメージを書き込み直してください。ホームディレクトリの文書は Linux のパーティション（ext4）にあり、Windows・Mac からは直接開けません。書き込み直す前に、Linux の PC に SD カードを挿して文書をコピーしてください。

### 収録している主なソフトウェア

- 文章を書く: FDTP、pomera-stock（純正エディタ）、vim、emacs、nkf
- ネットワーク: NetSurf（ブラウザ）、curl、wget、git、rsync、ssh、cifs-utils（Windows の共有フォルダ）
- ファイルの圧縮と展開: zip、unzip、unar、lhasa、bzip2
- ターミナル・CLI ツール: fbterm、tmux、screen、htop、fdclone
- XFCE: xfce4-terminal、Thunar、pavucontrol（音量）、blueman（Bluetooth）
- オーディオ: fluidsynth、alsa-utils
- ネットワーク MIDI: pomera-rtpmidi（RTP-MIDI の受信。既定はオフ）
- エミュレータ: px68k-pomera（X68000）

## 純正エディタと ATOK（pomera-stock）

本体の純正エディタと ATOK を、再起動せずに Debian のコンソールから使えます。

```
pomera              # 純正エディタを開く（Alt+Esc で終了して Debian に戻る）
pomera 原稿.txt     # 文書を指定して開く
```

- テキストコンソール（X を起動していない状態）で、本体の画面から実行します。FDTP からは Alt+e で開けます。
- メニューの「編集終了」では Debian に戻りません。Debian に戻る時は Alt+Esc を押してください。
- 純正のファイルは、このイメージには含まれていません。初回起動の時に、お使いの本体の内蔵メモリから読み取ります。
- 自動で設定できなかった場合は、`sudo pomera-stock-setup` を実行してください。純正ファームウェアが Ver.1.1.0.0〜1.4.0.0 の本体と、一度もアップデートしていない本体に対応しています。
- 詳しい使い方は [pomera-stock の README](https://github.com/yasoteien/pomera-stock) を参照してください。
- **Debian 14 テスト版では、pomera-stock の動作をまだ実機で確認していません**（Debian 13 版では確認済みです）。

## X68000 エミュレータ（px68k-pomera）

シャープ X68000 のエミュレータ [px68k-pomera](https://github.com/yasoteien/px68k-pomera) を収録しています。ほかのパッケージと同じく、apt リポジトリ（pomera-kernel-apt）から更新できます。

```
x68                 # Human68k を起動する（終了は POWEROFF と入力するか、ESC を 2 秒押し続ける）
x68-get list        # ダウンロードできるソフトの一覧を表示する
x68-get ch68        # 超連射 68K をダウンロードして起動できる状態にする
```

- テキストコンソール（X を起動していない状態）で使います。
- Human68k 以外の X68000 用ソフトは収録していません。`x68-get` で配布元からダウンロードします。ダウンロードしたファイルは `~/x68k` に保存されます。
- 収録している IPL-ROM・CGROM・Human68k 3.02 は、シャープ株式会社ほか権利者各社が無償公開したソフトウェアです。利用条件は `/usr/lib/px68k-pomera/system/許諾条件.txt` のとおりです。
- 詳しい使い方は `/usr/share/doc/px68k-pomera/` の `README.md` と `MANUAL.md` を参照してください。

## ネットワーク MIDI（RTP-MIDI）

ポメラを RTP-MIDI の受信機にするツール [pomera-rtpmidi](https://github.com/yasoteien/pomera-rtpmidi) を収録しています。iPhone・iPad・Mac で再生した曲の演奏データを Wi-Fi で受け取り、ポメラに USB でつないだ MIDI 音源を鳴らします。apt リポジトリから更新できます。

**既定はオフで、オンにするまでポートは開きません。**

```
pomera-rtpmidi on       # 受信を始める（今つながっているネットワークだけで動く）
pomera-rtpmidi off      # 受信を停止し、ポートを閉じる
pomera-rtpmidi status   # 現在の状態と、MIDI 出力の一覧を表示する
```

- ポメラ本体のコンソールにログインしていれば、パスワードなしでオン・オフを切り替えられます。`rmp-jukebox` の設定画面（F5）からも切り替えられます。
- 動作を確認した送信側のアプリは、iPhone・iPad では Retro MIDI Player Mobile（設定の「実験的機能」にある RTP-MIDI をオンにします）、Mac では [RTP-MIDI LAN接続](https://github.com/yasoteien/rtp-midi-lan-connect) です。
- **RTP-MIDI には、暗号化も認証もありません。** 受信中は、同じネットワーク上のどの機器からでも接続できます。家庭内のネットワークだけで使い、使わない時や外へ持ち出す時はオフにしてください。
- 使用するポートは、MIDI 出力 1 つにつき UDP ポート 2 つ（5004 番から順に）と、UDP 5353 番（mDNS）です。
- 詳しい使い方は `/usr/share/doc/pomera-rtpmidi/README.md` を参照してください。
- **Debian 14 テスト版では、pomera-rtpmidi の動作をまだ実機で確認していません**（Debian 13 版では確認済みです）。

## おまけ

この SD イメージにのみ収録しています（apt リポジトリには無く、更新版は新しいバージョンのイメージに収録します）。説明は `/usr/share/doc/pomera-extras/README.ja.md` にあります。

| コマンド名 | 内容 | 動作環境 |
|---|---|---|
| `rmp-jukebox` | Retro MIDI Player のポメラ版。USB で接続した外部の MIDI 音源で、MIDI・RCP などの曲を再生する（内蔵音源での再生には非対応）。設定画面（F5）で RTP-MIDI の送信をオンにすると、LAN 内の RTP-MIDI 接続先も使える（既定はオフ） | コンソール・X（メニューの「マルチメディア」） |
| `tenmaho2` | 転生魔法少女は忙しい 第2章（横スクロールのシューティング）の試作版 | コンソールのみ |
| `tenmaho3` | 転生魔法少女は忙しい 第3章（麻雀）の試作版 | コンソールのみ |
| `tenmaho4` | 転生魔法少女は忙しい 第4章（ローグライク）の試作版。操作方法は H キーで開くヘルプで確認できる | コンソールのみ |
| `tenmaho5` | 転生魔法少女は忙しい 第5章（2D 対戦格闘）の試作版。ゲームパッド（Logicool F310 の D モード）での操作を前提としているが、キーボードでも遊べる。操作方法は BACK ボタンか H キーで開く「遊び方」で確認できる | コンソールのみ |
| `tenmaho6` | 転生魔法少女は忙しい 第6章（RPG）の試作版。ゲームパッド（Logicool F310 の D モード）での操作を前提としているが、キーボードでも遊べる。操作方法は BACK ボタンか H キーで開く「遊び方」で確認できる | コンソールのみ |

- `tenmaho2`・`tenmaho3`・`tenmaho4`・`tenmaho5`・`tenmaho6` は画面に直接描画するため、X（XFCE）上では動作しません（「表示に失敗」と出て止まります）。X を終了してから起動してください。
- 第6章は、App Store で配信中の iPhone・iPad 版「転生魔法少女は忙しい」（バージョン 6.0.0 以降）でも遊べます。
- コンソールでコマンド名を入力すると起動します（例: `tenmaho6`）。ゲームパッドは、セルフパワー（電源付き）の USB ハブを使って接続します（DM250 の USB-C ポートは給電しません）。
- 音は USB オーディオ出力（動作を確認したのは Steinberg UR22C）から出ます。DM250 の USB ポートは 1 つなので、**USB ハブで USB マウスも接続していると、音声にノイズが入る事があります。** 音を出している間は USB マウスを抜くか、Bluetooth マウスを使ってください。
- 不要な場合は `sudo apt purge pomera-extras` で削除できます。

## ssh

**ssh は既定で無効です。** 使う時は、ポメラ上で次を実行します（sudo のパスワードを聞かれます）。

```
pomera-ssh on       # ssh を有効にし、接続先の IP アドレスを表示する
pomera-ssh off      # 無効にする
pomera-ssh status   # 現在の状態
```

root での ssh のログインはできません（`PermitRootLogin no`）。

## 耐量子暗号（PQC）の既定の設定

このテスト版では、通信の暗号化の既定の設定として、耐量子暗号（PQC: Post-Quantum Cryptography）を採用しています。正式リリースまでに内容が変わる事があります。

| 通信 | このイメージの既定 |
|---|---|
| ssh（サーバーの sshd とクライアントの ssh） | 鍵交換を耐量子の方式だけに限定します（mlkem768x25519-sha256、sntrup761x25519-sha512、sntrup761x25519-sha512@openssh.com）。設定ファイルは `/etc/ssh/sshd_config.d/20-pomera-pqc.conf` と `/etc/ssh/ssh_config.d/20-pomera-pqc.conf` です |
| TLS（OpenSSL を使うソフトウェア） | Debian の既定のままです。耐量子のハイブリッド方式（X25519MLKEM768）を優先し、接続先が対応していなければ従来の方式で接続します |
| TLS（GnuTLS を使うソフトウェア。apt の HTTPS、wget など） | 耐量子の鍵交換に対応していません（Debian の GnuTLS が対応していないため） |

- 耐量子の鍵交換に対応していない ssh のクライアント・サーバー（OpenSSH 8.5 より前など）とは接続できません。
- 制限を解除するには、2 つの設定ファイルを削除します。ssh を有効にしている場合は、続けて ssh のサーバーを再起動します。

```
sudo rm /etc/ssh/sshd_config.d/20-pomera-pqc.conf /etc/ssh/ssh_config.d/20-pomera-pqc.conf
sudo systemctl restart ssh
```

- 使われた鍵交換の方式は、クライアント側から `ssh -v` で接続し、`kex: algorithm:` の行で確認できます。
- どの通信が耐量子暗号を使うかをまとめて確認するスクリプト [`tools/pqc_check.sh`](tools/pqc_check.sh) を、このリポジトリに置いています（イメージには入っていません）。ポメラにコピーして `bash pqc_check.sh` で実行すると、ssh・sshd・TLS（OpenSSL・GnuTLS）の結果を 1 行ずつ表示します。設定は変更しません。

## 更新

**自動更新はしません。** ログインの時に、まだインストールしていないセキュリティ更新（Debian の security の更新、Debian 14 では forky-security）の件数を通知します（件数は、最後に `apt update` を実行した時点のパッケージの一覧から数えます。自動で通信はしません）。testing では多くの修正が通常の更新として入るため、件数が 0 件でも、定期的に更新してください。更新は、電源に接続して次を実行します。

```
sudo apt update && sudo apt full-upgrade
```

- Debian 14 は開発中なので、更新の量が多く、まとめて更新すると時間がかかります。
- FDTP も専用の apt リポジトリ（https://yasoteien.github.io/fdtp-apt/ ）から、この操作で更新されます。Debian 14 用の FDTP は、そのリポジトリの suite `forky` から届きます。
- カーネルと U-Boot は、yasoteien/pomera-kernel の apt リポジトリ（https://yasoteien.github.io/pomera-kernel-apt/ 、署名つき）から、この操作で更新されます。次の起動で新しいカーネルを 1 回だけ試し、正常なら確定します（詳しくは https://github.com/yasoteien/pomera-kernel ）。カーネルは Debian 13 版と同じパッケージです。
- 独自にビルドした Mozc（mozc-server・ibus-mozc・uim-mozc・emacs-mozc-bin・mozc-utils-gui・mozc-renderer）は、同じ pomera-kernel の apt リポジトリの suite `forky` から更新されます。Debian 13 版の利用者が使う suite `stable` には置いていません。
- 更新の途中でバッテリーが切れた時は、次の起動で未完了の設定を修復します。修復できなかった時は、ログインの時に対処方法を案内します。

## 既知の問題・注意事項

### Debian 14 テスト版で実機で確認した項目

2026 年 12 月 16 日に、ポメラ DM250 の実機（カーネル 7.3.9）で確認しました。

- 起動、Wi-Fi、DHCP（アドレス・ゲートウェイ・DNS の取得）、初回起動の設定（Wi-Fi の接続を含む）
- 耐量子暗号の既定の設定: ssh（クライアント・サーバーとも）は耐量子の鍵交換だけで接続でき、OpenSSL の TLS も、対応している接続先と X25519MLKEM768 で接続できました
- 日本語入力（Mozc 3.35）: fbterm（uim-mozc）と XFCE（ibus-mozc）の両方。Mozc の設定画面が開く事
- FDTP 1.18（Debian 14 版）の起動
- `rmp-jukebox`（USB オーディオと外部の MIDI 音源で、音が出る事まで）、`tenmaho2`・`tenmaho3`、px68k-pomera（Human68k の起動まで）
- 画像の読み込み（glycin。下の「残っている問題」）
- XFCE の壁紙・タスクバー・日本語入力

まだ確認していない項目: pomera-stock（純正エディタ）、`tenmaho4`・`tenmaho5`・`tenmaho6`（Debian 13 では実機で確認済み）、内蔵メモリのマウントと、純正辞書・ATOK の固有名詞の取り込み、Mozc の候補ウィンドウ（mozc-renderer）の表示、ハイバネート。

### Debian 14 で起き、イメージ側で対処した問題

- nmtui などのコマンドが無い: Debian 14 で別のパッケージ（network-manager-tui など）に分かれたため、初回起動時の Wi-Fi の設定もスキップされていました。不足していたパッケージを追加しました。
- 初回起動時に、systemd の preset（サービスの有効・無効の既定設定）の失敗が数十行表示される: 表示を抑えました。
- XFCE の壁紙が表示されない: Debian 14 の xfdesktop が既定の壁紙の場所を変えたため、その場所に壁紙を置きました。
- XFCE で日本語入力が起動しない: Debian 14 の im-config が、X11 のセッションと判定できない時に ibus を起動しなくなったため、`startx` の時に X11 のセッションと分かるように設定しました。
- XFCE のタスクバーが消える: Debian 14（Mesa 26）の環境で、X11 上の GLX が GPU デバイスを開けず、ウィンドウマネージャーの xfwm4 が終了していました。新しく作るユーザーの設定で、xfwm4 の描画同期（VBlank）の方式を XPresent に変更して回避しました。

### 残っている問題

- **GLX が GPU デバイスを開けない根本の原因は、まだ分かっていません。** xfwm4 は上のとおり回避しましたが、GLX を使うほかのアプリにも影響が出る可能性があります。EGL を使うアプリ（`rmp-jukebox` など）は GPU で動いています。
- **画像の読み込み（glycin）は、サンドボックスなしで動きます。** Debian 14 の GTK は、画像の読み込みを別のプロセスのサンドボックス（bubblewrap）の中で行います。DM250 用のカーネルはサンドボックスに必要な機能（名前空間）を無効にしているため、自動でサンドボックスなしの動作に切り替わります。画像は問題なく表示されますが、画像を扱うアプリをターミナルから起動すると、警告が 1 回表示されます。
- **GnuTLS を使うソフトウェア（apt の HTTPS、wget など）は、耐量子の鍵交換に対応していません。** Debian の GnuTLS の対応を待つ必要があります。
- **Debian 14 は、正式リリースまで日々変わります。** `apt` で更新した時に、ここに書いていない問題が新しく出る事があります。

### そのほかの変更

- Debian 14 では、使われていなかった `isc-dhcp-client` が無くなりました。DHCP は今までどおり NetworkManager が内蔵する機能で行うため、使い勝手は変わりません。

### Debian 13 版と共通の注意事項

- **Wi-Fi は nmtui で設定します。** 項目の移動は **Tab キーと矢印キー**、決定は Enter です（画面にキーの説明は出ません）。後から設定し直す時も `nmtui` を実行します。
- **DM250 の Wi-Fi は 2.4GHz だけです。** 5GHz のアクセスポイントは一覧に出ません。
- Bluetooth は初期状態で有効になっています。
- **ブラウザは NetSurf（軽量ブラウザ）を収録しています。** Firefox はインストールしていません。`sudo apt install firefox-esr` でインストールすると 1〜2 ページなら開けますが重く（1 ページを開くのに約 50 秒、3 ページで約 610MB）、メモリ（1GB）が足りなくなりがちです。
- SD カード内のデータとハイバネートのイメージ（swap）は暗号化していません。SD カードを紛失した場合、保存した文書を第三者に読まれるおそれがあります。
- ユーザーは `input` グループに所属しています（FDTP がキーを直接読むため）。同じユーザーで動くほかのプログラムも、キー入力を読める事になります。
- FDTP の LocalSend のブラウザ経由の受信は暗号化されていません（自宅の Wi-Fi など、信頼できるネットワークでのみ使ってください）。
- このイメージには、ソースを公開していないバイナリが含まれています（FDTP の `fdtp-dict`〔純正辞書を読み込むプログラム〕、おまけの `pomera-extras`、Wi-Fi と Bluetooth のファームウェア。詳しくは NOTICE.md）。
- 大事な文書は、SD カードのほかにもバックアップを取ってください。

## Debian 13 版との関係

- 安定版の Debian 13 版（https://github.com/yasoteien/pomera-dm250-image ）とは別のリポジトリで公開しています。
- Debian 13 版を書き込んだ SD カードを、`apt` で Debian 14 へアップグレードする手順は案内していません。試す時は、別の SD カードにこのイメージを書き込んでください。
- Debian 14 の正式リリースの後は、正式版を Debian 13 版と同じリポジトリ（pomera-dm250-image）で公開する予定です。
- 不具合の報告は、このリポジトリの Issues にお願いします。Debian 14 が原因と思われるか、このイメージが原因と思われるかを書いていただけると助かります。

## 中身の出典とライセンス

[NOTICE.md](NOTICE.md) を参照してください。変更履歴は [CHANGELOG.md](CHANGELOG.md) にあります。

英語の説明は [README.en.md](README.en.md) にあります（日本語が正です）。
