# Kaitun Farm Atlas

Script farm standalone **Kaitun Farm** được tách từ mã nguồn Atlas BSS (`f4b2956d13`), giấy phép **AGPL-3.0-only**.

## Nội dung repo

| Đường dẫn | Mô tả |
|---|---|
| `kaitun_farm.lua` | Script đã bundle, chạy trực tiếp bằng executor |
| `kaitun/dist/kaitun_farm.lua` | Bản copy của script trong project |
| `kaitun/src/kaitun.luau` | Entry point standalone (thay `src/main.luau`) |
| `kaitun/src/kaitun_ui.luau` | HUD + Console/Notify tối giản |
| `kaitun/src/kaitun_setup.luau` | Đăng ký task farm rút gọn |
| `kaitun/README.md` | Hướng dẫn chi tiết, cấu hình, build, giới hạn |
| `kaitun/LICENSE` | AGPL-3.0-only |

## Dùng nhanh

```lua
getgenv().KaitunConfig = {
    field = "Dandelion Field",
    -- marks = true, balloons = true, blooms = true, ...
}
loadstring(game:HttpGet("https://raw.githubusercontent.com/nguyenqu4ng2008-wq/kaitun-farm-atlas/main/kaitun_farm.lua"))()
```

Repo **private**: cần token GitHub có quyền đọc repo nếu tải qua `raw.githubusercontent.com`/API, hoặc dùng file `kaitun_farm.lua` đã tải sẵn.

Chi tiết xem [`kaitun/README.md`](kaitun/README.md).

## Giấy phép

Kế thừa Atlas BSS: **GNU Affero General Public License v3.0 (AGPL-3.0-only)**. Giữ nguyên `LICENSE` và thông báo bản quyền khi phân phối lại.
