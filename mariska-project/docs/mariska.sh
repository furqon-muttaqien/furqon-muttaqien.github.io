#!/usr/bin/env bash
# Pemasang Mariska (Manajemen Riset dan Karya). Cukup unduh berkas ini di Ubuntu atau Debian, lalu jalankan:
#
#   bash mariska.sh
#
# Docker dipasang jika belum ada, aplikasinya diunduh, lalu database, kunci, dan HTTPS disiapkan. Nama, logo, warna, dan akun
# pertama diisi di browser. Aman dijalankan ulang: yang sudah terpasang diperbarui, dan datanya tidak disentuh.
#
# Bisa juga tanpa pertanyaan:  MARISKA_ALAMAT=riset.kampus.ac.id bash mariska.sh
#   MARISKA_ALAMAT   nama domain, atau "localhost" untuk komputer ini saja
#   MARISKA_FOLDER   folder pemasangan, bawaan ~/mariska
#   MARISKA_CITRA    tempat mengunduh aplikasinya
set -euo pipefail

CITRA=${MARISKA_CITRA:-ghcr.io/furqon-muttaqien/mariska:latest}
SENDIRI=$(readlink -f "$0")

langkah() { printf '\n\033[1m==> %s\033[0m\n' "$1"; }
gagal() { printf '\nGagal: %s\n' "$1" >&2; exit 1; }
# tanya VARIABEL "Pertanyaan" JAWABAN_BAWAAN   Tanpa layar, yang dipakai adalah bawaannya.
# Nama isian_ sengaja lain dari yang dipakai pemanggil, karena printf -v mengisi variabel lokal yang namanya sama.
tanya() {
    local isian_=''
    [ ! -t 0 ] || read -r -p "$2 " isian_ || true
    printf -v "$1" '%s' "${isian_:-$3}"
}
setuju() { local ya; tanya ya "$1 [Y/t]" y; [[ "$ya" = [Yy]* ]]; }
ada() { command -v "$1" >/dev/null 2>&1; }
sebagai_root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }
port_terpakai() { (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null; }

periksa_komputer() {
    [ "$(uname -s)" = Linux ] || gagal "Mariska dipasang di Linux. Di Windows, pasang dulu Ubuntu lewat PowerShell: wsl --install"
    [ "$(uname -m)" = x86_64 ] || gagal "Mariska baru tersedia untuk prosesor Intel atau AMD 64-bit, sedangkan komputer ini $(uname -m)."
    ada apt-get || gagal "Pemasang ini untuk Ubuntu atau Debian."
    [ "$(id -u)" = 0 ] || ada sudo || gagal "Perintah sudo tidak ada. Jalankan sebagai root."
    local sisa
    sisa=$(df -Pk "$HOME" | awk 'NR==2 {print int($4/1048576)}')
    [ "$sisa" -ge 5 ] || gagal "Ruang kosong tinggal $sisa GB. Siapkan sedikitnya 5 GB."
}

pasang_alat() {
    local kurang=() alat
    for alat in curl rsync; do ada "$alat" || kurang+=("$alat"); done
    [ ${#kurang[@]} -eq 0 ] || {
        langkah "Memasang ${kurang[*]}"
        sebagai_root apt-get update -qq
        sebagai_root apt-get install -y -qq ca-certificates "${kurang[@]}" >/dev/null
    }
}

pasang_docker() {
    local skrip
    if ! ada docker; then
        setuju "Docker belum ada. Pasang sekarang dari get.docker.com?" || gagal "Mariska perlu Docker. Belum ada yang dipasang."
        langkah "Memasang Docker (beberapa menit)"
        skrip=$(mktemp)
        curl -fsSL https://get.docker.com -o "$skrip" || gagal "Docker tidak bisa diunduh. Periksa sambungan internet."
        sebagai_root sh "$skrip"
        rm -f "$skrip"
    fi
    sebagai_root docker info >/dev/null 2>&1 || sebagai_root service docker start >/dev/null 2>&1 || true
    local coba
    for coba in 1 2 3 4 5 6 7 8 9 10; do sebagai_root docker info >/dev/null 2>&1 && break; sleep 1; done
    sebagai_root docker info >/dev/null 2>&1 || gagal "Docker terpasang, tetapi tidak menyala. Lihat sebabnya dengan: sudo service docker status"
    sebagai_root docker compose version >/dev/null 2>&1 || gagal "Docker di sini belum punya Compose. Pasang dengan: sudo apt-get install docker-compose-v2"
}

# Aplikasinya tidak dijalankan sebagai root, jadi root membuat pengguna khusus lalu melanjutkan sebagai pengguna itu.
lanjut_sebagai_pengguna() {
    langkah "Membuat pengguna \"mariska\" untuk menjalankan aplikasinya"
    id mariska >/dev/null 2>&1 || useradd --create-home --shell /bin/bash mariska
    usermod -aG docker mariska
    install -m 755 "$SENDIRI" /home/mariska/mariska.sh
    exec runuser -u mariska -- env HOME=/home/mariska USER=mariska PATH="$PATH" MARISKA_LANJUT=1 \
        MARISKA_ALAMAT="${MARISKA_ALAMAT:-}" MARISKA_FOLDER="${MARISKA_FOLDER:-}" MARISKA_CITRA="$CITRA" \
        bash -c 'cd && exec bash mariska.sh'
}

# Keanggotaan kelompok docker baru berlaku setelah masuk ulang. sg memberlakukannya sekarang juga.
pastikan_boleh_docker() {
    ! docker info >/dev/null 2>&1 || return 0
    [ -z "${MARISKA_SG:-}" ] || gagal "Pengguna ini belum boleh memakai Docker. Keluar, masuk lagi, lalu ulangi: bash mariska.sh"
    sebagai_root usermod -aG docker "$(id -un)"
    export MARISKA_SG=1 MARISKA_LANJUT=1
    exec sg docker -c "bash $(printf '%q' "$SENDIRI")"
}

tanya_alamat() {
    local jawab=${MARISKA_ALAMAT:-} port=8080
    CARA=''
    [ -n "$jawab" ] || {
        printf '\nApa alamat situsnya? Contoh: riset.kampus.ac.id\nKosongkan jika hanya untuk dicoba di komputer ini.\n'
        tanya jawab "Alamat:" localhost
    }
    jawab=${jawab,,}; jawab=${jawab#http://}; jawab=${jawab#https://}; jawab=${jawab%%/*}
    while port_terpakai "$port"; do port=$((port + 1)); done
    PORT=$port
    if [[ "$jawab" =~ ^localhost(:[0-9]+)?$ ]]; then
        ALAMAT=http://localhost:$port
        return
    fi
    [[ "$jawab" =~ ^([a-z0-9]([a-z0-9-]*[a-z0-9])?\.)+[a-z0-9-]*[a-z][a-z0-9-]*$ ]] || gagal "\"$jawab\" bukan nama domain. HTTPS memerlukan nama domain, bukan alamat IP."
    ALAMAT=https://$jawab
    if port_terpakai 80 || port_terpakai 443; then
        printf '\nPort 80 atau 443 sudah dipakai web server lain. Mariska akan berjalan di belakangnya, di 127.0.0.1:%s.\n' "$port"
        return
    fi
    CARA=https
    getent hosts "$jawab" >/dev/null || {
        printf '\nPerhatian: %s belum menunjuk ke mana pun. Atur dulu DNS-nya ke alamat IP server ini, supaya HTTPS bisa dibuat.\n' "$jawab"
        setuju "Tetap lanjutkan?" || gagal "Dibatalkan, belum ada yang dipasang."
    }
}

unduh() {
    local wadah id sementara
    langkah "Mengunduh Mariska (beberapa menit)"
    docker pull "$CITRA" || gagal "Mariska tidak bisa diunduh. Periksa sambungan internet, lalu ulangi: bash mariska.sh"
    id=$(docker image inspect -f '{{.Id}}' "$CITRA")
    id=mariska-app:$(cut -c8-19 <<<"$id")
    docker tag "$CITRA" "$id"
    # Folder jadinya baru ada setelah isinya lengkap, jadi unduhan yang terputus bisa diulang.
    sementara=$(mktemp -d "$FOLDER.XXXXXX")
    wadah=$(docker create "$CITRA")
    docker cp --quiet "$wadah:/paket/mariska" "$sementara/"
    docker rm "$wadah" >/dev/null
    printf '%s\n' "$id" >"$sementara/mariska/CITRA_APP"
    mv -T "$sementara/mariska" "$FOLDER"
    rmdir "$sementara"
}

petunjuk_web_server() {
    [[ "$ALAMAT" = https://* ]] && [ -z "$CARA" ] || return 0
    cat <<AKHIR

Tinggal hubungkan web server yang sudah ada. Contoh untuk Nginx, di dalam server yang memegang sertifikat HTTPS ${ALAMAT#https://}:

  client_max_body_size 60m;
  location / {
      proxy_pass http://127.0.0.1:$PORT;
      proxy_read_timeout 180s;
      proxy_http_version 1.1;
      proxy_set_header Upgrade \$http_upgrade;
      proxy_set_header Connection \$http_connection;
      proxy_set_header Host \$host;
      proxy_set_header X-Real-IP \$remote_addr;
      proxy_set_header X-Forwarded-For \$remote_addr;
      proxy_set_header X-Forwarded-Proto \$scheme;
  }
AKHIR
}

if [ -z "${MARISKA_LANJUT:-}" ]; then
    printf '\nMariska: Manajemen Riset dan Karya\n'
    periksa_komputer
    pasang_alat
    pasang_docker
    [ "$(id -u)" != 0 ] || lanjut_sebagai_pengguna
fi
pastikan_boleh_docker

FOLDER=${MARISKA_FOLDER:-$HOME/mariska}
if [ -f "$FOLDER/.env" ] && [ -f "$FOLDER/VERSI" ]; then
    cd "$FOLDER"
    # Pemasangan yang terputus dilanjutkan, bukan diperbarui.
    [ -n "$(docker compose ps --all --quiet app 2>/dev/null)" ] || exec ./mariska pasang
    printf '\nMariska sudah terpasang di %s.\n' "$FOLDER"
    setuju "Perbarui ke versi terbaru?" || exit 0
    MARISKA_CITRA=$CITRA exec ./mariska perbarui
fi
[ ! -e "$FOLDER" ] || [ -f "$FOLDER/CITRA_APP" ] || gagal "Folder $FOLDER sudah ada dan isinya bukan pemasangan Mariska. Pindahkan dulu, atau pilih folder lain: MARISKA_FOLDER=~/mariska-baru bash mariska.sh"

tanya_alamat
[ -e "$FOLDER" ] || unduh
cd "$FOLDER"
./mariska siapkan "$ALAMAT" $CARA
[ -n "$CARA" ] || sed -i "s/^APP_PORT=.*/APP_PORT=$PORT/" .env
./mariska pasang
petunjuk_web_server
printf '\nPerintah berikutnya dijalankan dari folder %s, misalnya: ./mariska perbarui, atau ./mariska cadangan\n' "$FOLDER"
[ "$(id -un)" != mariska ] || printf 'Sebagai root, masuk dulu dengan: sudo -iu mariska\n'
