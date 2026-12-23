# Cosmo Client

GUI-скрипт для Roblox (Delta Executor): перетаскиваемая кнопка `menu`, панель с блюром, вкладка `Cheats` с `Fly` (шестерёнка открывает слайдер скорости полёта от базовой 55 до 100), `Noclip`, `ESP` (настройки: ХП, дистанция, ник, трейсеры — белые линии от центра экрана к другим игрокам, в том числе когда игрок повернулся спиной: линия остаётся и ведёт назад), `Speed` (слайдер от базовой скорости до 100) и `Infinite Jump`, вкладка `Visuals` с `Aura` (три вида: светящиеся кубики, летающие вокруг персонажа; вращающийся светящийся круг вокруг него; светящиеся многослойные крылья за спиной, которые медленно машут; шестерёнка открывает выбор вида и цвета — те же 9 цветов, что и в теме; по умолчанию кубики и чёрный цвет), переключатель `Jump Circle` (при прыжке оставляет на земле светящийся круг в месте прыжка; шестерёнка открывает выбор цвета — те же 9 цветов, по умолчанию чёрный), настройки языка EN/RU, выбор темы (9 цветов: красный, оранжевый, жёлтый, зелёный, голубой, синий, фиолетовый, белый, чёрный по умолчанию), приветствие и копирование Discord-ссылки.

## Запуск в Delta

Вставь в Delta этот загрузчик:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/lewnemosh/cosmo-client/main/cosmo_client.lua"))()
```

Или с запасной ссылкой (если raw GitHub недоступен):

```lua
local ok,s=pcall(function() return game:HttpGet("https://raw.githubusercontent.com/lewnemosh/cosmo-client/main/cosmo_client.lua") end)
if not ok or not s or s=="" then s=game:HttpGet("https://cdn.jsdelivr.net/gh/lewnemosh/cosmo-client@main/cosmo_client.lua") end
loadstring(s)()
```

## Файлы

- `cosmo_client.lua` — полный скрипт.
- `loader.lua` — короткий загрузчик.
