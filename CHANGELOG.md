# 変更履歴

この変更履歴は [Keep a Changelog](https://keepachangelog.com/ja/1.1.0/) の形で書きます。バージョンは公開の日付（`YYYY.MM.DD`、同じ日の再リリースは `.1`）です。

**Debian 14（testing）のテスト版です。無保証で、使うのは自己責任です。** 普段使いには、安定版の Debian 13 版（https://github.com/yasoteien/pomera-dm250-image/releases/latest ）を使ってください。キングジム、Debian プロジェクト、および ichinomoto 氏の DM250 用 Debian 13 イメージとは関係のない、非公式のイメージです（README の「免責」）。

## [2026.12.26] - 2026-12-26

**ポメラ DM250 用 Debian 14（forky）SD イメージの、最初のテスト版です。** Debian 13 版（2026.12.13）の構成とビルド手順を基に、Debian のパッケージを Debian 14 のパッケージに入れ替え、Debian 14 に合わせた対応と設定の変更を加えました。

- **テスト版です。** Debian 14 はまだ開発中（testing）で、セキュリティ更新がすぐには届きません。`apt` で更新すると、新しい問題が出る事があります。毎日の執筆に使う SD カードには、Debian 13 版を使ってください。
- 書き込むファイルは `pomera-dm250-forky-test-2026.12.26.img.xz` です。8GB 以上の microSD カードが必要です。書き込み方法と初回起動は README にあります。

### 中身

- Debian 14（forky、armhf）。カーネルと U-Boot は、Debian 13 版と同じ pomera-kernel 2026.12.15.1（Linux カーネル 7.3.9。Linux 7.3 ＋ DM250 用のパッチ、`pomera-kernel-tools` 0.13）です。
- 日本語入力: Debian 14 の armhf 版には Mozc が無いため、Mozc 3.35（mozc-server・ibus-mozc・uim-mozc・emacs-mozc-bin・mozc-utils-gui・mozc-renderer）を独自にビルドして収録しました。更新は pomera-kernel の apt リポジトリの suite `forky` から届きます。
- FDTP 1.18 を Debian 14 用にビルドし直しました（パッケージのバージョン `1.18-1+forky1`。PDF のライブラリ MuPDF 1.28 に合わせた 1 か所の変更だけで、機能は同じです）。更新は FDTP の apt リポジトリの suite `forky` から届きます。
- おまけ（`rmp-jukebox`、`tenmaho2`・`tenmaho3`）と X68000 エミュレータ（px68k-pomera 2026.12.13.1）は Debian 13 版と同じです。
- 主なソフトウェアのバージョン（2026 年 12 月 15 日時点）: GCC 16、Python 3.14、OpenSSL 3.6、OpenSSH 10.6、systemd 262、Mesa 26.3、NetworkManager 1.58。

### 耐量子暗号（PQC）の既定の設定

- ssh（サーバーとクライアント）の鍵交換を、耐量子の方式（mlkem768x25519-sha256、sntrup761x25519-sha512、sntrup761x25519-sha512@openssh.com）だけに限定しました。耐量子の鍵交換に対応していない相手（OpenSSH 8.5 より前など）とは接続できません。制限を解除するには、`/etc/ssh/sshd_config.d/20-pomera-pqc.conf` と `/etc/ssh/ssh_config.d/20-pomera-pqc.conf` を削除します。
- OpenSSL の TLS は Debian の既定のままで、X25519MLKEM768 を優先します。
- 耐量子暗号の接続を確かめるスクリプト `tools/pqc_check.sh` を、リポジトリに置いています（イメージには入っていません）。

### Debian 14 で起き、イメージ側で対処した問題

- nmtui などのコマンドが無い（Debian 14 で別のパッケージに分かれたため、初回起動の Wi-Fi の設定もスキップされていた）: 不足していたパッケージを追加しました。
- 初回起動時に、systemd の preset の失敗が数十行表示される: 表示を抑えました。
- XFCE の壁紙が表示されない: Debian 14 の既定の壁紙の場所に壁紙を置きました。
- XFCE で日本語入力が起動しない: `startx` の時に、X11 のセッションと判定できるようにしました。
- XFCE のタスクバーが消える（Mesa 26 で X11 上の GLX が GPU デバイスを開けず、xfwm4 が終了していた）: xfwm4 の描画同期（VBlank）の方式を XPresent に変更して回避しました。

### 残っている問題

- GLX が GPU デバイスを開けない根本の原因は、まだ分かっていません。GLX を使うほかのアプリにも影響が出る可能性があります（EGL を使うアプリは GPU で動きます）。
- 画像の読み込み（glycin）は、サンドボックスなしで動きます（DM250 用のカーネルは名前空間を無効にしているため）。画像は問題なく表示されますが、画像を扱うアプリをターミナルから起動すると、警告が 1 回表示されます。
- GnuTLS を使うソフトウェア（apt の HTTPS、wget など）は、耐量子の鍵交換に対応していません。
- まだ実機で確認していない項目: 内蔵メモリのマウントと、純正辞書・ATOK の固有名詞の取り込み、Mozc の候補ウィンドウ（mozc-renderer）の表示、ハイバネート。
- Debian 14 は正式リリースまで日々変わります。ここに書いていない問題が新しく出る事があります。

### English

- The first test release of the Debian 14 (forky) SD card image for the Pomera DM250. Debian 14 is still testing and its security updates do not arrive as quickly as for a stable release; for everyday use, use the stable Debian 13 image (https://github.com/yasoteien/pomera-dm250-image/releases/latest ).
- Kernel: the same pomera-kernel 2026.12.15.1 (Linux 7.3.9) as the Debian 13 image. Mozc 3.35 (including uim-mozc, the settings tool and the candidate window) is built by us because Debian 14 has no Mozc for armhf; FDTP 1.18 is rebuilt for Debian 14 (`1.18-1+forky1`). Both are updated from the `forky` suite of our apt repositories.
- ssh key exchange is limited to post-quantum methods by default; delete `/etc/ssh/sshd_config.d/20-pomera-pqc.conf` and `/etc/ssh/ssh_config.d/20-pomera-pqc.conf` to remove the limit. `tools/pqc_check.sh` in the repository checks which connections are post-quantum.
- Handled in the image: missing nmtui (split into another package), preset failures on the first boot, no XFCE wallpaper, no Japanese input in XFCE, and the XFCE task bar disappearing (worked around with XPresent).
- Remaining: the root cause of GLX failing to open the GPU device is unknown; glycin runs without a sandbox (a warning is printed once); GnuTLS has no post-quantum key exchange; mounting the internal memory, the dictionary import, the Mozc candidate window and hibernation are not checked yet on the real device.
