![title](https://cdn.discordapp.com/attachments/1027004645912088686/1300262386011476019/hud.jpg?ex=67203336&is=671ee1b6&hm=19669587a83114d4410f36a00714c6b553693688ae5788517dd80ce8461979bc&)

# qbx_hud

Shows UI elements such as health, hunger, thirst, etc.

## Custom indicators

Client resources can add circular indicators alongside the player HUD:

```lua
exports.qbx_hud:AddCustomIndicator({
    id = 'example:effect',
    icon = 'fas fa-pills',
    color = '#ff0000',
    value = 75,
    label = 'Effect level',
    alwaysShow = false,
})
exports.qbx_hud:UpdateCustomIndicator('example:effect', 50, '#ff9900')
exports.qbx_hud:RemoveCustomIndicator('example:effect')
```

`AddCustomIndicator`, `UpdateCustomIndicator`, and `RemoveCustomIndicator` return
`true` on success and `false` for invalid arguments, missing indicators, or an ID
owned by another resource. Re-adding an ID from the same resource replaces all its
settings. Use a unique ID (up to 64 characters); icon, color, and label strings
are limited to 128 characters. Only `id` is required when adding an indicator.
Defaults are a white circle, value `0`, the ID as its label, and `alwaysShow = false`.
Values must be finite numbers and are clamped to `0`–`100`.

An indicator is hidden at `0` unless `alwaysShow` is `true`; the normal player HUD
visibility still applies. The label is available as a tooltip and accessibility
label. `GetCustomIndicators()` returns a snapshot keyed by ID; changing that table
does not update the HUD. Indicators are removed when their owning resource stops
or the player logs out. Add them again for a new character session or when
`qbx_hud` restarts. Indicators added before the browser is ready are synchronized
once the HUD mounts.

## Stress events

Client resources can change the player's stress:

```lua
TriggerServerEvent('hud:server:GainStress', amount, silent)
TriggerServerEvent('hud:server:RelieveStress', amount, silent)
```

`amount` must be greater than `0` and at most `100`. Pass `true` as `silent` when your
resource already tells the player what happened, so they only see your notification.

## Features

### Player HUDs
- Hunger
- Thirst
- Health
- Voice Volume
- Armor
- Stamina
- Stress
- Oxygen
- Parachute
- Radio
- Money

### Vehicle HUDs
- Altitude
- Speed
- Nitro
- Harness Health
- Seatbelt Status
- Engine Health
- Fuel

### Settings Menu
Each player can customize the look and feel of their own HUD through a settings menu.
The **default key** is **"I"**, but each player can rebind this. One can also open the settings menu using **"/menu"**

## Previews

### all radials
![all radials](https://user-images.githubusercontent.com/91661118/143668930-e9475c53-284c-4054-ad9c-88aa98f76768.png)
### dead health
![dead](https://user-images.githubusercontent.com/91661118/143668617-3f41913f-506e-4c40-bc97-99c0e02eaec6.png)
### engine health
![engine](https://user-images.githubusercontent.com/91661118/143668642-22269059-8220-4b78-8f24-3c3661b7e82f.png)
### altitude
![altitude](https://user-images.githubusercontent.com/91661118/143668687-89ae10b6-9acc-4d68-845d-97db67d3d6de.png)
### parachute
![parachute](https://user-images.githubusercontent.com/91661118/143668699-a9d50ee4-1168-401b-bf92-8ba80a696e6e.png)
### armed
![armed](https://user-images.githubusercontent.com/91661118/143668646-baac9848-56e5-436b-922a-b35e50ed335f.png)
### cinematic
![cinematic](https://user-images.githubusercontent.com/91661118/143668651-74e90ac0-11ad-447a-b27c-1542dd10edfd.png)
### cruise
![cruise](https://user-images.githubusercontent.com/91661118/143668654-1b843009-c791-4482-807d-352b75707d42.png)
### harness
![harness](https://user-images.githubusercontent.com/91661118/143668664-bd03289a-286f-4165-9447-25b16b5b0c8e.png)
### cash
![cash](https://user-images.githubusercontent.com/91661118/143668667-a8e2e856-94be-45c4-9751-39e71315b303.png)
### bank
![bank](https://user-images.githubusercontent.com/91661118/143668668-fed140e6-9043-4daa-8aba-36feac3f9b78.png)
### nitro
![nitro](https://user-images.githubusercontent.com/91661118/143668672-8a164eb0-aca5-4e00-a99f-56c64e4d5069.png)
### stamina
![stamina](https://user-images.githubusercontent.com/91661118/143668678-3327c0bf-7e3b-4fe5-b6e5-da6e4054a47a.png)
### oxygen
![oxygen](https://user-images.githubusercontent.com/91661118/143668693-d623822b-fc78-499a-baa3-a86e29504044.png)
### radio (outdated color)
![radio](https://user-images.githubusercontent.com/91661118/143668707-eb4bb5e7-5900-4dd8-b500-5fc745a7c146.png)
