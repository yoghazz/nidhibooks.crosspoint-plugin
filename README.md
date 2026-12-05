# nidhibooks.crosspoint-plugin

Plugin CrossPoint Reader untuk **NidhiBooks** — telusuri Rak Buku, cari, dan
unduh buku EPUB ke kartu SD untuk dibaca offline di e-reader.

Payload plugin ada di folder [`nidhibooks.crosspoint-plugin/`](nidhibooks.crosspoint-plugin/)
(manifest + device.json + README + DETAILS). Repo ini adalah calon repository
GitHub publik untuk publikasi otomatis ke **Plugin Hub**.

## Struktur

```
crosspoint-plugin/                     ← root repo GitHub (publik)
├── README.md                          ← README pengembangan (file ini)
├── tools/pack.ps1                     ← buat ZIP distribusi sideload
└── nidhibooks.crosspoint-plugin/      ← payload (direct-child, stem = manifest.name)
    ├── manifest.json                  name/version/files/compatibility
    ├── device.json                    katalog on-device + auth device_code + unduh
    ├── README.md                      instruksi pengguna (plain text)
    └── DETAILS.md                     detail rich untuk Plugin Hub
```

## Endpoint backend yang dipakai (NidhiBooks)

| Endpoint | Fungsi |
|---|---|
| `POST /api/auth/device/code` | Membuat kode persetujuan (device-code flow) |
| `POST /api/auth/device/poll` | Menukar `device_code` dengan JWT device |
| `POST /api/auth/device/approve` | Disetujui user login (JWT web) |
| `GET  /api/plugin/books` | Katalog Rak Buku (page/per_page/q/list) |
| `GET  /api/plugin/books/{id}/download` | Unduh EPUB (Bearer JWT) |
| `GET  /device/approve` | Halaman persetujuan (QR) |

## Uji lokal

```powershell
# Validasi JSON + ukuran device.json (< 8 KB)
powershell -File tools/pack.ps1          # sekalian buat ZIP sideload di dist/
```

Curl alur lengkap (contoh terhadap server lokal):

```bash
CODE=$(curl -s -X POST localhost:8002/api/auth/device/code)
# ... setujui user_code dengan JWT web, lalu poll:
curl -s -X POST localhost:8002/api/auth/device/poll \
  -H 'Content-Type: application/json' \
  -d "{\"device_code\":\"<device_code>\"}"
# ... pakai access_token:
curl -s localhost:8002/api/plugin/books -H "Authorization: Bearer <token>"
```

## Publikasi ke Plugin Hub (otomatis, tanpa PR)

1. Buat repository **GitHub publik** dari root folder ini.
2. Tambah topic repo: `crosspoint-plugin`.
3. Pastikan hanya ada satu direct-child `*.crosspoint-plugin/` dan
   `manifest.json -> name` == stem folder (`nidhibooks`).
4. Tag `1.0.0` (atau `v1.0.0`) → buka **GitHub Release non-draft, non-prerelease**
   (opsional: lampirkan ZIP dari `tools/pack.ps1` untuk sideload).
5. Katalog Plugin Hub refresh tiap 3 jam — plugin muncul di **Community Plugins**.

Setiap perubahan runtime yang harus diterima user terpasang → naikkan
`version` (MAJOR.MINOR.PATCH) dan rilis tag baru (tag lama bersifat immutable).
