# Kaitun A-Z (standalone, derived from Atlas BSS)

Script treo máy một chạy cho **team Blue** trong Bee Swarm Simulator, tách từ `atlasbss/src` (bản tải 2026-12-26) và mở rộng thành autopilot từ đầu tới cuối: farm, làm/nộp nhiệm vụ, tự chọn field, lên cấp ong, mua & trang bị đồ theo lộ trình, bay xuyên vật thể, tối ưu hiệu năng và HUD 6 tab.

Script đầu ra để chạy trực tiếp: `../kaitun_farm.lua` (bản copy của `dist/kaitun_farm.lua`).

## Cách dùng

1. Vào Roblox, đợi game load xong và nhân vật spawn (đứng trong game, không chạy ở lobby).
2. Chạy `kaitun_farm.lua` bằng executor đã hỗ trợ `getconnections`, `hookfunction`, `newcclosure`, `restorefunction`, `getsenv`, `getrenv`, `getthreadidentity`, `setthreadidentity`, `loadstring`, `debug.getupvalue`, `debug.getupvalues`, `debug.setupvalue`, `getgenv`/`gethui`.
3. Script tự:
   - chờ game + UI load, kiểm tra executor, báo lỗi khởi động qua `warn` + CoreGui notification;
   - nạp field zones + defaults config của Atlas (trừ schema Config UI để không ghi file);
   - ép preset farm, nhận hive trống nếu chưa có;
   - gắn listener, đăng ký task farm rút gọn và chạy vòng Heartbeat;
   - khởi động A-Z autopilot (quests, gear/promo/bee feed, flight/noclip, performance, HUD).

## Giao diện HUD (6 tab)

- **Home**: giai đoạn hiện tại, số ong, số quest, field, đồ tiếp theo, mã quà đã đổi, nút `PAUSE / RESUME`, `RUN A-Z NOW`, `STOP FLIGHT`, công tắc `A-Z Autopilot Master`.
- **Quests**: bật/tắt auto quest, auto nhận/nộp, auto chọn field theo quest, auto field theo số ong, giữ quest Polar Bear; xem quest đang làm và hành động kế tiếp.
- **Blue A-Z**: auto mua & trang bị đồ, đổi mã quà, auto cho ong ăn Treat cơ bản; danh sách tài nguyên cần giữ lại.
- **Move**: bật bay xuyên vật thể, noclip khi di chuyển, luôn bay (WASD), nút `TOGGLE FLY` / `TOGGLE NOCLIP`.
- **Perf**: chọn `Off`, `Balanced`, `Max FPS` (điều khiển trực tiếp các khóa ẩn token/particle/ong/hoa/balloon/decoration/3D của Atlas).
- **Logs**: nhật ký hoạt động theo thời gian thực.

Kéo bằng thanh tiêu đề, thu gọn bằng nút `-`. Thông báo hiện góc trên bên phải.

## Lộ trình Blue tự động (`src/kaitun_progression.luau`)

| Giai đoạn | Số ong | Trọng tâm |
|---|---|---|
| 1 | 0–25 | Scissors, Port-O-Hive, Yellow Belt/Boots, Beekeeper's Mask, Propeller Hat, Bubble Wand |
| 2 | 25–40 | Parachute, Elite Guard, Porcelain Dipper, Bubble Mask, Cobalt/Crimson Guard, Polar Power |
| 3 | 40–45 | Diamond Mask, Petal Belt/Wand, Coconut Canister/Clogs, Gummy Mask |
| 4 | 45–50 / lvl 15 | Supreme Saturator, ổn định farm Blue (Coconut / Mountain Top / Pine Tree Forest) |
| 5 | lvl 15–20 | Tide Popper, Planters, Coconut Belt, Gifted Mythics |

- Ưu tiên NPC: `Mother Bear > Onett > Spirit Bear > Science Bear > Polar Bear > Panda Bear > Dapper Bear > Black Bear > Brown Bear`.
- Mã quà tự đổi: `BeesBuzz123`, `38217`, `BopMaster`, `Connoisseur`, `Crawlers`, `Nectar`, `Roof`, `Wax`.
- **Giữ lại, không dùng để mua đồ/ticket**: Star Egg, Diamond Egg, Star Jelly, Gumdrop, Stinger, Glitter, Moon Charm.
- Không mua ticket/gumdrops/stingers bằng ticket; ưu tiên Nectar `Comforting` + `Motivating`.
- Mọi mua bán đi qua `Events.ClientCall("PlayerPurchase", name)` nên server vẫn kiểm tra toàn bộ chi phí & điều kiện; button feed chỉ bấm tác vụ `Treat`/`Level Up` cơ bản, không đụng vào Star Treat / Star Jelly / Gumdrop.

## Cấu hình

### Preset farm mặc định (`src/kaitun.luau`)

```lua
field = "Dandelion Field", -- A-Z sẽ tự đổi theo quest / số ong nếu az_field_auto = true
autofarm = true, smiley = true, gummy_star = true, petals = true,
clouds = true, scorching = true, precise = true, precise_mark = true, pop_star = true,
combo = true, combo_amount = 100, coconuts = true, showers = true,
convert_honey = true, convert_honey_at = 100, convert_precise_stand = true, convert_precise_stand_at = 75
```

### Tuỳ chọn A-Z (`src/kaitun_az.luau`)

Set trước khi execute qua `getgenv().KaitunConfig`, hoặc đổi trực tiếp trong HUD / `_G.KaitunFarm.Config.Values`:

```lua
getgenv().KaitunConfig = {
    --farm keys ...
    az_enabled = true,        -- master A-Z
    az_quests = true,         -- tự nhận/nộp quest NPC
    az_quest_claim = true,    -- tự bấm dialog NPC
    az_quest_field = true,    -- ưu tiên field của quest đang làm
    az_field_auto = true,     -- tự chọn field theo quest hoặc số ong
    az_polar = true,          -- giữ quest Polar Bear lặp lại (Polar Power)
    az_gear = true,           -- tự mua & trang bị đồ theo lộ trình
    az_promo = true,          -- tự đổi mã quà
    az_bee_level = true,      -- tự bấm Feed Treat / Level Up cơ bản
    az_flight = true,         -- bay xuyên vật thể khi đi NPC/shop
    az_noclip = true,         -- tắt collide trong lúc bay
    az_flight_always = false, -- giữ chế độ bay liên tục (WASD)
    az_performance = "Balanced", -- "Off" | "Balanced" | "Max FPS"
    az_ui_refresh = 0.25,
    az_xmas = false,
    az_npc_priority = nil,    -- mảng NPC tuỳ chỉnh (mặc định theo guide)
}
```

Runtime API: `_G.KaitunFarm.AZ` (`Start`, `ForceTick`, `Status`, `Progression`, `Quests`, `Movement`, `Perf`).

## Cấu trúc mã nguồn

- `src/kaitun.luau`: entry point + boot hardening.
- `src/kaitun_az.luau`, `src/kaitun_progression.luau`, `src/kaitun_quests.luau`, `src/kaitun_movement.luau`, `src/kaitun_perf.luau`: các module A-Z mới.
- `src/kaitun_ui.luau`: HUD + `State.Console` + `State.Notify`.
- `src/kaitun_setup.luau`: danh sách task farm được đăng ký.
- `src/main.luau`, `src/tasks/setup.luau`: giữ nguyên bản gốc để tham chiếu; không dùng khi bundle `kaitun.luau`.
- `darklua.json`: cấu hình bundle như bản gốc (chèn license AGPL ở đầu file).

## Không có trong bản standalone

- UI library đầy đủ của Atlas, tab cài đặt, modal, lưu/tự nạp config ra thư mục `atlas/`.
- Combat/RBC, planters (gieo & thu hoạch tự động), webhook/websocket, follow player, auto mask đầy đủ theo từng loại token, auto materials, stickers, memory match, badge, guiding.
- `NectarPotStore` không tự gọi (đòi 5 ticket + pot tag riêng); nectar được giữ bằng cách không tự thu planter.

## Build lại

Yêu cầu: `lune`, `darklua`, `luau-compile` (tuỳ chọn kiểm tra).

```powershell
cd kaitun
lune run .vscode/gen_types.luau
darklua process -c darklua.json src/kaitun.luau dist/kaitun_farm.lua
Copy-Item dist\kaitun_farm.lua ..\kaitun_farm.lua -Force
luau-compile --null ..\kaitun_farm.lua
```

## Giới hạn xác minh

- Đã kiểm tra tĩnh: `lune` sinh `src/types.luau`; `darklua` bundle thành công **747.425 bytes / 30 KLOC**; `luau-compile --null` pass (865 KB bytecode); `luau-lsp analyze` trên 6 module mới chỉ báo global đặc thù executor (`getgenv`, `gethui`, `getconnections`), không còn lỗi type nội bộ.
- SHA-256 `kaitun_farm.lua`: `0ED3FF318151FE5CEA3F20279A73DDCF488521D1BF7899BF764463F88DE18E58`.
- Chưa chạy thử trong Roblox/executor thật; hành vi runtime phụ thuộc phiên bản game và executor. Các thao tác mua quest/gear đều đi qua event của game nên server vẫn từ chối nếu điều kiện chưa đạt.

## Xử lý sự cố khi chạy trên Roblox thật

1. Chạy sau khi đã vào game và nhân vật đã spawn.
2. Chạy `kaitun_diag.lua` để xem mục nào `FAIL` (hàm executor, `PlayerGui/ScreenGui/NPC`, `Events.*`, upvalue `ClientStatCache`...).
3. Nếu quest không tự nhận/nộp: kiểm tra tab **Logs** và **Quests**, đảm bảo `az_quests`/`az_quest_claim`/`az_enabled` bật và NPC tồn tại trong `workspace.NPCs`.
4. Nếu bay không hoạt động: bật `az_flight` + `az_noclip`, thử `TOGGLE FLY` ở tab **Move**; một số executor chặn `BodyVelocity`/`PlatformStand`.

## Giấy phép

Kế thừa từ Atlas BSS: AGPL-3.0-only (GNU Affero General Public License v3, không phải bản sau). Giữ nguyên thông báo bản quyền và `LICENSE` khi phân phối lại.
