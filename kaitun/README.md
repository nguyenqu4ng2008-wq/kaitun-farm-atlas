# Kaitun Farm (standalone, derived from Atlas BSS)

Script farm riêng biệt được tách từ mã nguồn `atlasbss/src` (bản tải ngày 2026-12-26), bỏ toàn bộ UI library / config UI / tính năng không liên quan farm và thay bằng HUD tối giản. Script đầu ra để chạy trực tiếp:

- `../kaitun_farm.lua` (bản copy của `dist/kaitun_farm.lua`)

## Cách dùng

1. Vào Roblox, đợi game load xong (hoặc chạy khi đang ở lobby).
2. Chạy `kaitun_farm.lua` bằng executor đã hỗ trợ `getconnections`, `hookfunction`, `newcclosure`, `debug.getupvalue`, `getgenv`/`gethui`.
3. Script tự:
   - chờ game và màn hình load xong,
   - kiểm tra executor,
   - nạp field zones + defaults config của Atlas (trừ schema Config UI),
   - bật sẵn cấu hình farm kaitun,
   - nhận hive trống nếu chưa có hive,
   - gắn listener và đăng ký các task farm,
   - chạy vòng farm theo Heartbeat.

HUD góc trên bên trái hiển thị trạng thái hiện tại, field đang farm, nút **Pause / Resume**.
Thông báo (lỗi task, cảnh báo listener...) hiện ở góc trên bên phải.

## Cấu hình mặc định

Các khóa dưới đây được ép bật trong `src/kaitun.luau` (trùng với key farming của Atlas BSS):

```lua
field = "Dandelion Field"
autofarm = true

smiley = true
gummy_star = true
petals = true
clouds = true
scorching = true
precise = true
precise_mark = true
pop_star = true

combo = true
combo_amount = 100
coconuts = true
showers = true

convert_honey = true
convert_honey_at = 100
convert_wait = false
convert_precise_stand = true
convert_precise_stand_at = 75
convert_instant = false
convert_field = false
convert_reset = false
convert_balloon = false
```

### Ghi đè trước khi chạy

Đặt `getgenv().KaitunConfig` trước khi execute script. Ví dụ:

```lua
getgenv().KaitunConfig = {
    field = "Coconut Field",
    convert_honey_at = 90,
    marks = true,
    balloons = true,
    blooms = true,
    leaves = true,
    petals = false,
    face_blooms = true,
    face_balloons = true,
    duped_tokens = true,
    sprouts_enabled = true,
    sprouts_plant = true,
    sprouts_amount = 5,
    combo_amount = 50,
}
loadstring(game:HttpGet(".../kaitun_farm.lua"))()
```

Mọi key trong `Config.Defaults` của Atlas BSS đều có thể ghi đè theo cách này (xem `src/ui_schema/2.farming.luau` và `src/core/config.types.luau`). Một số key hay dùng:

- `field`: tên field (mặc định `Dandelion Field`).
- `autofarm`: bật/tắt farm (có thể bật lại bằng nút Resume).
- `clouds`, `balloons`, `leaves`, `blooms`, `marks`, `fuzzbombs`, `duped_tokens`, `honey_tokens`.
- `sprouts_enabled` + `sprouts_plant` + `sprouts_amount`.
- `face_balloons`, `face_gballoons`, `face_bubbles`, `face_gbubbles`, `face_blooms`, `face_center`, `face_direction`, `face_fires`.
- `convert_honey`, `convert_honey_at`, `convert_precise_stand`, `convert_balloon`...
- `toys_enabled`, `honeystorm`, `wealth_clock`, `sprout_summoner`, `meteor` (task toys có sẵn, mặc định tắt).

Lưu ý: các listener như `balloons`, `blooms`, `duped_tokens`, `leaves`, `face_*` được gắn **lúc khởi động** theo `KaitunConfig`; không phải cờ runtime có UI để bật tắt sau khi script đã chạy. `Pause/Resume` chỉ tác động `autofarm`.

## Tính năng có trong script

- **Farm chính**: `setfield`, `movetofield`, `convert`, `mask`, `sprinklers`, `materials`, `autodig` (qua `tabs/2.farming`).
- **Token / sự kiện**: `smiley`, `combo` (combo coconuts), `coconuts`, `showers`, `petals`, `clouds`, `blooms`, `fuzzbombs`, `bubbles`, `leaves`, `precise`, `preciseavoid`, `precisemaintain`, `flames`, `xflame`, `xflamelineup`, `token`, `tokenlink`, `prioritytoken`, `dupedsmiley`, `dupedbear`, `dupedtokens`, `sprouts`.
- **Tránh vật cản / mob**: `mondo`, `snail`, `vicious`, `aphid`, `overlap`, `flower`, `mobs` (stub).
- **Khác**: `menus` (NPC dialog), `passives` (interrupt), `toys` (tùy chọn).

## Không có trong bản standalone

- UI library đầy đủ, tab cài đặt, modal, config save/load/autoload ra thư mục `atlas/`.
- `follow` player / websocket / webhook / quests / RBC / planters / combat / stickers / memory match / badge / guiding (các task không được đăng ký hoặc không gắn listener).
- Không ghi file trong lúc khởi động.

## Cấu trúc mã nguồn

- `src/kaitun.luau`: entry point mới thay cho `src/main.luau` gốc.
- `src/kaitun_ui.luau`: HUD + `State.Console` + `State.Notify` tối giản.
- `src/kaitun_setup.luau`: danh sách task farm được đăng ký (rút gọn từ `src/tasks/setup.luau`).
- `src/main.luau`, `src/tasks/setup.luau`: giữ nguyên bản gốc để tham chiếu; không dùng khi bundle `kaitun.luau`.
- `darklua.json`: cấu hình bundle như bản gốc (bật license comment AGPL ở đầu file).
- `LICENSE`: AGPL-3.0-only.

## Build lại

Yêu cầu: `lune` và `darklua`.

```powershell
cd kaitun
lune run .vscode/gen_types.luau
darklua process -c darklua.json src/kaitun.luau dist/kaitun_farm.lua
Copy-Item dist\kaitun_farm.lua ..\kaitun_farm.lua -Force
```

Kiểm tra cú pháp / parse bundle:

```powershell
luau-compile --null ..\kaitun_farm.lua
```

## Giới hạn xác minh

- Đã kiểm tra tĩnh: `lune` sinh `src/types.luau` thành công; `darklua` bundle thành công (1 file, 713.410 bytes, 28 KLOC); `luau-compile --null` pass (834 KB bytecode). `kaitun_diag.lua` cũng pass `luau-compile --null`.
- SHA-256 của `kaitun_farm.lua`: `2CD63D867A13572D7B9E047BA80351F906A0B95B4F0093F6D607C14A4EC0E5E0`.
- `luau-lsp analyze` trên 3 file mới chỉ báo các global đặc thù executor (`getgenv`, `gethui`, `getconnections`, `hookfunction`, `getsenv`...) không có trong bộ definitions chung; toàn bộ source Atlas còn lại báo lỗi do thiếu definitions riêng của game (workspace fields, executor APIs) — đây là lỗi có sẵn của source gốc khi phân tích bằng definitions chung.
- Chưa chạy thử trong Roblox/executor thật; hành vi runtime phụ thuộc phiên bản game và executor, chưa được xác minh.

## Xử lý sự cố khi chạy trên Roblox thật

1. **Không dùng link raw khi repo còn private** — repo private trả `404` cho `raw.githubusercontent.com`; hãy chạy file `kaitun_farm.lua` local hoặc chuyển repo sang Public.
2. **Chạy sau khi đã vào game** — đợi nhân vật spawn, không chạy ở màn hình chờ/lobby.
3. **Chạy `kaitun_diag.lua`** trong cùng executor để xem mục nào `FAIL`:
   - thiếu hàm executor (`getconnections`, `hookfunction`, `newcclosure`, `restorefunction`, `getsenv`, `getrenv`, `getthreadidentity`, `setthreadidentity`, `loadstring`, `debug.getupvalues`, `debug.setupvalue`...): executor không đủ hỗ trợ;
   - thiếu `PlayerGui/ScreenGui/NPC`, `MinigameLayer`, `Camera/Controllers/NPC`: chạy sai thời điểm hoặc game đổi cấu trúc;
   - `Events.*` / `NPC.ButtonOverlay.MouseButton1Click` không có connection `[1]`: executor không thấy connection hoặc game đã update;
   - upvalue `LocalPlanters` / `ClientStatCache` sai kiểu: source Atlas đã lệch với phiên bản game hiện tại.
4. **Bản `kaitun.luau` mới** tự kiểm tra hàm executor, chờ các đường dẫn UI game và báo lỗi khởi động qua `warn` + thông báo CoreGui thay vì dừng im lặng. Nếu vẫn lỗi, thông báo sẽ ghi rõ stage và traceback.

## Giấy phép

Kế thừa từ Atlas BSS: AGPL-3.0-only (GNU Affero General Public License v3, không phải bản sau). Giữ nguyên thông báo bản quyền và `LICENSE` khi phân phối lại.
