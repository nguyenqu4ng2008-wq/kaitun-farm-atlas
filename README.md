# Kaitun Farm Atlas

Script farm standalone **Kaitun Farm** được tách từ mã nguồn Atlas BSS (`f4b2956d13`), giấy phép **AGPL-3.0-only**.

> **Repo đang để private.** Link `raw.githubusercontent.com` của repo private trả về **404** khi không có token, nên `loadstring(game:HttpGet(...))` sẽ không chạy. Hãy chạy trực tiếp file `kaitun_farm.lua` đã tải, hoặc chuyển repo sang **Public** rồi mới dùng link raw bên dưới.

## Nội dung repo

| Đường dẫn | Mô tả |
|---|---|
| `kaitun_farm.lua` | Script đã bundle, chạy trực tiếp bằng executor |
| `kaitun_diag.lua` | Script chẩn đoán môi trường executor/game (không hook, không farm) |
| `kaitun/dist/kaitun_farm.lua` | Bản copy của script trong project |
| `kaitun/src/kaitun.luau` | Entry point standalone (thay `src/main.luau`) |
| `kaitun/src/kaitun_ui.luau` | HUD + Console/Notify tối giản |
| `kaitun/src/kaitun_setup.luau` | Đăng ký task farm rút gọn |
| `kaitun/README.md` | Hướng dẫn chi tiết, cấu hình, build, giới hạn |
| `kaitun/LICENSE` | AGPL-3.0-only |

## Cách chạy

1. Vào Roblox, đợi vào trong Beeswarm và nhân vật spawn xong.
2. Chạy `kaitun_farm.lua` trực tiếp trong executor (kéo file vào executor hoặc dùng chức năng execute file), **không cần link raw**.
3. Nếu script không chạy, chạy `kaitun_diag.lua` trước và đọc các dòng `FAIL` trong console.

Sau khi repo được chuyển sang Public, có thể dùng:

```lua
getgenv().KaitunConfig = {
    field = "Dandelion Field",
    -- marks = true, balloons = true, blooms = true, ...
}
loadstring(game:HttpGet("https://raw.githubusercontent.com/nguyenqu4ng2008-wq/kaitun-farm-atlas/main/kaitun_farm.lua"))()
```

Chi tiết xem [`kaitun/README.md`](kaitun/README.md).

## Giấy phép

Kế thừa Atlas BSS: **GNU Affero General Public License v3.0 (AGPL-3.0-only)**. Giữ nguyên `LICENSE` và thông báo bản quyền khi phân phối lại.
