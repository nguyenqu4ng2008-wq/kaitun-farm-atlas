# Kaitun Farm Atlas (A-Z Autopilot)

Script farm standalone **Kaitun A-Z** được tách và mở rộng từ mã nguồn Atlas BSS (`f4b2956d13`), giấy phép **AGPL-3.0-only**. Mục tiêu: chạy một lần và tự động toàn bộ quy trình team Blue từ mới bắt đầu tới endgame (farm, nhiệm vụ, lên cấp ong, mua/trang bị, di chuyển xuyên vật thể, tối ưu FPS, UI).

Repo **Public**: `nguyenqu4ng2008-wq/kaitun-farm-atlas` (nhánh `main`).

## Nội dung repo

| Đường dẫn | Mô tả |
|---|---|
| `kaitun_farm.lua` | Script đã bundle (v2.0.0), chạy trực tiếp bằng executor |
| `kaitun_diag.lua` | Script chẩn đoán môi trường executor/game (không hook, không farm) |
| `kaitun/dist/kaitun_farm.lua` | Bản copy của script trong project |
| `kaitun/src/kaitun.luau` | Entry point standalone (thay `src/main.luau`) |
| `kaitun/src/kaitun_az.luau` | Điều phối A-Z, nạp cấu hình mặc định và override |
| `kaitun/src/kaitun_quests.luau` | Auto nhận/nộp quest NPC + tự chọn field theo nhiệm vụ |
| `kaitun/src/kaitun_progression.luau` | Lộ trình Blue 5 giai đoạn, mã quà, mua/trang bị, cho ong ăn Treat |
| `kaitun/src/kaitun_movement.luau` | Bay + noclip tới NPC/shop rồi trả lại farm bình thường |
| `kaitun/src/kaitun_perf.luau` | 3 profile hiệu năng (Off / Balanced / Max FPS) |
| `kaitun/src/kaitun_ui.luau` | HUD 6 tab (Home, Quests, Blue A-Z, Move, Perf, Logs) + console + thông báo |
| `kaitun/src/kaitun_setup.luau` | Đăng ký task farm rút gọn |
| `kaitun/README.md` | Hướng dẫn chi tiết, cấu hình, build, giới hạn |
| `kaitun/LICENSE` | AGPL-3.0-only |

## Cách chạy

1. Vào Roblox, đợi vào trong Beeswarm và nhân vật spawn xong.
2. Chạy `kaitun_farm.lua` trực tiếp trong executor, hoặc dùng link raw:

```lua
getgenv().KaitunConfig = {
    field = "Coconut Field",          -- để nil/"" để A-Z tự chọn field
    az_performance = "Balanced",      -- "Off" | "Balanced" | "Max FPS"
    az_flight = true,
    az_flight_always = false,
}
loadstring(game:HttpGet("https://raw.githubusercontent.com/nguyenqu4ng2008-wq/kaitun-farm-atlas/main/kaitun_farm.lua"))()
```

3. Nếu script không chạy, chạy `kaitun_diag.lua` trước và đọc các dòng `FAIL` trong console.
4. Giao diện góc trên bên trái có 6 tab để bật/tắt từng phần ngay trong game; nút **PAUSE / RESUME** tạm dừng farm.

Chi tiết xem [`kaitun/README.md`](kaitun/README.md).

## Giấy phép

Kế thừa Atlas BSS: **GNU Affero General Public License v3.0 (AGPL-3.0-only)**. Giữ nguyên `LICENSE` và thông báo bản quyền khi phân phối lại.
