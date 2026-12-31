#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026 yasoteien
#
# ポメラ DM250 の上で実行し、どの通信が耐量子暗号（PQC: Post-Quantum Cryptography）を
# 使うかを確認する。設定は変更しない。
#
#   bash pqc_check.sh [ホスト:ポート]   TLS の接続先。既定 pq.cloudflareresearch.com:443
#
# 確認する項目:
#   ssh            クライアントの既定の鍵交換（ssh -G）が、耐量子の方式だけか
#   sshd           サーバーの鍵交換（sshd -T。sudo -n が通る時だけ）が、耐量子の方式だけか
#   ホスト鍵の署名  クライアントが耐量子の方式を先に求めるか、サーバーに耐量子のホスト鍵があるか
#   TLS（OpenSSL）  実際に接続先へ接続し、ネゴシエートされた鍵交換のグループが ML-KEM を含むか
#   TLS（GnuTLS）   ML-KEM のグループに対応しているか（gnutls-cli がある時だけ）
# 結果は 1 行ずつ OK・NG・NA（確認できない）で表示し、最後に「耐量子 n／確認 m」を表示する。
set -u
export LC_ALL=C
TLS_PEER=${1:-pq.cloudflareresearch.com:443}
PQ_KEX='^(mlkem768x25519-sha256|sntrup761x25519-sha512|sntrup761x25519-sha512@openssh.com|mlkem768nistp256-sha256|mlkem1024nistp384-sha384)$'
ok=0 all=0
say() { printf '%-3s %s\n' "$1" "$2"; case $1 in OK) ok=$((ok + 1)); all=$((all + 1)) ;; NG) all=$((all + 1)) ;; esac; }

only_pq() { # カンマ区切りの鍵交換の一覧が、耐量子の方式だけか
	local k bad=
	for k in $(printf '%s' "$1" | tr ',' ' '); do
		printf '%s\n' "$k" | grep -Eq "$PQ_KEX" || bad="$bad $k"
	done
	[ -z "$bad" ] && return 0
	printf '%s' "$bad" >&2; return 1
}

# ssh（クライアント）
if command -v ssh >/dev/null; then
	kex=$(ssh -G localhost 2>/dev/null | awk 'tolower($1) == "kexalgorithms" { print $2 }')
	if bad=$(only_pq "$kex" 2>&1); then say OK "ssh（クライアント）: 耐量子の鍵交換だけ（${kex}）"
	else say NG "ssh（クライアント）: 耐量子でない鍵交換が含まれる:$bad"; fi
else say NA "ssh（クライアント）: ssh がインストールされていない"; fi

# sshd（サーバー）
if command -v sshd >/dev/null || [ -x /usr/sbin/sshd ]; then
	if out=$(sudo -n /usr/sbin/sshd -T 2>/dev/null); then
		kex=$(printf '%s\n' "$out" | awk 'tolower($1) == "kexalgorithms" { print $2 }')
		if bad=$(only_pq "$kex" 2>&1); then say OK "sshd（サーバー）: 耐量子の鍵交換だけ（${kex}）"
		else say NG "sshd（サーバー）: 耐量子でない鍵交換が含まれる:$bad"; fi
	else say NA "sshd（サーバー）: sudo -n で sshd -T を実行できない（sudo /usr/sbin/sshd -T | grep -i kexalgorithms で確認する）"; fi
else say NA "sshd（サーバー）: sshd がインストールされていない"; fi

# ssh のホスト鍵の署名（クライアントが耐量子を先に求めるか、サーバーが耐量子のホスト鍵を持つか）
if command -v ssh >/dev/null; then
	hk=$(ssh -G pqc-check.invalid 2>/dev/null | awk 'tolower($1) == "hostkeyalgorithms" { print $2 }')
	case $hk in ssh-mldsa*) say OK "ssh（ホスト鍵の署名）: 初めての接続先に、耐量子の方式を先に求める（${hk%%,*}）" ;; *) say NG "ssh（ホスト鍵の署名）: 耐量子でない方式を先に求める（${hk%%,*}）" ;; esac
fi
if ls /etc/ssh/ssh_host_*_key.pub >/dev/null 2>&1; then
	if grep -qs '^ssh-mldsa' /etc/ssh/ssh_host_*_key.pub; then say OK "sshd（ホスト鍵）: 耐量子のホスト鍵がある"; else say NG "sshd（ホスト鍵）: 耐量子のホスト鍵が無い"; fi
else say NA "sshd（ホスト鍵）: ホスト鍵がまだ無い"; fi

# TLS（OpenSSL）
if command -v openssl >/dev/null; then
	out=$(timeout 20 openssl s_client -connect "$TLS_PEER" -servername "${TLS_PEER%%:*}" -brief </dev/null 2>&1)
	grp=$(printf '%s\n' "$out" | sed -n 's/.*[Nn]egotiated TLS1.3 group: *//p; s/.*[Gg]roup: *//p' | head -n 1)
	if [ -z "$grp" ]; then say NA "TLS（OpenSSL）: $TLS_PEER に接続できない、または鍵交換のグループが表示されない"
	elif printf '%s' "$grp" | grep -qi mlkem; then say OK "TLS（OpenSSL）: $TLS_PEER と $grp で鍵交換した"
	else say NG "TLS（OpenSSL）: $TLS_PEER と $grp で鍵交換した（耐量子でない）"; fi
else say NA "TLS（OpenSSL）: openssl がインストールされていない"; fi

# TLS（GnuTLS）
if command -v gnutls-cli >/dev/null; then
	if gnutls-cli --list 2>/dev/null | grep -qi mlkem; then say OK "TLS（GnuTLS）: ML-KEM のグループに対応している"
	else say NG "TLS（GnuTLS）: ML-KEM のグループに対応していない"; fi
else say NA "TLS（GnuTLS）: gnutls-cli がインストールされていない（gnutls-bin をインストールすると確認できる）"; fi

printf '耐量子 %d／確認 %d\n' "$ok" "$all"
