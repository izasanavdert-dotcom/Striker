extends Node3D

# CS 2 Mobile — Complete 3D Self-Contained Godot 4 Project
# Features: CS2-style Menu (Play / Inventory / Settings), Skins for all guns + Butterfly & M9 Bayonet,
# Crosshair & Sensitivity settings, HUD Button Layout + Size + Opacity Editor,
# Specific Grenade Selector (HE, Flash, Smoke, Molly), 5v5 & 10v10, Dust 2 / Mirage / Inferno.

const MAP_SCALE := 0.04
const MAP_W := 96.0
const MAP_H := 80.0
const WIN_ROUNDS := 5
const BUY_DURATION := 40.0
const HUD_CFG_PATH := "user://hud_layout.cfg"
const SETTINGS_CFG_PATH := "user://settings.cfg"

const WEAPONS := {
	"knife":     {"name": "Нож (Стандарт)", "slot": "knife",   "price": 0,    "dmg": 45,  "rate": 0.45, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.8, "pellets": 1, "auto": false},
	"butterfly": {"name": "Нож-бабочка",    "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.9, "pellets": 1, "auto": false},
	"bayonet":   {"name": "Штык-нож M9",    "slot": "knife",   "price": 0,    "dmg": 50,  "rate": 0.46, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.8,  "speed": 6.8, "pellets": 1, "auto": false},
	"karambit":  {"name": "Керамбит",       "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"talon":     {"name": "Коготь (Talon)", "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.43, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"ursus":     {"name": "Нож Ursus",      "slot": "knife",   "price": 0,    "dmg": 47,  "rate": 0.44, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.8, "pellets": 1, "auto": false},
	"skeleton":  {"name": "Скелетный нож",  "slot": "knife",   "price": 0,    "dmg": 46,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"glock":     {"name": "Glock-18",       "slot": "pistol",  "price": 0,    "dmg": 22,  "rate": 0.18, "mag": 20, "res": 80,  "reload": 1.4, "spread": 0.03,  "range": 35.0, "speed": 6.0, "pellets": 1, "auto": false},
	"usps":      {"name": "USP-S",          "slot": "pistol",  "price": 0,    "dmg": 26,  "rate": 0.20, "mag": 12, "res": 48,  "reload": 1.4, "spread": 0.02,  "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"p250":      {"name": "P250",           "slot": "pistol",  "price": 300,  "dmg": 32,  "rate": 0.21, "mag": 13, "res": 52,  "reload": 1.4, "spread": 0.022, "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"deagle":    {"name": "Desert Eagle",   "slot": "pistol",  "price": 700,  "dmg": 56,  "rate": 0.36, "mag": 7,  "res": 35,  "reload": 1.7, "spread": 0.015, "range": 45.0, "speed": 5.8, "pellets": 1, "auto": false},
	"mac10":     {"name": "MAC-10",         "slot": "primary", "price": 1050, "dmg": 19,  "rate": 0.075,"mag": 30, "res": 120, "reload": 1.6, "spread": 0.055, "range": 26.0, "speed": 6.2, "pellets": 1, "auto": true},
	"mp9":       {"name": "MP9",            "slot": "primary", "price": 1250, "dmg": 21,  "rate": 0.08, "mag": 30, "res": 120, "reload": 1.6, "spread": 0.045, "range": 28.0, "speed": 6.1, "pellets": 1, "auto": true},
	"xm1014":    {"name": "XM1014",         "slot": "primary", "price": 2000, "dmg": 18,  "rate": 0.38, "mag": 7,  "res": 35,  "reload": 2.1, "spread": 0.085, "range": 18.0, "speed": 5.6, "pellets": 5, "auto": true},
	"galil":     {"name": "Galil AR",       "slot": "primary", "price": 1800, "dmg": 30,  "rate": 0.095,"mag": 35, "res": 105, "reload": 1.9, "spread": 0.03,  "range": 46.0, "speed": 5.6, "pellets": 1, "auto": true},
	"famas":     {"name": "FAMAS",          "slot": "primary", "price": 2050, "dmg": 30,  "rate": 0.09, "mag": 25, "res": 100, "reload": 1.9, "spread": 0.025, "range": 46.0, "speed": 5.7, "pellets": 1, "auto": true},
	"ak47":      {"name": "AK-47",          "slot": "primary", "price": 2700, "dmg": 36,  "rate": 0.10, "mag": 30, "res": 90,  "reload": 1.9, "spread": 0.025, "range": 50.0, "speed": 5.5, "pellets": 1, "auto": true},
	"m4a1s":     {"name": "M4A1-S",         "slot": "primary", "price": 2900, "dmg": 33,  "rate": 0.095,"mag": 25, "res": 75,  "reload": 1.8, "spread": 0.018, "range": 50.0, "speed": 5.7, "pellets": 1, "auto": true},
	"aug":       {"name": "AUG",            "slot": "primary", "price": 3300, "dmg": 34,  "rate": 0.095,"mag": 30, "res": 90,  "reload": 2.0, "spread": 0.016, "range": 55.0, "speed": 5.5, "pellets": 1, "auto": true},
	"ssg08":     {"name": "SSG 08",         "slot": "primary", "price": 1700, "dmg": 78,  "rate": 0.95, "mag": 10, "res": 40,  "reload": 2.0, "spread": 0.004, "range": 78.0, "speed": 6.0, "pellets": 1, "auto": false},
	"awp":       {"name": "AWP",            "slot": "primary", "price": 4750, "dmg": 115, "rate": 1.25, "mag": 5,  "res": 20,  "reload": 2.3, "spread": 0.002, "range": 85.0, "speed": 4.9, "pellets": 1, "auto": false}
}

const SKINS := {
	"default":     {"name": "Стандарт",           "rarity": Color(0.65, 0.68, 0.74), "main": Color(0.22, 0.24, 0.28), "accent": Color(0.42, 0.30, 0.18), "metal": 0.35},
	"asiimov":     {"name": "Asiimov",            "rarity": Color(0.95, 0.35, 0.25), "main": Color(0.94, 0.94, 0.96), "accent": Color(0.96, 0.45, 0.06), "metal": 0.20},
	"redline":     {"name": "Redline",            "rarity": Color(0.85, 0.28, 0.65), "main": Color(0.11, 0.12, 0.14), "accent": Color(0.88, 0.12, 0.14), "metal": 0.45},
	"fade":        {"name": "Fade (Градиент)",    "rarity": Color(0.95, 0.65, 0.18), "main": Color(0.92, 0.36, 0.62), "accent": Color(0.98, 0.72, 0.16), "metal": 0.75},
	"doppler":     {"name": "Doppler (Волны)",    "rarity": Color(0.92, 0.25, 0.35), "main": Color(0.14, 0.22, 0.62), "accent": Color(0.55, 0.15, 0.68), "metal": 0.80},
	"slaughter":   {"name": "Slaughter",          "rarity": Color(0.90, 0.22, 0.22), "main": Color(0.72, 0.12, 0.14), "accent": Color(0.92, 0.28, 0.24), "metal": 0.65},
	"hyperbeast":  {"name": "Hyper Beast",        "rarity": Color(0.92, 0.30, 0.30), "main": Color(0.16, 0.56, 0.72), "accent": Color(0.92, 0.32, 0.48), "metal": 0.30},
	"dragonlore":  {"name": "Dragon Lore",        "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.78, 0.62, 0.22), "accent": Color(0.16, 0.38, 0.24), "metal": 0.55},
	"casehard":    {"name": "Case Hardened",      "rarity": Color(0.55, 0.38, 0.92), "main": Color(0.24, 0.48, 0.85), "accent": Color(0.84, 0.66, 0.28), "metal": 0.82},
	"printstream": {"name": "Printstream",        "rarity": Color(0.95, 0.35, 0.30), "main": Color(0.95, 0.96, 0.98), "accent": Color(0.12, 0.13, 0.16), "metal": 0.25},
	"emerald":     {"name": "Gamma Emerald",      "rarity": Color(0.20, 0.88, 0.45), "main": Color(0.10, 0.65, 0.32), "accent": Color(0.28, 0.92, 0.52), "metal": 0.82}
}

const GRENADES := {
	"he":    {"name": "Осколочная (HE)", "short": "HE",    "price": 300, "color": Color(0.92, 0.22, 0.22)},
	"flash": {"name": "Световая",        "short": "FLASH", "price": 200, "color": Color(0.95, 0.95, 0.98)},
	"smoke": {"name": "Дымовая",         "short": "SMOKE", "price": 300, "color": Color(0.58, 0.64, 0.70)},
	"molly": {"name": "Молотов",         "short": "MOLLY", "price": 400, "color": Color(0.98, 0.48, 0.10)}
}

const MAPS := {
	"dust2": {
		"title": "Dust 2",
		"floor_col": Color(0.81, 0.70, 0.52),
		"wall_col": Color(0.69, 0.57, 0.41),
		"trim_col": Color(0.55, 0.43, 0.29),
		"box_col": Color(0.54, 0.37, 0.21),
		"walls": [
			# Perimeter
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			# T Spawn & Suicide divider
			[740, 1580, 160, 150, 4.4, "wall"], [1380, 1580, 180, 150, 4.4, "wall"],
			# B Tunnels (Upper & Lower)
			[340, 1180, 170, 340, 4.6, "wall"], [40, 1080, 170, 85, 4.6, "wall"],
			[340, 740, 190, 290, 4.6, "wall"], [40, 600, 150, 120, 4.6, "wall"],
			[680, 460, 140, 400, 4.6, "wall"], [680, 210, 140, 160, 4.6, "wall"],
			# B Site (Window, Double Stack, Back Plat)
			[200, 310, 95, 95, 2.2, "box"], [400, 250, 85, 75, 1.9, "box"], [460, 470, 75, 75, 1.5, "box"],
			# Mid, Xbox & Double Doors
			[820, 1080, 220, 180, 4.6, "wall"], [1320, 1040, 180, 260, 4.6, "wall"],
			[1070, 900, 80, 80, 1.85, "box"],
			[980, 620, 115, 45, 4.0, "door"], [1175, 620, 115, 45, 4.0, "door"],
			# CT Mid & CT Spawn
			[900, 250, 125, 140, 4.6, "wall"], [1420, 260, 160, 140, 4.6, "wall"], [1120, 180, 95, 75, 1.8, "box"],
			# Short A (Catwalk) & Stairs
			[1320, 720, 280, 110, 4.6, "wall"], [1640, 560, 110, 240, 4.6, "wall"],
			# Long A Doors, Pit & Car
			[1680, 1260, 260, 180, 4.6, "wall"], [2120, 1260, 240, 180, 4.6, "wall"],
			[1945, 1340, 75, 36, 4.0, "door"], [1720, 900, 160, 220, 4.6, "wall"],
			[2160, 820, 95, 95, 2.0, "box"],
			# A Site (Goose, A Box, Ramp)
			[1860, 380, 95, 95, 2.2, "box"], [2030, 250, 85, 75, 1.9, "box"], [2180, 440, 80, 80, 1.6, "box"]
		],
		"sites": {"A": Rect2(1800, 180, 480, 360), "B": Rect2(120, 140, 500, 420)},
		"spawns": {"T": Rect2(820, 1730, 660, 230), "CT": Rect2(920, 45, 560, 165)},
		"callouts": [
			["LONG A", Vector2(2040, 1120)], ["SHORT A", Vector2(1660, 620)],
			["MID", Vector2(1140, 860)], ["B TUNNELS", Vector2(280, 1080)]
		],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(600, 1620), Vector2(280, 1320),
			Vector2(280, 860), Vector2(340, 380), Vector2(1140, 980), Vector2(1120, 520),
			Vector2(1460, 920), Vector2(1680, 440), Vector2(2020, 1600), Vector2(2040, 1120),
			Vector2(2020, 660), Vector2(2020, 340), Vector2(1200, 120), Vector2(750, 430), Vector2(1580, 220)
		],
		"graph": {
			0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15],
			6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11],
			11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"mirage": {
		"title": "Mirage",
		"floor_col": Color(0.76, 0.65, 0.53),
		"wall_col": Color(0.75, 0.53, 0.40),
		"trim_col": Color(0.56, 0.35, 0.24),
		"box_col": Color(0.48, 0.33, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			# T Spawn -> Apps & Mid
			[560, 1520, 200, 180, 4.6, "wall"], [1520, 1520, 220, 180, 4.6, "wall"],
			# B Apartments & Market/Van
			[340, 1100, 180, 320, 4.6, "wall"], [340, 680, 180, 280, 4.6, "wall"],
			[680, 460, 160, 420, 4.6, "wall"], [230, 320, 95, 95, 2.0, "box"], [480, 270, 95, 85, 1.8, "box"],
			# Mid Boxes, Connector & Snipers Window
			[840, 960, 200, 260, 4.6, "wall"], [1360, 960, 200, 260, 4.6, "wall"],
			[1120, 880, 140, 80, 1.6, "box"], [980, 540, 150, 140, 4.6, "wall"], [1270, 540, 150, 140, 4.6, "wall"],
			# A Ramp, Palace & Tetris/Stairs/Ticket
			[1720, 1140, 220, 240, 4.6, "wall"], [2140, 1140, 220, 240, 4.6, "wall"],
			[1720, 680, 160, 260, 4.6, "wall"],
			[1920, 360, 95, 95, 2.2, "box"], [2120, 280, 90, 80, 1.8, "box"], [1840, 220, 80, 80, 1.7, "box"],
			# CT Spawn & Jungle
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1800, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [
			["PALACE / A RAMP", Vector2(2040, 1060)], ["CONNECTOR", Vector2(1580, 740)],
			["MID / WINDOW", Vector2(1180, 820)], ["B APPS", Vector2(240, 1020)]
		],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {
			0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15],
			6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11],
			11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"inferno": {
		"title": "Inferno",
		"floor_col": Color(0.65, 0.62, 0.57),
		"wall_col": Color(0.77, 0.69, 0.56),
		"trim_col": Color(0.64, 0.28, 0.20),
		"box_col": Color(0.46, 0.31, 0.18),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			# T Ramp & Mid split
			[760, 1540, 180, 180, 4.6, "wall"], [1400, 1540, 180, 180, 4.6, "wall"],
			# Banana & Coffins / Fountain on B
			[380, 1080, 180, 360, 4.6, "wall"], [40, 960, 160, 120, 4.6, "wall"],
			[380, 620, 180, 260, 4.6, "wall"], [680, 440, 160, 420, 4.6, "wall"],
			[220, 320, 95, 95, 2.0, "box"], [440, 240, 85, 85, 1.8, "box"],
			# Mid, Boiler & 2nd Mid
			[860, 1040, 220, 220, 4.6, "wall"], [1320, 1040, 200, 240, 4.6, "wall"],
			[1060, 620, 140, 140, 4.6, "wall"], [1320, 620, 180, 140, 4.6, "wall"],
			# Apartments & Pit / Graveyard on A
			[1720, 1160, 200, 240, 4.6, "wall"], [2140, 1160, 220, 240, 4.6, "wall"],
			[1720, 680, 160, 240, 4.6, "wall"],
			[1920, 360, 95, 95, 2.1, "box"], [2140, 280, 90, 80, 1.8, "box"],
			# CT Arch / Library
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1800, 180, 480, 360), "B": Rect2(120, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [
			["APARTMENTS A", Vector2(2040, 1040)], ["BOILER", Vector2(1560, 760)],
			["MID", Vector2(1180, 860)], ["BANANA", Vector2(240, 1020)]
		],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1420), Vector2(580, 1440), Vector2(240, 1180),
			Vector2(240, 740), Vector2(360, 380), Vector2(1180, 920), Vector2(1220, 480),
			Vector2(1580, 860), Vector2(1660, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {
			0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15],
			6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11],
			11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"aim_map": {
		"title": "Aim Map",
		"floor_col": Color(0.56, 0.58, 0.62),
		"wall_col": Color(0.42, 0.45, 0.50),
		"trim_col": Color(0.86, 0.46, 0.14),
		"box_col": Color(0.52, 0.36, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.4, "wall"], [0, 1960, 2400, 40, 5.4, "wall"],
			[0, 0, 40, 2000, 5.4, "wall"], [2360, 0, 40, 2000, 5.4, "wall"],
			# Symmetric Aim Arena Boxes & Headshot Pillars
			[520, 1380, 140, 120, 2.0, "box"], [1130, 1380, 140, 120, 2.4, "box"], [1740, 1380, 140, 120, 2.0, "box"],
			[520, 500, 140, 120, 2.0, "box"],  [1130, 500, 140, 120, 2.4, "box"],  [1740, 500, 140, 120, 2.0, "box"],
			[780, 940, 160, 120, 2.8, "wall"],  [1460, 940, 160, 120, 2.8, "wall"],
			[1140, 940, 120, 120, 1.7, "box"],
			[260, 920, 140, 160, 3.6, "wall"],  [2000, 920, 140, 160, 3.6, "wall"]
		],
		"sites": {"A": Rect2(1020, 820, 360, 360), "B": Rect2(1020, 820, 360, 360)},
		"spawns": {"T": Rect2(860, 1680, 680, 220), "CT": Rect2(860, 100, 680, 220)},
		"callouts": [
			["AIM ARENA", Vector2(1200, 1000)]
		],
		"waypoints": [
			Vector2(1200, 1780), Vector2(600, 1520), Vector2(1800, 1520),
			Vector2(600, 1000),  Vector2(1200, 1140), Vector2(1800, 1000),
			Vector2(600, 480),   Vector2(1800, 480),  Vector2(1200, 220)
		],
		"graph": {
			0:[1,2,4], 1:[0,3,4], 2:[0,4,5], 3:[1,4,6], 4:[0,1,2,3,5,6,7,8],
			5:[2,4,7], 6:[3,4,8], 7:[4,5,8], 8:[4,6,7]
		},
		"lanes": {"A_LONG": 5, "A_SHORT": 4, "MID": 4, "B_TUN": 3}
	}
}

const CROSSHAIR_COLORS := [
	["Зелёный", Color(0.18, 1.0, 0.30)],
	["Голубой", Color(0.20, 0.90, 1.0)],
	["Жёлтый",  Color(1.0, 0.90, 0.20)],
	["Красный", Color(1.0, 0.25, 0.25)],
	["Белый",   Color(0.98, 0.98, 0.98)]
]

# Match & Player Settings
var current_map: String = "dust2"
var game_mode: String = "5v5"
var team_size: int = 5
var bhop_speed: float = 0.0
var bhop_grace: float = 0.0
var player_team: String = "T"
var difficulty: String = "normal"
var match_started: bool = false
var edit_hud_mode: bool = false

var look_sensitivity: float = 1.0
var crosshair_color_idx: int = 0
var crosshair_size: float = 9.0
var crosshair_gap: float = 4.0
var crosshair_dot: bool = true

var equipped_knife: String = "butterfly"
var equipped_skins: Dictionary = {
	"knife": "fade", "butterfly": "doppler", "bayonet": "slaughter", "karambit": "fade", "talon": "casehard", "ursus": "slaughter", "skeleton": "emerald",
	"glock": "fade", "usps": "printstream", "p250": "asiimov", "deagle": "printstream",
	"mac10": "fade", "mp9": "hyperbeast", "xm1014": "redline", "galil": "redline",
	"famas": "asiimov", "ak47": "redline", "m4a1s": "printstream", "aug": "casehard",
	"ssg08": "dragonlore", "awp": "asiimov"
}
var inv_selected_weapon: String = "ak47"

# Game State
var score_t: int = 0
var score_ct: int = 0
var round_num: int = 1
var phase: String = "MENU"
var freeze_timer: float = 0.0
var buy_timer: float = 40.0
var round_timer: float = 105.0
var round_end_timer: float = 0.0

var bomb_state: String = "CARRIED"
var bomb_carrier: Dictionary = {}
var bomb_pos: Vector3 = Vector3.ZERO
var bomb_site: String = ""
var bomb_timer: float = 40.0
var bomb_beep_acc: float = 0.0
var bomb_mesh: MeshInstance3D

var actors: Array = []
var grenades_active: Array = []
var smokes_active: Array = []
var fires_active: Array = []

var player_body: CharacterBody3D
var player_head: Node3D
var player_cam: Camera3D
var menu_cam: Camera3D
var menu_cam_angle: float = 0.0
var gun_pivot: Node3D
var muzzle_flash_mesh: MeshInstance3D
var muzzle_timer: float = 0.0
var gun_recoil: float = 0.0
var inspect_timer: float = 0.0
var scope_level: int = 0
var plant_anim_mode: bool = false
var plant_beep_acc: float = 0.0
var bomb_led_mesh: MeshInstance3D
var step_timer: float = 0.0
var is_crouching: bool = false

var joy_touch_id: int = -1
var joy_start: Vector2 = Vector2.ZERO
var joy_vec: Vector2 = Vector2.ZERO
var look_touch_id: int = -1
var fire_held: bool = false
var jump_queued: bool = false
var plant_held: bool = false
var defuse_held: bool = false
var action_progress: float = 0.0
var flash_alpha: float = 0.0
var damage_alpha: float = 0.0
var death_timer: float = 0.0
var death_fade_alpha: float = 0.0
var spectate_cam: Camera3D
var spectate_id: String = "" 

# UI & HUD
var ui_layer: CanvasLayer
var crosshair_root: Control
var lbl_score: Label
var lbl_timer: Label
var lbl_buy_timer: Label
var lbl_vitals: Label
var lbl_banner: Label
var prog_bar: ProgressBar
var btn_buy: Button
var btn_fire: Button
var btn_jump: Button
var btn_crouch: Button
var btn_reload: Button
var btn_scope: Button
var scope_overlay: Control
var btn_plant: Button
var btn_defuse: Button
var nade_bar: HBoxContainer
var nade_buttons: Dictionary = {}
var w_hbox: HBoxContainer
var slot_buttons: Dictionary = {}

# HUD Editor (Position + Scale + Opacity)
var movable_hud: Dictionary = {}
var hud_scales: Dictionary = {}
var hud_alphas: Dictionary = {}
var selected_hud_key: String = "fire"
var hud_edit_panel: PanelContainer
var lbl_hud_sel: Label

var flash_rect: ColorRect
var damage_rect: ColorRect
var death_fade_rect: ColorRect
var menu_panel: PanelContainer
var menu_tab_btns: Dictionary = {}
var menu_tab_views: Dictionary = {}
var btn_resume: Button
var btn_pick_t: Button
var btn_pick_ct: Button
var map_btns: Dictionary = {}
var size_btns: Dictionary = {}
var diff_btns: Dictionary = {}

var inv_weapon_list: VBoxContainer
var inv_skin_grid: GridContainer
var inv_preview_lbl: Label
var cfg_sens_lbl: Label
var cfg_ch_lbl: Label

var buy_panel: PanelContainer
var buy_money_lbl: Label
var buy_grid: GridContainer
var joy_bg: ColorRect
var joy_knob: ColorRect
var map_root: Node3D
var world_root: Node3D

var sfx_player: AudioStreamPlayer
var sfx_pb: AudioStreamGeneratorPlayback
var beep_player: AudioStreamPlayer
var beep_pb: AudioStreamGeneratorPlayback

func _ready() -> void:
	load_settings()
	build_audio()
	build_environment()
	rebuild_map(current_map)
	build_ui()
	load_hud_layout()
	rebuild_crosshair()
	show_menu()

func build_audio() -> void:
	sfx_player = AudioStreamPlayer.new()
	var g1 := AudioStreamGenerator.new()
	g1.mix_rate = 22050.0
	g1.buffer_length = 0.25
	sfx_player.stream = g1
	add_child(sfx_player)
	sfx_player.play()
	sfx_pb = sfx_player.get_stream_playback() as AudioStreamGeneratorPlayback

	beep_player = AudioStreamPlayer.new()
	var g2 := AudioStreamGenerator.new()
	g2.mix_rate = 22050.0
	g2.buffer_length = 0.2
	beep_player.stream = g2
	add_child(beep_player)
	beep_player.play()
	beep_pb = beep_player.get_stream_playback() as AudioStreamGeneratorPlayback

func play_tone(freq: float, dur: float, vol: float = 0.22, slide_to: float = 0.0, use_beep: bool = false) -> void:
	var pb := beep_pb if use_beep else sfx_pb
	if pb == null:
		return
	var rate := 22050.0
	var count := int(minf(float(pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var f := lerpf(freq, slide_to, t) if slide_to > 0.0 else freq
		ph += f / rate
		var env := (1.0 - t) * vol
		var s := sin(ph * TAU) * env
		frames[i] = Vector2(s, s)
	pb.push_buffer(frames)

func play_noise_burst(dur: float, vol: float = 0.3, tone_freq: float = 140.0) -> void:
	if sfx_pb == null:
		return
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var env := pow(1.0 - t, 1.8) * vol
		ph += lerpf(tone_freq, 40.0, t) / rate
		var s := (randf_range(-1.0, 1.0) * 0.65 + sin(ph * TAU) * 0.35) * env
		frames[i] = Vector2(s, s)
	sfx_pb.push_buffer(frames)

func play_footstep(crouching: bool) -> void:
	play_noise_burst(0.045, 0.022 if crouching else 0.045, 85.0)

var bot_sfx_cd: float = 0.0

func play_gunshot_synth(dur: float, vol: float, punch_hz: float, crack_mix: float, suppressed: bool = false) -> void:
	if sfx_pb == null or vol <= 0.02:
		return
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph_low := 0.0
	var ph_mid := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / float(count)
		var trans := exp(-t * (28.0 if suppressed else 16.0))
		var tail := exp(-t * (14.0 if suppressed else 6.5))
		ph_low += lerpf(punch_hz, 38.0, minf(1.0, t * 3.5)) / rate
		ph_mid += lerpf(punch_hz * 2.4, 90.0, t) / rate
		var white := randf_range(-1.0, 1.0)
		lp = lerpf(lp, white, 0.22 if suppressed else 0.58)
		var body := (sin(ph_low * TAU) * 0.65 + sin(ph_mid * TAU) * 0.35) * trans
		var crack := lp * crack_mix * tail
		var s := clampf((body + crack) * vol, -0.90, 0.90)
		frames[i] = Vector2(s, s)
	sfx_pb.push_buffer(frames)

func sfx_shoot(wid: String, vol_scale: float = 1.0) -> void:
	if wid == "awp":
		play_gunshot_synth(0.28, 0.50 * vol_scale, 130.0, 0.95, false)
	elif wid == "ssg08":
		play_gunshot_synth(0.22, 0.42 * vol_scale, 150.0, 0.85, false)
	elif wid == "xm1014":
		play_gunshot_synth(0.20, 0.44 * vol_scale, 125.0, 0.90, false)
	elif wid == "ak47" or wid == "galil":
		play_gunshot_synth(0.13, 0.34 * vol_scale, 175.0, 0.80, false)
	elif wid == "m4a1s":
		play_gunshot_synth(0.08, 0.20 * vol_scale, 240.0, 0.35, true)
	elif wid == "usps":
		play_gunshot_synth(0.07, 0.18 * vol_scale, 260.0, 0.30, true)
	elif wid == "deagle":
		play_gunshot_synth(0.18, 0.42 * vol_scale, 165.0, 0.88, false)
	elif wid == "knife" or wid == "butterfly" or wid == "bayonet":
		play_noise_burst(0.06, 0.10 * vol_scale, 520.0)
	else:
		play_gunshot_synth(0.10, 0.26 * vol_scale, 210.0, 0.65, false)

func to_3d(v2: Vector2, y: float = 0.0) -> Vector3:
	return Vector3((v2.x - 1200.0) * MAP_SCALE, y, (v2.y - 1000.0) * MAP_SCALE)

func to_2d(v3: Vector3) -> Vector2:
	return Vector2(v3.x / MAP_SCALE + 1200.0, v3.z / MAP_SCALE + 1000.0)

func build_environment() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.52, 0.64, 0.76)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.76, 0.72, 0.66)
	env.ambient_light_energy = 0.68
	env.fog_enabled = true
	env.fog_light_color = Color(0.68, 0.65, 0.60)
	env.fog_density = 0.0065

	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-46, 38, 0)
	sun.light_energy = 0.88
	sun.light_color = Color(0.96, 0.92, 0.86)
	sun.shadow_enabled = false
	add_child(sun)

	menu_cam = Camera3D.new()
	menu_cam.position = Vector3(0, 22, 34)
	menu_cam.look_at(Vector3(0, 2, 0), Vector3.UP)
	menu_cam.current = true
	add_child(menu_cam)

	spectate_cam = Camera3D.new()
	add_child(spectate_cam)

	map_root = Node3D.new()
	add_child(map_root)

	world_root = Node3D.new()
	add_child(world_root)

func make_noise_tex(col_a: Color, col_b: Color, freq: float = 0.09, sz: int = 64, streak_x: float = 1.0) -> ImageTexture:
	var noise := FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = freq
	noise.fractal_octaves = 3
	var img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	for y in sz:
		for x in sz:
			var n: float = clampf((noise.get_noise_2d(float(x) * streak_x, float(y)) + 1.0) * 0.5, 0.0, 1.0)
			img.set_pixel(x, y, col_a.lerp(col_b, n))
	return ImageTexture.create_from_image(img)

func make_tex_mat(col: Color, freq: float = 0.09, rough: float = 0.92, metal: float = 0.0, uv_scale: float = 0.35, streak_x: float = 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_texture = make_noise_tex(col.darkened(0.14), col.lightened(0.06), freq, 64, streak_x)
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(uv_scale, uv_scale, uv_scale)
	m.roughness = rough
	m.metallic = metal
	return m

func make_mat(col: Color, alpha: float = 1.0, rough: float = 0.85, metal: float = 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(col.r, col.g, col.b, alpha)
	m.roughness = rough
	m.metallic = metal
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return m

func rebuild_map(map_id: String) -> void:
	for c in map_root.get_children():
		c.queue_free()

	var mdata: Dictionary = MAPS[map_id]
	var fcol_base: Color = Color(mdata["floor_col"]).darkened(0.16)

	var floor_body := StaticBody3D.new()
	floor_body.collision_layer = 1
	floor_body.collision_mask = 0
	var floor_mesh := MeshInstance3D.new()
	var fbox := BoxMesh.new()
	fbox.size = Vector3(MAP_W, 0.5, MAP_H)
	floor_mesh.mesh = fbox
	floor_mesh.material_override = make_tex_mat(fcol_base, 0.11, 0.95, 0.0, 0.28)
	floor_body.position = Vector3(0, -0.25, 0)
	var fcol := CollisionShape3D.new()
	var fshape := BoxShape3D.new()
	fshape.size = fbox.size
	fcol.shape = fshape
	floor_body.add_child(floor_mesh)
	floor_body.add_child(fcol)
	map_root.add_child(floor_body)

	var mat_tile := make_mat(fcol_base.darkened(0.08), 1.0, 0.95)
	for gx in range(-40, 44, 8):
		var strip := MeshInstance3D.new()
		var sbm := BoxMesh.new()
		sbm.size = Vector3(0.14, 0.015, MAP_H - 2.0)
		strip.mesh = sbm
		strip.position = Vector3(float(gx), 0.008, 0)
		strip.material_override = mat_tile
		map_root.add_child(strip)
	for gz in range(-32, 36, 8):
		var strip := MeshInstance3D.new()
		var sbm := BoxMesh.new()
		sbm.size = Vector3(MAP_W - 2.0, 0.015, 0.14)
		strip.mesh = sbm
		strip.position = Vector3(0, 0.008, float(gz))
		strip.material_override = mat_tile
		map_root.add_child(strip)

	var sites: Dictionary = mdata["sites"]
	for k in sites.keys():
		var r: Rect2 = sites[k]
		var sm := MeshInstance3D.new()
		var pmesh := BoxMesh.new()
		pmesh.size = Vector3(r.size.x * MAP_SCALE, 0.03, r.size.y * MAP_SCALE)
		sm.mesh = pmesh
		sm.material_override = make_mat(Color(0.88, 0.22, 0.16, 0.28), 0.28)
		sm.position = to_3d(r.position + r.size * 0.5, 0.018)
		map_root.add_child(sm)

		var lbl3d := Label3D.new()
		lbl3d.text = "SITE " + str(k)
		lbl3d.font_size = 96
		lbl3d.modulate = Color(1.0, 0.35, 0.25, 0.9)
		lbl3d.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lbl3d.position = to_3d(r.position + r.size * 0.5, 3.4)
		map_root.add_child(lbl3d)

	if mdata.has("callouts"):
		for co in mdata["callouts"]:
			var clbl := Label3D.new()
			clbl.text = str(co[0])
			clbl.font_size = 54
			clbl.modulate = Color(0.95, 0.95, 0.98, 0.65)
			clbl.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			clbl.position = to_3d(co[1], 4.2)
			map_root.add_child(clbl)

	var spawns: Dictionary = mdata["spawns"]
	for k in spawns.keys():
		var r: Rect2 = spawns[k]
		var zm := MeshInstance3D.new()
		var pmesh := BoxMesh.new()
		pmesh.size = Vector3(r.size.x * MAP_SCALE, 0.025, r.size.y * MAP_SCALE)
		zm.mesh = pmesh
		zm.material_override = make_mat(Color(0.32, 0.35, 0.38, 0.38), 0.38)
		zm.position = to_3d(r.position + r.size * 0.5, 0.014)
		map_root.add_child(zm)

	var wcol_base: Color = Color(mdata["wall_col"]).darkened(0.12)
	var mat_wall := make_tex_mat(wcol_base, 0.10, 0.93, 0.0, 0.32)
	var mat_trim := make_tex_mat(Color(mdata["trim_col"]).darkened(0.12), 0.12, 0.90, 0.0, 0.4)
	var mat_plinth := make_tex_mat(wcol_base.darkened(0.26), 0.14, 0.95, 0.0, 0.45)
	var mat_box := make_tex_mat(Color(mdata["box_col"]).darkened(0.08), 0.14, 0.88, 0.0, 0.55, 0.25)
	var mat_box_strap := make_mat(Color(0.18, 0.14, 0.10), 1.0, 0.80)
	var mat_door := make_tex_mat(Color(0.22, 0.30, 0.38) if map_id == "dust2" else Color(0.34, 0.22, 0.14), 0.12, 0.70, 0.25, 0.45)
	var mat_barrel := make_tex_mat(Color(0.18, 0.32, 0.46) if map_id != "inferno" else Color(0.40, 0.22, 0.14), 0.15, 0.60, 0.35, 0.6)

	for w in mdata["walls"]:
		var wx: float = float(w[0]) * MAP_SCALE
		var wz: float = float(w[1]) * MAP_SCALE
		var ww: float = float(w[2]) * MAP_SCALE
		var wd: float = float(w[3]) * MAP_SCALE
		var wh: float = float(w[4])
		var wtype: String = str(w[5])

		var sb := StaticBody3D.new()
		sb.collision_layer = 1
		sb.collision_mask = 0
		sb.position = Vector3(wx - MAP_W * 0.5 + ww * 0.5, wh * 0.5, wz - MAP_H * 0.5 + wd * 0.5)

		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(ww, wh, wd)
		mi.mesh = bm
		mi.material_override = mat_wall if wtype == "wall" else (mat_box if wtype == "box" else mat_door)

		if wtype == "wall":
			var trim := MeshInstance3D.new()
			var tbm := BoxMesh.new()
			tbm.size = Vector3(ww + 0.18, 0.36, wd + 0.18)
			trim.mesh = tbm
			trim.position = Vector3(0, wh * 0.5 - 0.16, 0)
			trim.material_override = mat_trim
			sb.add_child(trim)

			var plinth := MeshInstance3D.new()
			var pbm := BoxMesh.new()
			pbm.size = Vector3(ww + 0.14, 0.45, wd + 0.14)
			plinth.mesh = pbm
			plinth.position = Vector3(0, -wh * 0.5 + 0.22, 0)
			plinth.material_override = mat_plinth
			sb.add_child(plinth)
		elif wtype == "box":
			var strap := MeshInstance3D.new()
			var sbm := BoxMesh.new()
			sbm.size = Vector3(ww + 0.05, 0.16, wd + 0.05)
			strap.mesh = sbm
			strap.position = Vector3(0, wh * 0.22, 0)
			strap.material_override = mat_box_strap
			sb.add_child(strap)

			var lid := MeshInstance3D.new()
			var lbm := BoxMesh.new()
			lbm.size = Vector3(ww + 0.06, 0.14, wd + 0.06)
			lid.mesh = lbm
			lid.position = Vector3(0, wh * 0.5 - 0.07, 0)
			lid.material_override = mat_box_strap
			sb.add_child(lid)

		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = bm.size
		cs.shape = bs

		sb.add_child(mi)
		sb.add_child(cs)
		map_root.add_child(sb)

	for bpos2 in [Vector2(1740, 320), Vector2(2150, 560), Vector2(360, 480), Vector2(1180, 740)]:
		var bbody := StaticBody3D.new()
		bbody.collision_layer = 1
		bbody.collision_mask = 0
		bbody.position = to_3d(bpos2, 0.6)
		var bmi := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 0.42
		cyl.bottom_radius = 0.42
		cyl.height = 1.2
		bmi.mesh = cyl
		bmi.material_override = mat_barrel
		var bcs := CollisionShape3D.new()
		var bcyl := CylinderShape3D.new()
		bcyl.radius = 0.42
		bcyl.height = 1.2
		bcs.shape = bcyl
		bbody.add_child(bmi)
		bbody.add_child(bcs)
		map_root.add_child(bbody)

	var mat_bg := make_mat(wcol_base.darkened(0.18), 1.0, 0.95)
	for bg in [
		[Vector3(-62, 7, -30), Vector3(14, 14, 18)],
		[Vector3(-60, 10, 18), Vector3(12, 20, 16)],
		[Vector3(62, 8, -22), Vector3(16, 16, 20)],
		[Vector3(60, 11, 24), Vector3(14, 22, 16)],
		[Vector3(-24, 9, -54), Vector3(22, 18, 14)],
		[Vector3(26, 7, -54), Vector3(18, 14, 14)],
		[Vector3(0, 8, 56), Vector3(26, 16, 14)]
	]:
		var bgm := MeshInstance3D.new()
		var bgbox := BoxMesh.new()
		bgbox.size = bg[1]
		bgm.mesh = bgbox
		bgm.position = bg[0]
		bgm.material_override = mat_bg
		map_root.add_child(bgm)

	# Walkable ramps, covered tunnels ("тёмка"), elevated bombsites, and map landmarks
	build_map_extras(map_id, mat_wall, mat_trim, mat_plinth, mat_box, mat_door)

	# Extra tactical concrete barriers on maps
	for jpos in [Vector2(1140, 1280), Vector2(1980, 920), Vector2(280, 740)]:
		var jb := StaticBody3D.new()
		jb.collision_layer = 1
		jb.collision_mask = 0
		jb.position = to_3d(jpos, 0.55)
		var jmi := MeshInstance3D.new()
		var jbm := BoxMesh.new()
		jbm.size = Vector3(2.4, 1.1, 0.65)
		jmi.mesh = jbm
		jmi.material_override = mat_plinth
		var jcs := CollisionShape3D.new()
		var jbs := BoxShape3D.new()
		jbs.size = jbm.size
		jcs.shape = jbs
		jb.add_child(jmi)
		jb.add_child(jcs)
		map_root.add_child(jb)

	bomb_mesh = build_c4_model()
	bomb_mesh.visible = false
	map_root.add_child(bomb_mesh)

func add_map_block(pos: Vector3, sz: Vector3, mat: Material, rot_deg: Vector3 = Vector3.ZERO, has_col: bool = true) -> void:
	var sb := StaticBody3D.new()
	sb.collision_layer = 1 if has_col else 0
	sb.collision_mask = 0
	sb.position = pos
	sb.rotation_degrees = rot_deg
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.material_override = mat
	sb.add_child(mi)
	if has_col:
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = sz
		cs.shape = bs
		sb.add_child(cs)
	map_root.add_child(sb)

func build_map_extras(map_id: String, mat_wall: Material, mat_trim: Material, mat_plinth: Material, mat_box: Material, mat_door: Material) -> void:
	# Elevated Bombsite A & B platforms + walkable ramps
	add_map_block(to_3d(Vector2(2040, 340), 0.35), Vector3(14.0, 0.7, 10.0), mat_plinth)
	add_map_block(to_3d(Vector2(2040, 560), 0.16), Vector3(5.0, 0.4, 3.6), mat_plinth, Vector3(11, 0, 0))
	add_map_block(to_3d(Vector2(340, 340), 0.30), Vector3(14.0, 0.6, 10.5), mat_plinth)
	add_map_block(to_3d(Vector2(340, 570), 0.14), Vector3(4.8, 0.4, 3.4), mat_plinth, Vector3(10, 0, 0))

	if map_id == "dust2":
		# Covered B Tunnels ("Тёмка") with roof & dim warm tunnel light
		add_map_block(to_3d(Vector2(220, 1020), 3.6), Vector3(13.0, 0.5, 28.0), mat_wall)
		add_map_block(to_3d(Vector2(220, 1020), 3.2), Vector3(13.0, 0.3, 28.0), mat_plinth, Vector3.ZERO, false)
		var tlight := OmniLight3D.new()
		tlight.position = to_3d(Vector2(240, 1020), 2.8)
		tlight.light_color = Color(1.0, 0.78, 0.45)
		tlight.light_energy = 1.6
		tlight.omni_range = 14.0
		map_root.add_child(tlight)
		# Short A Catwalk elevated deck + ramp from Mid
		add_map_block(to_3d(Vector2(1620, 560), 0.8), Vector3(5.2, 1.6, 11.0), mat_plinth)
		add_map_block(to_3d(Vector2(1420, 860), 0.4), Vector3(4.6, 0.5, 6.2), mat_plinth, Vector3(14, 0, 0))
		# Long A Car prop
		add_map_block(to_3d(Vector2(2220, 620), 0.55), Vector3(2.2, 1.1, 4.2), make_mat(Color(0.22, 0.32, 0.44), 1.0, 0.45, 0.4))
		add_map_block(to_3d(Vector2(2220, 1.25), 0.0), Vector3(1.9, 0.6, 2.2), make_mat(Color(0.16, 0.22, 0.30)), Vector3.ZERO, false)
	elif map_id == "mirage":
		# Covered B Apartments ("Тёмка") + Van
		add_map_block(to_3d(Vector2(220, 960), 3.6), Vector3(12.0, 0.5, 26.0), mat_wall)
		add_map_block(to_3d(Vector2(200, 480), 0.6), Vector3(2.2, 1.2, 4.4), make_mat(Color(0.65, 0.65, 0.68), 1.0, 0.6, 0.2))
		# Elevated Sniper's Nest (Window) in Mid + A Ramp & Palace Roof
		add_map_block(to_3d(Vector2(1180, 540), 0.9), Vector3(6.0, 1.8, 4.5), mat_plinth)
		add_map_block(to_3d(Vector2(2020, 980), 0.45), Vector3(6.2, 0.5, 7.0), mat_plinth, Vector3(12, 0, 0))
		add_map_block(to_3d(Vector2(2220, 900), 3.6), Vector3(7.0, 0.5, 16.0), mat_trim)
		# Ticket Booth on A
		add_map_block(to_3d(Vector2(1680, 260), 1.1), Vector3(2.6, 2.2, 2.6), mat_door)
	elif map_id == "inferno":
		# Sloped Banana & Logs
		add_map_block(to_3d(Vector2(240, 1120), 0.35), Vector3(5.6, 0.5, 12.0), mat_plinth, Vector3(8, 0, 0))
		add_map_block(to_3d(Vector2(180, 960), 0.45), Vector3(2.2, 0.9, 1.4), mat_box)
		# B Site Fountain
		var fnt := MeshInstance3D.new()
		var fcyl := CylinderMesh.new()
		fcyl.top_radius = 1.6; fcyl.bottom_radius = 1.8; fcyl.height = 0.9
		fnt.mesh = fcyl; fnt.position = to_3d(Vector2(340, 340), 0.9); fnt.material_override = mat_wall
		map_root.add_child(fnt)
		# Covered A Apartments ("Тёмка") & Library Arch
		add_map_block(to_3d(Vector2(2040, 960), 3.6), Vector3(11.0, 0.5, 20.0), mat_trim)
		add_map_block(to_3d(Vector2(1180, 280), 3.6), Vector3(12.0, 0.5, 4.0), mat_wall)

func build_character_model(parent: Node3D, team: String) -> void:
	var is_t := (team == "T")
	var jacket_col := Color(0.46, 0.36, 0.24) if is_t else Color(0.15, 0.21, 0.30)
	var vest_col := Color(0.18, 0.17, 0.15) if is_t else Color(0.11, 0.16, 0.24)
	var pants_col := Color(0.30, 0.26, 0.21) if is_t else Color(0.13, 0.17, 0.23)
	var boot_col := Color(0.10, 0.09, 0.08)
	var skin_col := Color(0.76, 0.60, 0.48)
	var gear_col := Color(0.58, 0.22, 0.14) if is_t else Color(0.11, 0.19, 0.29)

	var mat_jacket := make_tex_mat(jacket_col, 0.18, 0.88, 0.0, 2.2)
	var mat_pants := make_tex_mat(pants_col, 0.18, 0.90, 0.0, 2.2)
	var mat_vest := make_tex_mat(vest_col, 0.22, 0.80, 0.05, 2.5)
	var mat_boot := make_mat(boot_col, 1.0, 0.65)
	var mat_skin := make_mat(skin_col, 1.0, 0.75)
	var mat_glove := make_mat(Color(0.13, 0.13, 0.15), 1.0, 0.72)

	# Smooth capsule legs with knee pads & rounded boots
	for i in 2:
		var lx: float = -0.13 if i == 0 else 0.13
		var leg_piv := Node3D.new()
		leg_piv.name = "LegL" if i == 0 else "LegR"
		leg_piv.position = Vector3(lx, -0.12, 0)
		parent.add_child(leg_piv)

		var leg := MeshInstance3D.new()
		var lm := CapsuleMesh.new()
		lm.radius = 0.088; lm.height = 0.68
		leg.mesh = lm; leg.position = Vector3(0, -0.32, 0); leg.material_override = mat_pants
		leg_piv.add_child(leg)

		var knee := MeshInstance3D.new()
		var km := SphereMesh.new()
		km.radius = 0.092; km.height = 0.14
		knee.mesh = km; knee.position = Vector3(0, -0.30, -0.04); knee.material_override = mat_vest
		leg_piv.add_child(knee)

		var boot := MeshInstance3D.new()
		var bm := CapsuleMesh.new()
		bm.radius = 0.075; bm.height = 0.24
		boot.mesh = bm; boot.rotation_degrees = Vector3(90, 0, 0); boot.position = Vector3(0, -0.68, -0.04); boot.material_override = mat_boot
		leg_piv.add_child(boot)

	# Rounded torso + shoulder pads + tactical rig + holster
	var torso := MeshInstance3D.new()
	var tm := CapsuleMesh.new()
	tm.radius = 0.21; tm.height = 0.64
	torso.mesh = tm; torso.scale = Vector3(1.12, 1.0, 0.72); torso.position = Vector3(0, 0.16, 0); torso.material_override = mat_jacket
	parent.add_child(torso)

	var vest := MeshInstance3D.new()
	var vm := CapsuleMesh.new()
	vm.radius = 0.22; vm.height = 0.44
	vest.mesh = vm; vest.scale = Vector3(1.10, 1.0, 0.78); vest.position = Vector3(0, 0.20, 0); vest.material_override = mat_vest
	parent.add_child(vest)

	for sx in [-0.24, 0.24]:
		var sh := MeshInstance3D.new()
		var shm := SphereMesh.new()
		shm.radius = 0.10; shm.height = 0.18
		sh.mesh = shm; sh.position = Vector3(sx, 0.39, 0); sh.material_override = mat_jacket
		parent.add_child(sh)

	# Arms + Gloves
	for i in 2:
		var ax: float = -0.27 if i == 0 else 0.27
		var arm_piv := Node3D.new()
		arm_piv.name = "ArmL" if i == 0 else "ArmR"
		arm_piv.position = Vector3(ax, 0.37, 0)
		parent.add_child(arm_piv)

		var arm := MeshInstance3D.new()
		var am := CapsuleMesh.new()
		am.radius = 0.068; am.height = 0.44
		arm.mesh = am; arm.position = Vector3(0, -0.14, -0.11); arm.rotation_degrees = Vector3(56, 0, 0); arm.material_override = mat_jacket
		arm_piv.add_child(arm)

		var glove := MeshInstance3D.new()
		var glm := SphereMesh.new()
		glm.radius = 0.064; glm.height = 0.12
		glove.mesh = glm; glove.position = Vector3(0, -0.26, -0.27); glove.material_override = mat_glove
		arm_piv.add_child(glove)

	# Neck & Head
	var neck := MeshInstance3D.new()
	var nm := CylinderMesh.new()
	nm.top_radius = 0.072; nm.bottom_radius = 0.082; nm.height = 0.12
	neck.mesh = nm; neck.position = Vector3(0, 0.49, 0); neck.material_override = mat_skin
	parent.add_child(neck)

	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.16; hm.height = 0.33
	head.mesh = hm; head.position = Vector3(0, 0.64, 0); head.material_override = mat_skin
	parent.add_child(head)

	if is_t:
		var scarf := MeshInstance3D.new()
		var mm := CylinderMesh.new()
		mm.top_radius = 0.168; mm.bottom_radius = 0.175; mm.height = 0.16
		scarf.mesh = mm; scarf.position = Vector3(0, 0.57, 0); scarf.material_override = make_mat(gear_col, 1.0, 0.88)
		parent.add_child(scarf)

		var glasses := MeshInstance3D.new()
		var gm2 := BoxMesh.new()
		gm2.size = Vector3(0.21, 0.05, 0.07)
		glasses.mesh = gm2; glasses.position = Vector3(0, 0.67, -0.14); glasses.material_override = make_mat(Color(0.05, 0.05, 0.07), 1.0, 0.2, 0.45)
		parent.add_child(glasses)
	else:
		var helm := MeshInstance3D.new()
		var hsm := SphereMesh.new()
		hsm.radius = 0.192; hsm.height = 0.24
		helm.mesh = hsm; helm.position = Vector3(0, 0.70, 0); helm.material_override = make_mat(gear_col, 1.0, 0.68)
		parent.add_child(helm)

		var visor := MeshInstance3D.new()
		var vbm := BoxMesh.new()
		vbm.size = Vector3(0.23, 0.07, 0.08)
		visor.mesh = vbm; visor.position = Vector3(0, 0.67, -0.145); visor.material_override = make_mat(Color(0.14, 0.30, 0.46), 1.0, 0.20, 0.5)
		parent.add_child(visor)

	# Dynamic Weapon Holder in bot's hands
	var wh := Node3D.new()
	wh.name = "WeaponHolder"
	wh.position = Vector3(0.14, 0.18, -0.34)
	parent.add_child(wh)

func update_bot_weapon_mesh(bot: Dictionary) -> void:
	var body: CharacterBody3D = bot["node"]
	if body == null:
		return
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	if wh == null:
		return
	for c in wh.get_children():
		c.queue_free()
	var wid: String = str(get_active_weapon(bot)["id"])
	var dark := Color(0.13, 0.14, 0.16)
	var metal_c := Color(0.24, 0.26, 0.30)
	if wid in ["glock", "usps", "p250", "deagle"]:
		add_gun_part(wh, Vector3(0.04, 0.05, 0.22), Vector3(0, 0, -0.02), Color(0.7, 0.72, 0.76) if wid == "deagle" else dark, 0.6)
		add_gun_part(wh, Vector3(0.035, 0.09, 0.05), Vector3(0, -0.05, 0.04), dark, 0.3)
	elif wid in ["awp", "ssg08"]:
		add_gun_part(wh, Vector3(0.06, 0.08, 0.58), Vector3(0, 0, -0.05), Color(0.18, 0.36, 0.20) if wid == "awp" else Color(0.28, 0.34, 0.42), 0.3)
		add_gun_cyl(wh, 0.015, 0.45, Vector3(0, 0.02, -0.45), metal_c, 0.7)
		add_gun_cyl(wh, 0.024, 0.24, Vector3(0, 0.07, -0.05), dark, 0.5)
	elif wid in ["knife", "butterfly", "bayonet"]:
		add_gun_part(wh, Vector3(0.015, 0.04, 0.20), Vector3(0, 0, -0.06), Color(0.75, 0.78, 0.82), 0.85)
	else:
		var body_col := Color(0.48, 0.28, 0.12) if wid == "ak47" else dark
		add_gun_part(wh, Vector3(0.055, 0.08, 0.52), Vector3(0, 0, -0.04), body_col, 0.4)
		add_gun_part(wh, Vector3(0.038, 0.15, 0.06), Vector3(0, -0.09, -0.05), dark, 0.4, Vector3(-14, 0, 0))
		add_gun_cyl(wh, 0.015, 0.32, Vector3(0, 0.01, -0.38), metal_c, 0.65)

func build_c4_model() -> MeshInstance3D:
	var root := MeshInstance3D.new()
	var brick := BoxMesh.new()
	brick.size = Vector3(0.36, 0.12, 0.24)
	root.mesh = brick
	root.material_override = make_tex_mat(Color(0.34, 0.36, 0.26), 0.25, 0.85, 0.0, 2.0)

	var pad := MeshInstance3D.new()
	var pm := BoxMesh.new()
	pm.size = Vector3(0.18, 0.03, 0.16)
	pad.mesh = pm; pad.position = Vector3(-0.04, 0.065, 0.0)
	pad.material_override = make_mat(Color(0.14, 0.15, 0.17), 1.0, 0.5)
	root.add_child(pad)

	var scr := MeshInstance3D.new()
	var sm := BoxMesh.new()
	sm.size = Vector3(0.12, 0.015, 0.05)
	scr.mesh = sm; scr.position = Vector3(-0.04, 0.082, -0.045)
	var scr_m := make_mat(Color(0.15, 0.65, 0.25), 1.0, 0.2)
	scr_m.emission_enabled = true; scr_m.emission = Color(0.15, 0.7, 0.25); scr_m.emission_energy_multiplier = 1.2
	scr.material_override = scr_m
	root.add_child(scr)

	var wire_r := MeshInstance3D.new()
	var wrm := CylinderMesh.new()
	wrm.top_radius = 0.01; wrm.bottom_radius = 0.01; wrm.height = 0.20
	wire_r.mesh = wrm; wire_r.rotation_degrees = Vector3(0, 0, 90); wire_r.position = Vector3(0.08, 0.065, 0.04)
	wire_r.material_override = make_mat(Color(0.85, 0.15, 0.15))
	root.add_child(wire_r)

	bomb_led_mesh = MeshInstance3D.new()
	var lm := SphereMesh.new()
	lm.radius = 0.025; lm.height = 0.05
	bomb_led_mesh.mesh = lm; bomb_led_mesh.position = Vector3(0.11, 0.075, -0.06)
	var lmat := make_mat(Color(1.0, 0.1, 0.1))
	lmat.emission_enabled = true; lmat.emission = Color(1.0, 0.1, 0.1); lmat.emission_energy_multiplier = 3.0
	bomb_led_mesh.material_override = lmat
	root.add_child(bomb_led_mesh)
	return root

func add_gun_part(parent: Node3D, sz: Vector3, pos: Vector3, col: Color, metal: float = 0.2, rot_deg: Vector3 = Vector3.ZERO) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = make_mat(col, 1.0, 0.55 if metal > 0.4 else 0.78, metal)
	parent.add_child(mi)

func add_gun_cyl(parent: Node3D, r: float, h: float, pos: Vector3, col: Color, metal: float = 0.6, rot_deg: Vector3 = Vector3(90, 0, 0), r_bot: float = -1.0) -> void:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r if r_bot < 0.0 else r_bot
	cm.height = h
	mi.mesh = cm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = make_mat(col, 1.0, 0.45 if metal > 0.4 else 0.75, metal)
	parent.add_child(mi)

func add_hand_fingers(parent: Node3D, palm_pos: Vector3, is_right: bool, finger_col: Color) -> void:
	var side_s: float = -1.0 if is_right else 1.0
	for fi in 4:
		var z_off: float = -0.024 + float(fi) * 0.015
		var f_pos: Vector3 = palm_pos + Vector3(side_s * 0.026, 0.012, z_off)
		add_gun_cyl(parent, 0.0065, 0.036, f_pos, finger_col, 0.05, Vector3(0, 0, 75 if is_right else -75))
	# Thumb
	add_gun_cyl(parent, 0.0075, 0.034, palm_pos + Vector3(side_s * 0.016, 0.026, -0.026), finger_col, 0.05, Vector3(52, side_s * 28, 0))

func add_fps_arms(parent: Node3D, two_handed: bool, r_palm: Vector3, l_palm: Vector3) -> void:
	var sleeve_c := Color(0.42, 0.32, 0.22) if player_team == "T" else Color(0.16, 0.24, 0.34)
	var skin_c := Color(0.76, 0.60, 0.48)
	var glove_c := Color(0.15, 0.15, 0.17)
	var knuckle_c := Color(0.24, 0.24, 0.26)

	# Long right arm extending far past camera so edges are never clipped + visible fingers
	var rp := r_palm + Vector3(0.0, 0.020, -0.02)
	add_gun_part(parent, Vector3(0.056, 0.052, 0.076), rp, glove_c, 0.08)
	add_hand_fingers(parent, rp, true, knuckle_c)
	add_gun_cyl(parent, 0.034, 0.065, rp + Vector3(0.016, -0.026, 0.055), skin_c, 0.0, Vector3(68, -14, 0))
	add_gun_cyl(parent, 0.044, 0.44, rp + Vector3(0.085, -0.115, 0.265), sleeve_c, 0.0, Vector3(68, -14, 0), 0.054)

	if two_handed:
		var lp := l_palm + Vector3(0.0, 0.016, -0.02)
		add_gun_part(parent, Vector3(0.058, 0.048, 0.078), lp, glove_c, 0.08, Vector3(0, 14, 0))
		add_hand_fingers(parent, lp, false, knuckle_c)
		add_gun_cyl(parent, 0.033, 0.065, lp + Vector3(-0.028, -0.026, 0.050), skin_c, 0.0, Vector3(66, 30, 0))
		add_gun_cyl(parent, 0.043, 0.46, lp + Vector3(-0.155, -0.130, 0.255), sleeve_c, 0.0, Vector3(66, 30, 0), 0.052)

func build_c4_hand_model() -> void:
	if gun_pivot == null:
		return
	for c in gun_pivot.get_children():
		c.queue_free()
	muzzle_flash_mesh = null
	add_fps_arms(gun_pivot, true, Vector3(0.05, -0.05, 0.01), Vector3(-0.08, -0.04, -0.08))
	var c4 := build_c4_model()
	c4.scale = Vector3(0.65, 0.65, 0.65)
	c4.position = Vector3(-0.02, -0.01, -0.13)
	c4.rotation_degrees = Vector3(38, 12, 0)
	gun_pivot.add_child(c4)

func build_weapon_model(wid: String) -> void:
	if gun_pivot == null:
		return
	for c in gun_pivot.get_children():
		c.queue_free()

	var skin_id: String = str(equipped_skins.get(wid, "default"))
	var sk: Dictionary = SKINS.get(skin_id, SKINS["default"])
	var main_c: Color = sk["main"]
	var acc_c: Color = sk["accent"]
	var met: float = float(sk["metal"])
	var dark := Color(0.12, 0.13, 0.16)
	var metal_c := Color(0.24, 0.26, 0.30)
	var grip_c := Color(0.15, 0.15, 0.17)

	var is_two_hand: bool = wid in ["ak47", "galil", "m4a1s", "famas", "aug", "awp", "ssg08", "xm1014", "mp9", "mac10"]
	var r_palm := Vector3(0.0, -0.062, 0.065)
	var l_palm := Vector3(-0.012, -0.042, -0.19)
	if wid in ["glock", "usps", "p250", "deagle"]:
		r_palm = Vector3(0.0, -0.058, 0.042)
	elif wid in ["knife", "butterfly", "bayonet"]:
		r_palm = Vector3(0.0, -0.022, 0.062)
	elif wid in ["awp", "ssg08"]:
		l_palm = Vector3(-0.012, -0.044, -0.15)
	elif wid in ["mp9", "mac10"]:
		l_palm = Vector3(-0.010, -0.055, -0.11)

	add_fps_arms(gun_pivot, is_two_hand, r_palm, l_palm)

	if wid == "ak47":
		var wood_c: Color = acc_c if skin_id != "default" else Color(0.50, 0.28, 0.12)
		add_gun_part(gun_pivot, Vector3(0.044, 0.078, 0.19), Vector3(0, -0.015, 0.18), wood_c, met, Vector3(5, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.048, 0.082, 0.015), Vector3(0, -0.022, 0.275), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.054, 0.066, 0.26), Vector3(0, 0.0, 0.0), main_c, met)
		add_gun_cyl(gun_pivot, 0.024, 0.22, Vector3(0, 0.036, 0.0), main_c.darkened(0.1), met)
		add_gun_part(gun_pivot, Vector3(0.018, 0.012, 0.035), Vector3(0.032, 0.020, -0.02), metal_c, 0.8) # Charging handle
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.046), Vector3(0, -0.055, 0.075), wood_c, 0.2, Vector3(-16, 0, 0)) # Pistol grip
		add_gun_cyl(gun_pivot, 0.024, 0.18, Vector3(0, 0.0, -0.21), wood_c, met)
		add_gun_cyl(gun_pivot, 0.012, 0.16, Vector3(0, 0.030, -0.21), metal_c, 0.72)
		add_gun_cyl(gun_pivot, 0.011, 0.30, Vector3(0, 0.012, -0.39), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.014, 0.032, 0.02), Vector3(0, 0.030, -0.45), metal_c, 0.75)
		add_gun_part(gun_pivot, Vector3(0.034, 0.075, 0.052), Vector3(0, -0.06, -0.05), acc_c, met, Vector3(-8, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.034, 0.075, 0.052), Vector3(0, -0.12, -0.07), acc_c, met, Vector3(-24, 0, 0))
	elif wid == "galil":
		var gal_c: Color = main_c if skin_id != "default" else Color(0.32, 0.35, 0.30)
		add_gun_part(gun_pivot, Vector3(0.026, 0.068, 0.19), Vector3(0, -0.01, 0.19), dark, 0.5) # Skeleton stock
		add_gun_part(gun_pivot, Vector3(0.054, 0.068, 0.27), Vector3(0, 0.0, 0.0), gal_c, met)
		add_gun_part(gun_pivot, Vector3(0.044, 0.026, 0.24), Vector3(0, 0.042, 0.0), dark, 0.45)
		add_gun_part(gun_pivot, Vector3(0.018, 0.014, 0.032), Vector3(0.032, 0.028, -0.01), metal_c, 0.8)
		add_gun_part(gun_pivot, Vector3(0.038, 0.078, 0.046), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.050, 0.056, 0.19), Vector3(0, -0.004, -0.22), acc_c, met) # Vented handguard
		add_gun_cyl(gun_pivot, 0.012, 0.30, Vector3(0, 0.014, -0.39), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.024, 0.024, 0.045), Vector3(0, 0.014, -0.54), dark, 0.7) # Flash hider
		add_gun_part(gun_pivot, Vector3(0.034, 0.135, 0.052), Vector3(0, -0.088, -0.05), acc_c, met, Vector3(-14, 0, 0))
	elif wid == "m4a1s" or wid == "famas" or wid == "aug":
		add_gun_part(gun_pivot, Vector3(0.048, 0.080, 0.19), Vector3(0, -0.01, 0.19), main_c, met)
		add_gun_cyl(gun_pivot, 0.025, 0.28, Vector3(0, 0.015, -0.02), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.038, 0.020, 0.24), Vector3(0, 0.048, -0.02), dark, 0.45)
		add_gun_cyl(gun_pivot, 0.020, 0.09, Vector3(0, 0.072, -0.02), dark, 0.55) # Sight / optic
		add_gun_part(gun_pivot, Vector3(0.038, 0.076, 0.046), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.020 if wid == "m4a1s" else 0.012, 0.29, Vector3(0, 0.014, -0.33), acc_c if wid == "m4a1s" else metal_c, 0.70)
		add_gun_part(gun_pivot, Vector3(0.036, 0.13, 0.050), Vector3(0, -0.082, -0.03 if wid == "m4a1s" else 0.14), acc_c, met, Vector3(-8, 0, 0))
	elif wid == "awp" or wid == "ssg08":
		var body_c: Color = main_c if skin_id != "default" else (Color(0.18, 0.35, 0.19) if wid == "awp" else Color(0.28, 0.34, 0.40))
		add_gun_part(gun_pivot, Vector3(0.054, 0.076, 0.50), Vector3(0, -0.01, 0.0), body_c, met)
		add_gun_part(gun_pivot, Vector3(0.046, 0.030, 0.14), Vector3(0, 0.032, 0.17), dark, 0.3) # Cheek rest
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.048), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.008, 0.045, Vector3(0.032, 0.028, 0.02), metal_c, 0.85, Vector3(0, 0, 90)) # Bolt handle
		add_gun_cyl(gun_pivot, 0.013, 0.48, Vector3(0, 0.018, -0.45), metal_c, 0.80)
		add_gun_part(gun_pivot, Vector3(0.032, 0.028, 0.052), Vector3(0, 0.018, -0.69), dark, 0.70) # Muzzle brake
		add_gun_cyl(gun_pivot, 0.023, 0.24, Vector3(0, 0.076, -0.04), acc_c, 0.55) # Scope tube
		add_gun_cyl(gun_pivot, 0.031, 0.048, Vector3(0, 0.076, -0.15), dark, 0.60)
		add_gun_cyl(gun_pivot, 0.028, 0.042, Vector3(0, 0.076, 0.07), dark, 0.60)
		add_gun_part(gun_pivot, Vector3(0.036, 0.085, 0.050), Vector3(0, -0.070, -0.04), dark, 0.4) # Magazine
	elif wid == "xm1014":
		add_gun_part(gun_pivot, Vector3(0.056, 0.076, 0.40), Vector3(0, 0.0, 0.0), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.048), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.016, 0.38, Vector3(0, 0.026, -0.33), metal_c, 0.75)
		add_gun_cyl(gun_pivot, 0.014, 0.34, Vector3(0, -0.006, -0.31), dark, 0.65)
		add_gun_cyl(gun_pivot, 0.024, 0.19, Vector3(0, -0.015, -0.23), acc_c, met)
	elif wid == "mp9" or wid == "mac10":
		add_gun_part(gun_pivot, Vector3(0.052, 0.078, 0.24), Vector3(0, 0.0, 0.0), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.036, 0.020, 0.14), Vector3(0, 0.046, -0.01), dark, 0.5) # Rail
		add_gun_part(gun_pivot, Vector3(0.036, 0.075, 0.046), Vector3(0, -0.055, 0.065), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.032, 0.145, 0.038), Vector3(0, -0.088, -0.02), acc_c, met)
		add_gun_cyl(gun_pivot, 0.014, 0.14, Vector3(0, 0.012, -0.18), metal_c, 0.70)
		add_gun_cyl(gun_pivot, 0.012, 0.06, Vector3(0, -0.055, -0.10), dark, 0.3, Vector3(0, 0, 0))
	elif wid == "deagle":
		var d_main: Color = main_c if skin_id != "default" else Color(0.76, 0.78, 0.82)
		# Heavy iconic Deagle slide + top rib + lower frame + grip + hammer + sights
		add_gun_part(gun_pivot, Vector3(0.042, 0.044, 0.24), Vector3(0, 0.024, -0.06), d_main, 0.82)
		add_gun_part(gun_pivot, Vector3(0.028, 0.012, 0.22), Vector3(0, 0.048, -0.06), d_main.darkened(0.1), 0.85)
		add_gun_part(gun_pivot, Vector3(0.036, 0.022, 0.21), Vector3(0, -0.008, -0.04), metal_c, 0.65)
		add_gun_part(gun_pivot, Vector3(0.012, 0.014, 0.016), Vector3(0, 0.054, -0.16), dark, 0.6) # Front sight
		add_gun_part(gun_pivot, Vector3(0.026, 0.012, 0.014), Vector3(0, 0.054, 0.04), dark, 0.6) # Rear sight
		add_gun_part(gun_pivot, Vector3(0.014, 0.016, 0.018), Vector3(0, 0.025, 0.065), metal_c, 0.8, Vector3(-25, 0, 0)) # Hammer
		add_gun_part(gun_pivot, Vector3(0.036, 0.092, 0.054), Vector3(0, -0.050, 0.038), acc_c, 0.25, Vector3(-14, 0, 0))
	elif wid == "glock" or wid == "usps" or wid == "p250":
		add_gun_part(gun_pivot, Vector3(0.036, 0.038, 0.20), Vector3(0, 0.024, -0.045), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.032, 0.018, 0.18), Vector3(0, -0.004, -0.035), dark, 0.3)
		add_gun_part(gun_pivot, Vector3(0.010, 0.010, 0.014), Vector3(0, 0.046, -0.13), Color(0.9, 0.9, 0.9), 0.3) # Front sight
		add_gun_part(gun_pivot, Vector3(0.022, 0.010, 0.012), Vector3(0, 0.046, 0.04), dark, 0.5) # Rear sight
		add_gun_part(gun_pivot, Vector3(0.032, 0.086, 0.050), Vector3(0, -0.044, 0.038), acc_c, 0.25, Vector3(-13, 0, 0))
		if wid == "usps":
			add_gun_cyl(gun_pivot, 0.016, 0.16, Vector3(0, 0.020, -0.21), dark, 0.62)
	elif wid == "butterfly":
		# Authentic CS2 Curved Balisong angled so side profile of curved blade & dual handles is clearly visible
		var b_root := Node3D.new(); b_root.name = "ButterflyRoot"; b_root.position = Vector3(-0.03, 0.03, -0.04); b_root.rotation_degrees = Vector3(12, 22, -26); gun_pivot.add_child(b_root)
		var bh1 := Node3D.new(); bh1.name = "BHandle1"; bh1.position = Vector3(0, -0.014, 0.01); b_root.add_child(bh1)
		add_gun_part(bh1, Vector3(0.016, 0.024, 0.085), Vector3(0, 0.004, 0.042), dark, 0.55, Vector3(-8, 0, 0))
		add_gun_part(bh1, Vector3(0.016, 0.022, 0.075), Vector3(0, -0.008, 0.112), dark, 0.55, Vector3(-18, 0, 0))
		add_gun_cyl(bh1, 0.009, 0.026, Vector3(0, 0.006, 0.002), metal_c, 0.88, Vector3(0, 0, 90))
		var bh2 := Node3D.new(); bh2.name = "BHandle2"; bh2.position = Vector3(0, 0.014, 0.01); b_root.add_child(bh2)
		add_gun_part(bh2, Vector3(0.016, 0.024, 0.085), Vector3(0, -0.002, 0.042), acc_c, 0.55, Vector3(-4, 0, 0))
		add_gun_part(bh2, Vector3(0.016, 0.022, 0.075), Vector3(0, -0.010, 0.112), acc_c, 0.55, Vector3(-14, 0, 0))
		add_gun_cyl(bh2, 0.009, 0.026, Vector3(0, 0.0, 0.002), metal_c, 0.88, Vector3(0, 0, 90))
		add_gun_part(bh2, Vector3(0.018, 0.014, 0.022), Vector3(0, -0.022, 0.150), metal_c, 0.85, Vector3(-22, 0, 0))
		var bbl := Node3D.new(); bbl.name = "BBlade"; bbl.position = Vector3(0, 0.0, 0.0); b_root.add_child(bbl)
		# Swept 3-segment curved CS2 blade + fuller holes + sharp clip tip
		add_gun_part(bbl, Vector3(0.008, 0.034, 0.085), Vector3(0, 0.004, -0.042), main_c, 0.90, Vector3(6, 0, 0))
		add_gun_part(bbl, Vector3(0.008, 0.032, 0.085), Vector3(0, 0.016, -0.118), main_c, 0.92, Vector3(14, 0, 0))
		add_gun_part(bbl, Vector3(0.006, 0.022, 0.068), Vector3(0, 0.032, -0.184), main_c.lightened(0.20), 0.95, Vector3(24, 0, 0))
		for hx in [-0.05, -0.09, -0.13]:
			add_gun_cyl(bbl, 0.0045, 0.011, Vector3(0, 0.012 + (-hx * 0.12), hx), dark, 0.4, Vector3(0, 0, 90))
	elif wid == "bayonet":
		# Solid CS2 M9 Bayonet: ribbed olive grip + pommel + barrel-ring crossguard + sawback clip-point blade
		add_gun_cyl(gun_pivot, 0.018, 0.13, Vector3(0, -0.016, 0.06), Color(0.22, 0.25, 0.20), 0.3)
		for rg in [0.025, 0.055, 0.085]:
			add_gun_cyl(gun_pivot, 0.021, 0.012, Vector3(0, -0.016, rg), dark, 0.4)
		add_gun_cyl(gun_pivot, 0.022, 0.018, Vector3(0, -0.016, 0.128), metal_c, 0.8) # Pommel
		add_gun_part(gun_pivot, Vector3(0.024, 0.086, 0.018), Vector3(0, 0.004, -0.005), acc_c, 0.78) # Guard
		add_gun_cyl(gun_pivot, 0.016, 0.018, Vector3(0, 0.042, -0.005), metal_c, 0.85) # Barrel ring
		add_gun_part(gun_pivot, Vector3(0.011, 0.044, 0.24), Vector3(0, 0.012, -0.125), main_c, 0.88)
		add_gun_part(gun_pivot, Vector3(0.014, 0.012, 0.18), Vector3(0, 0.016, -0.12), main_c.darkened(0.28), 0.85) # Fuller
		add_gun_part(gun_pivot, Vector3(0.007, 0.024, 0.075), Vector3(0, 0.018, -0.255), main_c.lightened(0.18), 0.92, Vector3(-18, 0, 0))
	elif wid == "karambit" or wid == "talon":
		var k_root := Node3D.new(); k_root.name = "KnifeSpinRoot"; k_root.position = Vector3(-0.02, 0.02, -0.04); k_root.rotation_degrees = Vector3(8, 18, -22); gun_pivot.add_child(k_root)
		var handle_col: Color = Color(0.86, 0.83, 0.74) if wid == "talon" else dark
		# Finger ring at pommel
		add_gun_cyl(k_root, 0.020, 0.016, Vector3(0, -0.010, 0.085), handle_col, 0.4, Vector3(0, 0, 90))
		add_gun_cyl(k_root, 0.011, 0.018, Vector3(0, -0.010, 0.085), Color(0.05, 0.05, 0.06), 0.1, Vector3(0, 0, 90))
		# Ergonomic curved handle
		add_gun_part(k_root, Vector3(0.016, 0.028, 0.095), Vector3(0, -0.004, 0.025), handle_col, 0.35, Vector3(-12, 0, 0))
		# Curved claw blade (3 angled segments)
		add_gun_part(k_root, Vector3(0.008, 0.034, 0.070), Vector3(0, 0.008, -0.045), main_c, 0.90, Vector3(14, 0, 0))
		add_gun_part(k_root, Vector3(0.007, 0.028, 0.065), Vector3(0, 0.030, -0.102), main_c, 0.92, Vector3(32, 0, 0))
		add_gun_part(k_root, Vector3(0.005, 0.016, 0.050), Vector3(0, 0.058, -0.145), main_c.lightened(0.2), 0.95, Vector3(52, 0, 0))
	elif wid == "ursus":
		var k_root := Node3D.new(); k_root.name = "KnifeSpinRoot"; k_root.position = Vector3(-0.02, 0.02, -0.04); k_root.rotation_degrees = Vector3(8, 16, -18); gun_pivot.add_child(k_root)
		add_gun_part(k_root, Vector3(0.022, 0.034, 0.125), Vector3(0, -0.012, 0.045), dark, 0.3)
		add_gun_part(k_root, Vector3(0.024, 0.042, 0.016), Vector3(0, -0.004, -0.018), acc_c, 0.7)
		add_gun_part(k_root, Vector3(0.009, 0.038, 0.195), Vector3(0, 0.006, -0.115), main_c, 0.88)
		add_gun_part(k_root, Vector3(0.007, 0.024, 0.065), Vector3(0, 0.012, -0.220), main_c.lightened(0.18), 0.92, Vector3(-22, 0, 0))
	elif wid == "skeleton":
		var k_root := Node3D.new(); k_root.name = "KnifeSpinRoot"; k_root.position = Vector3(-0.02, 0.02, -0.04); k_root.rotation_degrees = Vector3(8, 18, -20); gun_pivot.add_child(k_root)
		add_gun_part(k_root, Vector3(0.010, 0.030, 0.110), Vector3(0, -0.006, 0.045), acc_c, 0.7)
		add_gun_cyl(k_root, 0.014, 0.012, Vector3(0, -0.006, 0.055), Color(0.05, 0.05, 0.06), 0.1, Vector3(0, 0, 90))
		add_gun_part(k_root, Vector3(0.008, 0.036, 0.175), Vector3(0, 0.006, -0.095), main_c, 0.90)
		add_gun_part(k_root, Vector3(0.006, 0.020, 0.060), Vector3(0, 0.010, -0.190), main_c.lightened(0.2), 0.94, Vector3(-18, 0, 0))
	else:
		add_gun_cyl(gun_pivot, 0.015, 0.12, Vector3(0, -0.018, 0.05), dark, 0.35)
		add_gun_part(gun_pivot, Vector3(0.009, 0.036, 0.18), Vector3(0, 0.006, -0.08), main_c, 0.85)

	if not (wid in ["knife", "butterfly", "bayonet"]):
		# Trigger guard + visible curved trigger ("курок")
		add_gun_part(gun_pivot, Vector3(0.014, 0.006, 0.052), Vector3(0, -0.050, 0.042), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.014, 0.026, 0.007), Vector3(0, -0.036, 0.016), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.007, 0.020, 0.008), Vector3(0, -0.034, 0.040), Color(0.68, 0.70, 0.75), 0.85, Vector3(22, 0, 0))

	muzzle_flash_mesh = MeshInstance3D.new()
	var msm := SphereMesh.new()
	msm.radius = 0.075
	msm.height = 0.15
	muzzle_flash_mesh.mesh = msm
	muzzle_flash_mesh.position = Vector3(0, 0.02, -0.54)
	var fm := StandardMaterial3D.new()
	fm.albedo_color = Color(1.0, 0.85, 0.2)
	fm.emission_enabled = true
	fm.emission = Color(1.0, 0.75, 0.15)
	fm.emission_energy_multiplier = 3.0
	muzzle_flash_mesh.material_override = fm
	muzzle_flash_mesh.visible = false
	gun_pivot.add_child(muzzle_flash_mesh)

func make_panel_style() -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.09, 0.13, 0.94)
	sb.border_color = Color(0.95, 0.55, 0.15, 0.88)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(12)
	sb.set_content_margin_all(18)
	return sb

func style_hud_btn(btn: Button, bg: Color, border: Color, font_sz: int = 16) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = bg
	normal.border_color = border
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(10)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = bg.lightened(0.22)
	pressed.border_color = Color(1, 1, 1, 0.95)
	pressed.set_border_width_all(2)
	pressed.set_corner_radius_all(10)
	btn.add_theme_stylebox_override("normal", normal)
	btn.add_theme_stylebox_override("hover", normal)
	btn.add_theme_stylebox_override("pressed", pressed)
	btn.add_theme_font_size_override("font_size", font_sz)

func register_movable(key: String, ctrl: Control) -> void:
	movable_hud[key] = ctrl
	hud_scales[key] = 1.0
	hud_alphas[key] = 1.0
	ctrl.gui_input.connect(func(ev: InputEvent):
		if not edit_hud_mode:
			return
		if ev is InputEventScreenTouch and ev.pressed:
			select_hud_edit_key(key)
		elif ev is InputEventMouseButton and ev.pressed:
			select_hud_edit_key(key)
		elif ev is InputEventScreenDrag:
			select_hud_edit_key(key)
			ctrl.position += ev.relative
		elif ev is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			select_hud_edit_key(key)
			ctrl.position += ev.relative
	)

func select_hud_edit_key(key: String) -> void:
	selected_hud_key = key
	if lbl_hud_sel != null:
		var sc: float = float(hud_scales.get(key, 1.0))
		var al: float = float(hud_alphas.get(key, 1.0))
		lbl_hud_sel.text = "Кнопка: %s | Размер: %d%% | Прозрачность: %d%%" % [key.to_upper(), int(sc * 100), int(al * 100)]

func adjust_hud_scale(delta_s: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var sc: float = clampf(float(hud_scales.get(selected_hud_key, 1.0)) + delta_s, 0.55, 1.85)
	hud_scales[selected_hud_key] = sc
	ctrl.pivot_offset = ctrl.size * 0.5
	ctrl.scale = Vector2(sc, sc)
	select_hud_edit_key(selected_hud_key)

func adjust_hud_alpha(delta_a: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var al: float = clampf(float(hud_alphas.get(selected_hud_key, 1.0)) + delta_a, 0.2, 1.0)
	hud_alphas[selected_hud_key] = al
	ctrl.modulate.a = al
	select_hud_edit_key(selected_hud_key)

func save_hud_layout() -> void:
	var cfg := ConfigFile.new()
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		cfg.set_value("pos", str(k), c.position)
		cfg.set_value("scale", str(k), float(hud_scales.get(k, 1.0)))
		cfg.set_value("alpha", str(k), float(hud_alphas.get(k, 1.0)))
	cfg.save(HUD_CFG_PATH)

func load_hud_layout() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(HUD_CFG_PATH) != OK:
		return
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		if cfg.has_section_key("pos", str(k)):
			var pos = cfg.get_value("pos", str(k))
			if pos is Vector2:
				c.position = pos
		if cfg.has_section_key("scale", str(k)):
			var sc: float = float(cfg.get_value("scale", str(k)))
			hud_scales[k] = sc
			c.pivot_offset = c.size * 0.5
			c.scale = Vector2(sc, sc)
		if cfg.has_section_key("alpha", str(k)):
			var al: float = float(cfg.get_value("alpha", str(k)))
			hud_alphas[k] = al
			c.modulate.a = al

func reset_hud_layout() -> void:
	var cfg := ConfigFile.new()
	cfg.save(HUD_CFG_PATH)
	get_tree().reload_current_scene()

func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("game", "sensitivity", look_sensitivity)
	cfg.set_value("game", "ch_color", crosshair_color_idx)
	cfg.set_value("game", "ch_size", crosshair_size)
	cfg.set_value("game", "ch_gap", crosshair_gap)
	cfg.set_value("game", "ch_dot", crosshair_dot)
	cfg.set_value("inv", "knife", equipped_knife)
	cfg.set_value("inv", "skins", equipped_skins)
	cfg.save(SETTINGS_CFG_PATH)

func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_CFG_PATH) != OK:
		return
	look_sensitivity = float(cfg.get_value("game", "sensitivity", 1.0))
	crosshair_color_idx = int(cfg.get_value("game", "ch_color", 0))
	crosshair_size = float(cfg.get_value("game", "ch_size", 9.0))
	crosshair_gap = float(cfg.get_value("game", "ch_gap", 4.0))
	crosshair_dot = bool(cfg.get_value("game", "ch_dot", true))
	equipped_knife = str(cfg.get_value("inv", "knife", "butterfly"))
	var saved_skins = cfg.get_value("inv", "skins", {})
	if saved_skins is Dictionary:
		for k in saved_skins.keys():
			equipped_skins[k] = saved_skins[k]

func rebuild_crosshair() -> void:
	if crosshair_root == null:
		return
	for c in crosshair_root.get_children():
		c.queue_free()
	var col: Color = CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][1]
	var th: float = 2.0
	var sz: float = crosshair_size
	var gp: float = crosshair_gap

	var rects := [
		Rect2(-th * 0.5, -gp - sz, th, sz), # Top
		Rect2(-th * 0.5, gp, th, sz),       # Bottom
		Rect2(-gp - sz, -th * 0.5, sz, th), # Left
		Rect2(gp, -th * 0.5, sz, th)        # Right
	]
	for r in rects:
		var tick := ColorRect.new()
		tick.color = col
		tick.position = r.position
		tick.size = r.size
		tick.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(tick)

	if crosshair_dot:
		var dot := ColorRect.new()
		dot.color = col
		dot.position = Vector2(-1.5, -1.5)
		dot.size = Vector2(3, 3)
		dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(dot)

func build_ui() -> void:
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)

	crosshair_root = Control.new()
	crosshair_root.set_anchors_preset(Control.PRESET_CENTER)
	crosshair_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(crosshair_root)

	flash_rect = ColorRect.new()
	flash_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash_rect.color = Color(1, 1, 1, 0)
	flash_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(flash_rect)

	damage_rect = ColorRect.new()
	damage_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	damage_rect.color = Color(0.85, 0.08, 0.08, 0)
	damage_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(damage_rect)

	death_fade_rect = ColorRect.new()
	death_fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	death_fade_rect.color = Color(0.0, 0.0, 0.0, 0.0)
	death_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(death_fade_rect)

	lbl_score = Label.new()
	lbl_score.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_score.offset_top = 18
	lbl_score.add_theme_font_size_override("font_size", 24)
	ui_layer.add_child(lbl_score)

	lbl_timer = Label.new()
	lbl_timer.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_timer.offset_top = 48
	lbl_timer.add_theme_font_size_override("font_size", 18)
	ui_layer.add_child(lbl_timer)

	lbl_buy_timer = Label.new()
	lbl_buy_timer.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	lbl_buy_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl_buy_timer.offset_left = -280; lbl_buy_timer.offset_top = 74; lbl_buy_timer.offset_right = -28
	lbl_buy_timer.add_theme_font_size_override("font_size", 15)
	lbl_buy_timer.modulate = Color(0.95, 0.85, 0.35)
	ui_layer.add_child(lbl_buy_timer)

	lbl_banner = Label.new()
	lbl_banner.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_banner.offset_top = 96
	lbl_banner.add_theme_font_size_override("font_size", 20)
	lbl_banner.modulate = Color(1, 0.85, 0.3)
	ui_layer.add_child(lbl_banner)

	prog_bar = ProgressBar.new()
	prog_bar.set_anchors_preset(Control.PRESET_CENTER)
	prog_bar.offset_left = -100; prog_bar.offset_right = 100
	prog_bar.offset_top = 45; prog_bar.offset_bottom = 68
	prog_bar.max_value = 100
	prog_bar.visible = false
	ui_layer.add_child(prog_bar)

	lbl_vitals = Label.new()
	lbl_vitals.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	lbl_vitals.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_vitals.offset_top = -72
	lbl_vitals.offset_bottom = -36
	lbl_vitals.add_theme_font_size_override("font_size", 20)
	ui_layer.add_child(lbl_vitals)

	var top_hbox := HBoxContainer.new()
	top_hbox.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	top_hbox.offset_left = -255; top_hbox.offset_top = 20; top_hbox.offset_right = -28
	top_hbox.add_theme_constant_override("separation", 10)
	ui_layer.add_child(top_hbox)

	btn_buy = Button.new()
	btn_buy.text = "Магазин"
	btn_buy.custom_minimum_size = Vector2(124, 48)
	style_hud_btn(btn_buy, Color(0.12, 0.16, 0.22, 0.88), Color(0.95, 0.75, 0.2, 0.8), 16)
	btn_buy.pressed.connect(open_buy_menu)
	top_hbox.add_child(btn_buy)

	var btn_menu := Button.new()
	btn_menu.text = "Меню"
	btn_menu.custom_minimum_size = Vector2(88, 48)
	style_hud_btn(btn_menu, Color(0.12, 0.16, 0.22, 0.88), Color(0.6, 0.65, 0.75, 0.7), 16)
	btn_menu.pressed.connect(show_menu)
	top_hbox.add_child(btn_menu)

	btn_fire = Button.new()
	btn_fire.text = "ОГОНЬ"
	btn_fire.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_fire.offset_left = -142; btn_fire.offset_top = -178
	btn_fire.offset_right = -38; btn_fire.offset_bottom = -74
	style_hud_btn(btn_fire, Color(0.75, 0.18, 0.18, 0.78), Color(1.0, 0.35, 0.35, 0.95), 18)
	btn_fire.gui_input.connect(func(ev: InputEvent):
		if edit_hud_mode:
			return
		if ev is InputEventScreenTouch:
			fire_held = ev.pressed
		elif ev is InputEventScreenDrag and fire_held and player_body != null and player_head != null:
			var sens: float = 0.005 * look_sensitivity
			player_body.rotate_y(-ev.relative.x * sens)
			player_head.rotate_x(-ev.relative.y * sens)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)
	)
	btn_fire.button_down.connect(func():
		if not edit_hud_mode: fire_held = true
	)
	btn_fire.button_up.connect(func(): fire_held = false)
	ui_layer.add_child(btn_fire)
	register_movable("fire", btn_fire)

	btn_jump = Button.new()
	btn_jump.text = "ПРЫЖОК"
	btn_jump.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_jump.offset_left = -238; btn_jump.offset_top = -132
	btn_jump.offset_right = -152; btn_jump.offset_bottom = -74
	style_hud_btn(btn_jump, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 14)
	btn_jump.pressed.connect(func():
		if not edit_hud_mode: jump_queued = true
	)
	ui_layer.add_child(btn_jump)
	register_movable("jump", btn_jump)

	btn_crouch = Button.new()
	btn_crouch.text = "ПРИСЕД"
	btn_crouch.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_crouch.offset_left = -332; btn_crouch.offset_top = -132
	btn_crouch.offset_right = -246; btn_crouch.offset_bottom = -74
	style_hud_btn(btn_crouch, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_crouch.pressed.connect(func():
		if edit_hud_mode: return
		is_crouching = not is_crouching
		btn_crouch.modulate = Color(1.0, 0.85, 0.3, float(hud_alphas.get("crouch", 1.0))) if is_crouching else Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))
	)
	ui_layer.add_child(btn_crouch)
	register_movable("crouch", btn_crouch)

	btn_reload = Button.new()
	btn_reload.text = "ПЕРЕЗАР."
	btn_reload.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_reload.offset_left = -238; btn_reload.offset_top = -196
	btn_reload.offset_right = -152; btn_reload.offset_bottom = -142
	style_hud_btn(btn_reload, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_reload.pressed.connect(func():
		if edit_hud_mode: return
		var p: Dictionary = get_player()
		if not p.is_empty() and p["alive"]: start_reload(p)
	)
	ui_layer.add_child(btn_reload)
	register_movable("reload", btn_reload)

	btn_scope = Button.new()
	btn_scope.text = "ПРИЦЕЛ"
	btn_scope.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_scope.offset_left = -332; btn_scope.offset_top = -196
	btn_scope.offset_right = -246; btn_scope.offset_bottom = -142
	style_hud_btn(btn_scope, Color(0.14, 0.34, 0.48, 0.88), Color(0.4, 0.85, 1.0, 0.9), 13)
	btn_scope.visible = false
	btn_scope.pressed.connect(func():
		if not edit_hud_mode: toggle_scope()
	)
	ui_layer.add_child(btn_scope)
	register_movable("scope", btn_scope)

	# Sniper Scope Overlay
	scope_overlay = Control.new()
	scope_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	scope_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.visible = false
	ui_layer.add_child(scope_overlay)
	ui_layer.move_child(scope_overlay, 0)

	var sh_line := ColorRect.new()
	sh_line.color = Color(0, 0, 0, 0.92)
	sh_line.set_anchors_preset(Control.PRESET_HCENTER_WIDE)
	sh_line.offset_top = -1; sh_line.offset_bottom = 1
	sh_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sh_line)

	var sv_line := ColorRect.new()
	sv_line.color = Color(0, 0, 0, 0.92)
	sv_line.set_anchors_preset(Control.PRESET_VCENTER_WIDE)
	sv_line.offset_left = -1; sv_line.offset_right = 1
	sv_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sv_line)

	for side_cfg in [
		[Control.PRESET_LEFT_WIDE, 0, 320, 0, 0],
		[Control.PRESET_RIGHT_WIDE, -320, 0, 0, 0],
		[Control.PRESET_TOP_WIDE, 0, 0, 0, 95],
		[Control.PRESET_BOTTOM_WIDE, 0, 0, -95, 0]
	]:
		var bar := ColorRect.new()
		bar.color = Color(0.02, 0.02, 0.03, 0.96)
		bar.set_anchors_preset(side_cfg[0])
		bar.offset_left = side_cfg[1]; bar.offset_right = side_cfg[2]
		bar.offset_top = side_cfg[3]; bar.offset_bottom = side_cfg[4]
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		scope_overlay.add_child(bar)

	# Specific Grenade Selector Bar (HE, FLASH, SMOKE, MOLLY)
	nade_bar = HBoxContainer.new()
	nade_bar.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	nade_bar.offset_left = -332; nade_bar.offset_top = -256
	nade_bar.offset_right = -38; nade_bar.offset_bottom = -206
	nade_bar.add_theme_constant_override("separation", 6)
	ui_layer.add_child(nade_bar)
	for gid in ["he", "flash", "smoke", "molly"]:
		var gb := Button.new()
		gb.text = str(GRENADES[gid]["short"])
		gb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var gcol: Color = GRENADES[gid]["color"]
		style_hud_btn(gb, Color(0.12, 0.16, 0.22, 0.85), gcol, 12)
		var g_copy: String = gid
		gb.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"]:
				throw_specific_grenade(p, g_copy)
		)
		nade_bar.add_child(gb)
		nade_buttons[gid] = gb
	register_movable("grenades", nade_bar)

	btn_plant = Button.new()
	btn_plant.text = "PLANT C4"
	btn_plant.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_plant.offset_left = -152; btn_plant.offset_top = -320
	btn_plant.offset_right = -38; btn_plant.offset_bottom = -264
	style_hud_btn(btn_plant, Color(0.75, 0.48, 0.08, 0.92), Color(1.0, 0.8, 0.2, 1.0), 16)
	btn_plant.visible = false
	btn_plant.button_down.connect(func():
		if not edit_hud_mode: plant_held = true
	)
	btn_plant.button_up.connect(func(): plant_held = false)
	ui_layer.add_child(btn_plant)
	register_movable("plant", btn_plant)

	btn_defuse = Button.new()
	btn_defuse.text = "DEFUSE"
	btn_defuse.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_defuse.offset_left = -152; btn_defuse.offset_top = -320
	btn_defuse.offset_right = -38; btn_defuse.offset_bottom = -264
	style_hud_btn(btn_defuse, Color(0.12, 0.5, 0.78, 0.92), Color(0.4, 0.85, 1.0, 1.0), 16)
	btn_defuse.visible = false
	btn_defuse.button_down.connect(func():
		if not edit_hud_mode: defuse_held = true
	)
	btn_defuse.button_up.connect(func(): defuse_held = false)
	ui_layer.add_child(btn_defuse)

	w_hbox = HBoxContainer.new()
	w_hbox.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	w_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	w_hbox.offset_top = -126; w_hbox.offset_bottom = -80
	w_hbox.add_theme_constant_override("separation", 10)
	w_hbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(w_hbox)

	var slots := [["Осн.", "primary"], ["Пистолет", "pistol"], ["Нож", "knife"]]
	for s in slots:
		var b := Button.new()
		b.text = str(s[0])
		b.custom_minimum_size = Vector2(96, 46)
		style_hud_btn(b, Color(0.12, 0.15, 0.22, 0.85), Color(0.55, 0.62, 0.72, 0.8), 15)
		var slot_name: String = str(s[1])
		slot_buttons[slot_name] = b
		b.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"] and (slot_name != "primary" or p["weapons"]["primary"] != null):
				if p["slot"] == slot_name:
					inspect_timer = 1.65
				else:
					p["slot"] = slot_name
					p["reload_timer"] = 0.0
					scope_level = 0
					apply_scope_state()
					update_gun_visual(p)
		)
		w_hbox.add_child(b)

	# HUD Edit Panel (Drag + Size + Opacity)
	hud_edit_panel = PanelContainer.new()
	hud_edit_panel.add_theme_stylebox_override("panel", make_panel_style())
	hud_edit_panel.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_edit_panel.offset_left = 40; hud_edit_panel.offset_right = -40
	hud_edit_panel.offset_top = 18; hud_edit_panel.offset_bottom = 148
	hud_edit_panel.visible = false
	ui_layer.add_child(hud_edit_panel)

	var evbox := VBoxContainer.new()
	evbox.add_theme_constant_override("separation", 8)
	hud_edit_panel.add_child(evbox)

	lbl_hud_sel = Label.new()
	lbl_hud_sel.text = "Нажми на кнопку и перетащи. Выбрано: FIRE"
	lbl_hud_sel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_hud_sel.add_theme_font_size_override("font_size", 15)
	evbox.add_child(lbl_hud_sel)

	var e_row := HBoxContainer.new()
	e_row.alignment = BoxContainer.ALIGNMENT_CENTER
	e_row.add_theme_constant_override("separation", 8)
	evbox.add_child(e_row)

	var edit_btns := [
		["Размер -", func(): adjust_hud_scale(-0.12)],
		["Размер +", func(): adjust_hud_scale(0.12)],
		["Прозр. -", func(): adjust_hud_alpha(-0.15)],
		["Прозр. +", func(): adjust_hud_alpha(0.15)]
	]
	for eb in edit_btns:
		var b := Button.new()
		b.text = str(eb[0])
		b.custom_minimum_size = Vector2(96, 38)
		style_hud_btn(b, Color(0.16, 0.20, 0.28, 0.95), Color(0.45, 0.65, 0.88, 0.8), 13)
		b.pressed.connect(eb[1])
		e_row.add_child(b)

	var btn_save_hud := Button.new()
	btn_save_hud.text = "Сохранить"
	btn_save_hud.custom_minimum_size = Vector2(110, 38)
	style_hud_btn(btn_save_hud, Color(0.15, 0.55, 0.25, 0.95), Color(0.4, 0.95, 0.5, 1.0), 14)
	btn_save_hud.pressed.connect(func():
		edit_hud_mode = false
		hud_edit_panel.visible = false
		btn_plant.visible = false
		btn_defuse.position = btn_plant.position
		save_hud_layout()
		show_menu()
	)
	e_row.add_child(btn_save_hud)

	var btn_reset_hud := Button.new()
	btn_reset_hud.text = "Сброс"
	btn_reset_hud.custom_minimum_size = Vector2(88, 38)
	style_hud_btn(btn_reset_hud, Color(0.65, 0.2, 0.2, 0.95), Color(1.0, 0.4, 0.4, 1.0), 14)
	btn_reset_hud.pressed.connect(reset_hud_layout)
	e_row.add_child(btn_reset_hud)

	joy_bg = ColorRect.new()
	joy_bg.size = Vector2(110, 110)
	joy_bg.color = Color(1, 1, 1, 0.18)
	joy_bg.visible = false
	joy_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(joy_bg)

	joy_knob = ColorRect.new()
	joy_knob.size = Vector2(44, 44)
	joy_knob.color = Color(1, 1, 1, 0.5)
	joy_knob.position = Vector2(33, 33)
	joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	joy_bg.add_child(joy_knob)

	# CS2 Main Menu (Play / Inventory / Settings)
	menu_panel = PanelContainer.new()
	var msb := StyleBoxFlat.new()
	msb.bg_color = Color(0.05, 0.07, 0.11, 0.90)
	msb.border_color = Color(0.95, 0.56, 0.12, 0.92)
	msb.set_border_width_all(2)
	msb.set_corner_radius_all(10)
	msb.set_content_margin_all(18)
	menu_panel.add_theme_stylebox_override("panel", msb)
	menu_panel.set_anchors_preset(Control.PRESET_CENTER)
	menu_panel.offset_left = -380; menu_panel.offset_right = 380
	menu_panel.offset_top = -275; menu_panel.offset_bottom = 275
	ui_layer.add_child(menu_panel)

	var mv := VBoxContainer.new()
	mv.add_theme_constant_override("separation", 10)
	menu_panel.add_child(mv)

	# Top CS2 Navigation Bar
	var top_nav := HBoxContainer.new()
	top_nav.add_theme_constant_override("separation", 8)
	mv.add_child(top_nav)

	var logo := Label.new()
	logo.text = "CS2 MOBILE"
	logo.add_theme_font_size_override("font_size", 22)
	logo.modulate = Color(1.0, 0.68, 0.18)
	logo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_nav.add_child(logo)

	for tab_info in [["play", "ИГРАТЬ"], ["inv", "ИНВЕНТАРЬ"], ["cfg", "НАСТРОЙКИ"]]:
		var tb := Button.new()
		tb.text = str(tab_info[1])
		tb.custom_minimum_size = Vector2(130, 40)
		var tkey: String = str(tab_info[0])
		menu_tab_btns[tkey] = tb
		tb.pressed.connect(func(): switch_menu_tab(tkey))
		top_nav.add_child(tb)

	# TAB 1: PLAY
	var play_view := VBoxContainer.new()
	play_view.add_theme_constant_override("separation", 10)
	mv.add_child(play_view)
	menu_tab_views["play"] = play_view

	var lbl_map := Label.new()
	lbl_map.text = "ВЫБОР КАРТЫ"
	lbl_map.add_theme_font_size_override("font_size", 12)
	lbl_map.modulate = Color(0.68, 0.74, 0.84)
	play_view.add_child(lbl_map)

	var map_row := HBoxContainer.new()
	map_row.add_theme_constant_override("separation", 10)
	play_view.add_child(map_row)
	for mid in ["dust2", "mirage", "inferno", "aim_map"]:
		var mb := Button.new()
		mb.text = ("aim_botz" if mid == "aim_map" else "de_" + mid) + "\n" + str(MAPS[mid]["title"]).to_upper()
		mb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		mb.custom_minimum_size = Vector2(0, 56)
		var mkey: String = mid
		map_btns[mkey] = mb
		mb.pressed.connect(func():
			current_map = mkey
			rebuild_map(current_map)
			refresh_menu_styles()
		)
		map_row.add_child(mb)

	var team_row := HBoxContainer.new()
	team_row.add_theme_constant_override("separation", 10)
	play_view.add_child(team_row)

	btn_pick_t = Button.new()
	btn_pick_t.text = "ТЕРРОРИСТЫ (T)"
	btn_pick_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_pick_t.custom_minimum_size = Vector2(0, 44)
	btn_pick_t.pressed.connect(func():
		player_team = "T"
		refresh_menu_styles()
	)
	team_row.add_child(btn_pick_t)

	btn_pick_ct = Button.new()
	btn_pick_ct.text = "СПЕЦНАЗ (CT)"
	btn_pick_ct.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_pick_ct.custom_minimum_size = Vector2(0, 44)
	btn_pick_ct.pressed.connect(func():
		player_team = "CT"
		refresh_menu_styles()
	)
	team_row.add_child(btn_pick_ct)

	var mode_row := HBoxContainer.new()
	mode_row.add_theme_constant_override("separation", 6)
	play_view.add_child(mode_row)
	for md in [
		["1v1", "1 на 1", 1],
		["2v2", "Напарники 2v2", 2],
		["5v5", "5 на 5", 5],
		["10v10", "10 на 10", 10],
		["train", "Тренировка/Бхоп", 1]
	]:
		var sb := Button.new()
		sb.text = str(md[1])
		sb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sb.custom_minimum_size = Vector2(0, 42)
		var m_key: String = str(md[0])
		var s_val: int = int(md[2])
		size_btns[m_key] = sb
		sb.pressed.connect(func():
			game_mode = m_key
			team_size = s_val
			refresh_menu_styles()
		)
		mode_row.add_child(sb)

	var diff_row := HBoxContainer.new()
	diff_row.add_theme_constant_override("separation", 10)
	play_view.add_child(diff_row)
	for df in [["Боты: Лёгкие", "easy"], ["Боты: Средние", "normal"], ["Боты: Сложные", "hard"]]:
		var db := Button.new()
		db.text = str(df[0])
		db.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		db.custom_minimum_size = Vector2(0, 38)
		var d_key: String = str(df[1])
		diff_btns[d_key] = db
		db.pressed.connect(func():
			difficulty = d_key
			refresh_menu_styles()
		)
		diff_row.add_child(db)

	var btn_start := Button.new()
	btn_start.text = "НАЧАТЬ МАТЧ"
	btn_start.custom_minimum_size = Vector2(0, 52)
	style_hud_btn(btn_start, Color(0.16, 0.56, 0.24, 0.96), Color(0.45, 0.95, 0.55, 1.0), 20)
	btn_start.pressed.connect(start_match)
	play_view.add_child(btn_start)

	btn_resume = Button.new()
	btn_resume.text = "ПРОДОЛЖИТЬ ТЕКУЩИЙ МАТЧ"
	btn_resume.custom_minimum_size = Vector2(0, 42)
	style_hud_btn(btn_resume, Color(0.85, 0.45, 0.1, 0.92), Color(1.0, 0.75, 0.3, 1.0), 15)
	btn_resume.visible = false
	btn_resume.pressed.connect(func():
		menu_panel.visible = false
		phase = "LIVE"
		if player_cam != null:
			player_cam.current = true
		if not OS.has_feature("mobile"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	)
	play_view.add_child(btn_resume)

	# TAB 2: INVENTORY (CS2 Loadout & Skins)
	var inv_view := HBoxContainer.new()
	inv_view.add_theme_constant_override("separation", 12)
	inv_view.custom_minimum_size = Vector2(0, 420)
	inv_view.visible = false
	mv.add_child(inv_view)
	menu_tab_views["inv"] = inv_view

	var inv_scroll := ScrollContainer.new()
	inv_scroll.custom_minimum_size = Vector2(215, 410)
	inv_view.add_child(inv_scroll)

	inv_weapon_list = VBoxContainer.new()
	inv_weapon_list.add_theme_constant_override("separation", 6)
	inv_scroll.add_child(inv_weapon_list)

	var inv_right := VBoxContainer.new()
	inv_right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inv_right.add_theme_constant_override("separation", 8)
	inv_view.add_child(inv_right)

	inv_preview_lbl = Label.new()
	inv_preview_lbl.add_theme_font_size_override("font_size", 18)
	inv_preview_lbl.modulate = Color(1.0, 0.78, 0.3)
	inv_right.add_child(inv_preview_lbl)

	var skin_scroll := ScrollContainer.new()
	skin_scroll.custom_minimum_size = Vector2(0, 360)
	skin_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inv_right.add_child(skin_scroll)

	inv_skin_grid = GridContainer.new()
	inv_skin_grid.columns = 2
	inv_skin_grid.add_theme_constant_override("h_separation", 8)
	inv_skin_grid.add_theme_constant_override("v_separation", 8)
	skin_scroll.add_child(inv_skin_grid)

	# TAB 3: SETTINGS (Sensitivity, Crosshair, HUD Layout)
	var cfg_view := VBoxContainer.new()
	cfg_view.add_theme_constant_override("separation", 12)
	cfg_view.visible = false
	mv.add_child(cfg_view)
	menu_tab_views["cfg"] = cfg_view

	cfg_sens_lbl = Label.new()
	cfg_sens_lbl.add_theme_font_size_override("font_size", 16)
	cfg_view.add_child(cfg_sens_lbl)

	var sens_row := HBoxContainer.new()
	sens_row.add_theme_constant_override("separation", 10)
	cfg_view.add_child(sens_row)
	for s_btn in [["- 0.2", -0.2], ["- 0.05", -0.05], ["+ 0.05", 0.05], ["+ 0.2", 0.2]]:
		var b := Button.new()
		b.text = str(s_btn[0])
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.custom_minimum_size = Vector2(0, 42)
		var dv: float = float(s_btn[1])
		style_hud_btn(b, Color(0.14, 0.18, 0.26, 0.92), Color(0.4, 0.65, 0.95, 0.8), 15)
		b.pressed.connect(func():
			look_sensitivity = clampf(look_sensitivity + dv, 0.2, 3.0)
			save_settings()
			refresh_settings_ui()
		)
		sens_row.add_child(b)

	cfg_ch_lbl = Label.new()
	cfg_ch_lbl.add_theme_font_size_override("font_size", 16)
	cfg_view.add_child(cfg_ch_lbl)

	var ch_row1 := HBoxContainer.new()
	ch_row1.add_theme_constant_override("separation", 8)
	cfg_view.add_child(ch_row1)
	for ci in range(CROSSHAIR_COLORS.size()):
		var cb := Button.new()
		cb.text = str(CROSSHAIR_COLORS[ci][0])
		cb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cb.custom_minimum_size = Vector2(0, 40)
		var c_idx: int = ci
		style_hud_btn(cb, Color(0.14, 0.18, 0.24, 0.9), CROSSHAIR_COLORS[ci][1], 13)
		cb.pressed.connect(func():
			crosshair_color_idx = c_idx
			rebuild_crosshair()
			save_settings()
			refresh_settings_ui()
		)
		ch_row1.add_child(cb)

	var ch_row2 := HBoxContainer.new()
	ch_row2.add_theme_constant_override("separation", 8)
	cfg_view.add_child(ch_row2)
	for ch_adj in [
		["Размер -", func(): crosshair_size = clampf(crosshair_size - 2.0, 4.0, 18.0)],
		["Размер +", func(): crosshair_size = clampf(crosshair_size + 2.0, 4.0, 18.0)],
		["Зазор -",  func(): crosshair_gap = clampf(crosshair_gap - 1.5, 1.0, 12.0)],
		["Зазор +",  func(): crosshair_gap = clampf(crosshair_gap + 1.5, 1.0, 12.0)],
		["Точка",    func(): crosshair_dot = not crosshair_dot]
	]:
		var b := Button.new()
		b.text = str(ch_adj[0])
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.custom_minimum_size = Vector2(0, 40)
		style_hud_btn(b, Color(0.14, 0.18, 0.24, 0.9), Color(0.55, 0.65, 0.78, 0.8), 13)
		b.pressed.connect(func():
			ch_adj[1].call()
			rebuild_crosshair()
			save_settings()
			refresh_settings_ui()
		)
		ch_row2.add_child(b)

	var btn_hud_edit := Button.new()
	btn_hud_edit.text = "НАСТРОИТЬ РАСКЛАДКУ, РАЗМЕР И ПРОЗРАЧНОСТЬ КНОПОК"
	btn_hud_edit.custom_minimum_size = Vector2(0, 50)
	style_hud_btn(btn_hud_edit, Color(0.82, 0.42, 0.1, 0.95), Color(1.0, 0.75, 0.28, 1.0), 15)
	btn_hud_edit.pressed.connect(func():
		menu_panel.visible = false
		edit_hud_mode = true
		hud_edit_panel.visible = true
		btn_plant.visible = true
		select_hud_edit_key("fire")
	)
	cfg_view.add_child(btn_hud_edit)

	switch_menu_tab("play")
	refresh_menu_styles()
	refresh_inventory_ui()
	refresh_settings_ui()

	# Buy Panel
	buy_panel = PanelContainer.new()
	buy_panel.add_theme_stylebox_override("panel", make_panel_style())
	buy_panel.set_anchors_preset(Control.PRESET_CENTER)
	buy_panel.offset_left = -245; buy_panel.offset_right = 245
	buy_panel.offset_top = -230; buy_panel.offset_bottom = 230
	buy_panel.visible = false
	ui_layer.add_child(buy_panel)

	var bv := VBoxContainer.new()
	bv.add_theme_constant_override("separation", 8)
	buy_panel.add_child(bv)

	buy_money_lbl = Label.new()
	buy_money_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	buy_money_lbl.add_theme_font_size_override("font_size", 20)
	bv.add_child(buy_money_lbl)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(440, 320)
	bv.add_child(scroll)

	buy_grid = GridContainer.new()
	buy_grid.columns = 2
	buy_grid.add_theme_constant_override("h_separation", 8)
	buy_grid.add_theme_constant_override("v_separation", 8)
	scroll.add_child(buy_grid)

	var btn_close_buy := Button.new()
	btn_close_buy.text = "Закрыть"
	btn_close_buy.custom_minimum_size = Vector2(0, 44)
	btn_close_buy.pressed.connect(close_buy_menu)
	bv.add_child(btn_close_buy)

func switch_menu_tab(tab_key: String) -> void:
	for k in menu_tab_views.keys():
		menu_tab_views[k].visible = (str(k) == tab_key)
	for k in menu_tab_btns.keys():
		var sel: bool = (str(k) == tab_key)
		style_hud_btn(menu_tab_btns[k], Color(0.22, 0.28, 0.38, 0.95) if sel else Color(0.10, 0.13, 0.18, 0.85), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.4, 0.48, 0.5), 14)

func refresh_inventory_ui() -> void:
	if inv_weapon_list == null or inv_skin_grid == null:
		return
	for c in inv_weapon_list.get_children():
		c.queue_free()
	for c in inv_skin_grid.get_children():
		c.queue_free()

	var all_w := ["butterfly", "karambit", "bayonet", "talon", "skeleton", "ursus", "knife", "ak47", "m4a1s", "awp", "deagle", "usps", "glock", "p250", "mac10", "mp9", "xm1014", "galil", "famas", "aug", "ssg08"]
	for wid in all_w:
		var b := Button.new()
		var is_eq_knife: bool = (wid == equipped_knife)
		var tag: String = " [ЭКИП]" if is_eq_knife else ""
		b.text = str(WEAPONS[wid]["name"]) + tag
		b.custom_minimum_size = Vector2(195, 36)
		var sel: bool = (wid == inv_selected_weapon)
		style_hud_btn(b, Color(0.24, 0.30, 0.42, 0.95) if sel else Color(0.11, 0.14, 0.20, 0.88), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.42, 0.52, 0.55), 13)
		var w_copy: String = wid
		b.pressed.connect(func():
			inv_selected_weapon = w_copy
			if WEAPONS[w_copy]["slot"] == "knife":
				equipped_knife = w_copy
				var p: Dictionary = get_player()
				if not p.is_empty():
					p["weapons"]["knife"]["id"] = equipped_knife
					if p["slot"] == "knife":
						update_gun_visual(p)
				save_settings()
			refresh_inventory_ui()
		)
		inv_weapon_list.add_child(b)

	var cur_skin: String = str(equipped_skins.get(inv_selected_weapon, "default"))
	inv_preview_lbl.text = "%s  |  Скин: %s" % [WEAPONS[inv_selected_weapon]["name"], SKINS[cur_skin]["name"]]

	for sk_id in SKINS.keys():
		var sk: Dictionary = SKINS[sk_id]
		var sb := Button.new()
		sb.text = str(sk["name"])
		sb.custom_minimum_size = Vector2(235, 44)
		var eq: bool = (str(sk_id) == cur_skin)
		var rcol: Color = sk["rarity"]
		style_hud_btn(sb, Color(0.22, 0.26, 0.34, 0.96) if eq else Color(0.11, 0.13, 0.18, 0.90), Color(1.0, 0.85, 0.25, 1.0) if eq else rcol, 14)
		var s_copy: String = str(sk_id)
		sb.pressed.connect(func():
			equipped_skins[inv_selected_weapon] = s_copy
			save_settings()
			var p: Dictionary = get_player()
			if not p.is_empty():
				update_gun_visual(p)
			play_tone(720.0, 0.05, 0.14, 0.0, true)
			refresh_inventory_ui()
		)
		inv_skin_grid.add_child(sb)

func refresh_settings_ui() -> void:
	if cfg_sens_lbl != null:
		cfg_sens_lbl.text = "Чувствительность обзора: %.2fx" % look_sensitivity
	if cfg_ch_lbl != null:
		var cname: String = str(CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][0])
		cfg_ch_lbl.text = "Прицел: %s  |  Размер: %d  |  Зазор: %d  |  Точка: %s" % [cname, int(crosshair_size), int(crosshair_gap), "Да" if crosshair_dot else "Нет"]

func refresh_menu_styles() -> void:
	for k in map_btns.keys():
		var sel := (str(k) == current_map)
		style_hud_btn(map_btns[k], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)
	for mk in size_btns.keys():
		var sel := (str(mk) == game_mode)
		style_hud_btn(size_btns[mk], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 12)
	style_hud_btn(btn_pick_t, Color(0.65, 0.4, 0.08, 0.9) if player_team == "T" else Color(0.14, 0.18, 0.24, 0.9), Color(1.0, 0.72, 0.2, 1.0) if player_team == "T" else Color(0.4, 0.45, 0.5, 0.6), 15)
	style_hud_btn(btn_pick_ct, Color(0.12, 0.42, 0.7, 0.9) if player_team == "CT" else Color(0.14, 0.18, 0.24, 0.9), Color(0.35, 0.8, 1.0, 1.0) if player_team == "CT" else Color(0.4, 0.45, 0.5, 0.6), 15)
	for k in diff_btns.keys():
		var sel := (str(k) == difficulty)
		style_hud_btn(diff_btns[k], Color(0.25, 0.3, 0.42, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.65, 0.2, 0.95) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)

func show_menu() -> void:
	phase = "MENU"
	menu_panel.visible = true
	buy_panel.visible = false
	btn_resume.visible = match_started
	fire_held = false
	damage_alpha = 0.0
	if damage_rect != null: damage_rect.color.a = 0.0
	death_timer = 0.0
	death_fade_alpha = 0.0
	spectate_id = ""
	if death_fade_rect != null: death_fade_rect.color.a = 0.0
	if menu_cam != null:
		menu_cam.current = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func start_match() -> void:
	rebuild_map(current_map)
	match_started = true
	menu_panel.visible = false
	score_t = 0
	score_ct = 0
	round_num = 1
	actors.clear()

	if game_mode == "train":
		actors.append(make_actor("PLAYER_0", player_team, true, 0))
	else:
		for i in team_size:
			var is_p: bool = (player_team == "T" and i == 0)
			actors.append(make_actor("T_%d" % i, "T", is_p, i))
		for i in team_size:
			var is_p: bool = (player_team == "CT" and i == 0)
			actors.append(make_actor("CT_%d" % i, "CT", is_p, i))

	start_round()

func make_actor(id: String, team: String, is_player: bool, idx: int) -> Dictionary:
	var pistol: String = "glock" if team == "T" else "usps"
	var k_id: String = equipped_knife if is_player else "knife"
	var lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN", "MID"]
	return {
		"id": id,
		"team": team,
		"is_player": is_player,
		"lane": lanes[idx % lanes.size()],
		"hp": 100,
		"alive": true,
		"money": 800,
		"slot": "pistol",
		"weapons": {
			"knife": {"id": k_id, "mag": 0, "res": 0},
			"pistol": {"id": pistol, "mag": WEAPONS[pistol]["mag"], "res": WEAPONS[pistol]["res"]},
			"primary": null
		},
		"grenades": {"he": 0, "flash": 0, "smoke": 0, "molly": 0},
		"fire_cd": 0.0,
		"reload_timer": 0.0,
		"blind_timer": 0.0,
		"target_site": "A" if (idx % 2 == 0) else "B",
		"strafe_dir": 1.0,
		"strafe_timer": 0.0,
		"last_pos": Vector3.ZERO,
		"stuck_timer": 0.0,
		"wp_path": [],
		"wp_step": 0,
		"wp_goal_key": "",
		"wp_offset": Vector2(randf_range(-40.0, 40.0), randf_range(-40.0, 40.0)),
		"anim_t": randf_range(0.0, 6.28),
		"node": null
	}

func start_round() -> void:
	for c in world_root.get_children():
		c.queue_free()
	grenades_active.clear()
	smokes_active.clear()
	fires_active.clear()

	phase = "BUY"
	freeze_timer = 2.0
	buy_timer = BUY_DURATION
	round_timer = 105.0
	action_progress = 0.0
	bomb_state = "CARRIED"
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.visible = false
	fire_held = false
	is_crouching = false
	if btn_crouch != null:
		btn_crouch.modulate = Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))

	var sp_zones: Dictionary = MAPS[current_map]["spawns"]
	var t_rect: Rect2 = sp_zones["T"]
	var ct_rect: Rect2 = sp_zones["CT"]

	var ti: int = 0
	var cti: int = 0

	var c4_holder: Dictionary = {}
	for a in actors:
		if a["team"] == "T" and (c4_holder.is_empty() or a["is_player"]):
			c4_holder = a

	for a in actors:
		a["alive"] = true
		a["hp"] = 100
		a["fire_cd"] = 0.0
		a["reload_timer"] = 0.0
		a["blind_timer"] = 0.0
		a["money"] = 16000 if game_mode == "train" else maxi(800, int(a["money"]))
		a["wp_path"] = []
		a["wp_step"] = 0
		a["wp_goal_key"] = ""

		if a["is_player"]:
			a["weapons"]["knife"]["id"] = equipped_knife

		for s in ["pistol", "primary"]:
			if a["weapons"][s] != null:
				var wd: Dictionary = WEAPONS[a["weapons"][s]["id"]]
				a["weapons"][s]["mag"] = wd["mag"]
				a["weapons"][s]["res"] = wd["res"]
		a["slot"] = "primary" if a["weapons"]["primary"] != null else "pistol"

		if not a["is_player"] and round_num > 1:
			bot_auto_buy(a)

		var idx_in_team: int = ti if a["team"] == "T" else cti
		var cols := 5
		var row: int = idx_in_team / cols
		var col_i: int = idx_in_team % cols
		var base_r: Rect2 = t_rect if a["team"] == "T" else ct_rect
		var sp2 := Vector2(
			base_r.position.x + 80.0 + float(col_i) * ((base_r.size.x - 160.0) / 4.0),
			base_r.position.y + 55.0 + float(row) * 75.0
		)
		if a["team"] == "T":
			ti += 1
		else:
			cti += 1

		var body := CharacterBody3D.new()
		body.collision_layer = 2
		body.collision_mask = 1
		body.position = to_3d(sp2, 1.0)
		var col := CollisionShape3D.new()
		var cap := CapsuleShape3D.new()
		cap.radius = 0.42
		cap.height = 1.75
		col.shape = cap
		body.add_child(col)

		if a["is_player"]:
			player_body = body
			player_head = Node3D.new()
			player_head.position = Vector3(0, 0.65, 0)
			body.add_child(player_head)

			player_cam = Camera3D.new()
			player_cam.current = true
			player_head.add_child(player_cam)

			gun_pivot = Node3D.new()
			gun_pivot.position = Vector3(0.17, -0.14, -0.40)
			player_cam.add_child(gun_pivot)
			scope_level = 0
			apply_scope_state()
			update_gun_visual(a)

			if not OS.has_feature("mobile"):
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			build_character_model(body, str(a["team"]))

		world_root.add_child(body)
		a["node"] = body
		if not a["is_player"]:
			update_bot_weapon_mesh(a)
		a["last_pos"] = body.position

	bomb_carrier = c4_holder
	var mtitle: String = str(MAPS[current_map]["title"])
	if player_team == "T":
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · У тебя C4!" % [mtitle, round_num, team_size, team_size]
	else:
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · Защищай A и B!" % [mtitle, round_num, team_size, team_size]

func bot_auto_buy(a: Dictionary) -> void:
	if int(a["money"]) >= 3000 and a["weapons"]["primary"] == null:
		var wid: String = "ak47" if a["team"] == "T" else "m4a1s"
		a["money"] = int(a["money"]) - int(WEAPONS[wid]["price"])
		a["weapons"]["primary"] = {"id": wid, "mag": WEAPONS[wid]["mag"], "res": WEAPONS[wid]["res"]}
		a["slot"] = "primary"
	elif int(a["money"]) >= 1400 and a["weapons"]["primary"] == null:
		a["money"] = int(a["money"]) - int(WEAPONS["mp9"]["price"])
		a["weapons"]["primary"] = {"id": "mp9", "mag": WEAPONS["mp9"]["mag"], "res": WEAPONS["mp9"]["res"]}
		a["slot"] = "primary"
	if int(a["grenades"]["he"]) == 0 and int(a["money"]) >= 300:
		a["money"] = int(a["money"]) - 300
		a["grenades"]["he"] = 1

func get_player() -> Dictionary:
	for a in actors:
		if a["is_player"]:
			return a
	return {}

func get_active_weapon(a: Dictionary) -> Dictionary:
	if a["slot"] == "primary" and a["weapons"]["primary"] != null:
		return a["weapons"]["primary"]
	if a["slot"] == "pistol":
		return a["weapons"]["pistol"]
	return a["weapons"]["knife"]

func toggle_scope() -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return
	var wid: String = str(get_active_weapon(p)["id"])
	if wid == "awp" or wid == "ssg08":
		scope_level = (scope_level + 1) % 3
	elif wid == "aug":
		scope_level = (scope_level + 1) % 2
	else:
		scope_level = 0
	apply_scope_state()
	play_tone(920.0, 0.03, 0.12, 0.0, true)

func apply_scope_state() -> void:
	if player_cam == null:
		return
	var p: Dictionary = get_player()
	var wid: String = str(get_active_weapon(p)["id"]) if not p.is_empty() else ""
	if scope_level == 0 or not (wid in ["awp", "ssg08", "aug"]):
		scope_level = 0
		player_cam.fov = 75.0
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	elif wid == "aug":
		player_cam.fov = 45.0
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	else:
		player_cam.fov = 26.0 if scope_level == 1 else 13.0
		if scope_overlay != null: scope_overlay.visible = true
		if gun_pivot != null: gun_pivot.visible = false
		if crosshair_root != null: crosshair_root.visible = false

func update_gun_visual(a: Dictionary) -> void:
	var wid: String = get_active_weapon(a)["id"]
	build_weapon_model(wid)

func is_player_in_spawn(p: Dictionary) -> bool:
	if p.is_empty() or not p["alive"]:
		return false
	var body: CharacterBody3D = p["node"]
	var p2: Vector2 = to_2d(body.global_position)
	var sz: Rect2 = MAPS[current_map]["spawns"][p["team"]]
	return sz.has_point(p2)

func can_player_buy(p: Dictionary) -> bool:
	if game_mode == "train":
		return true
	return buy_timer > 0.0 and is_player_in_spawn(p)

func _input(event: InputEvent) -> void:
	if phase == "MENU" or buy_panel.visible or edit_hud_mode:
		return
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var sens: float = 0.0025 * look_sensitivity
		player_body.rotate_y(-event.relative.x * sens)
		player_head.rotate_x(-event.relative.y * sens)
		player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventScreenTouch:
		var vrect := get_viewport().get_visible_rect().size
		var half_w: float = vrect.x * 0.42
		if event.pressed:
			if event.position.x < half_w and event.position.y < vrect.y - 135.0 and joy_touch_id == -1:
				joy_touch_id = event.index
				joy_start = event.position
				joy_vec = Vector2.ZERO
				joy_bg.position = event.position - Vector2(55, 55)
				joy_bg.visible = true
			elif event.position.x >= half_w and event.position.x < vrect.x - 245.0 and event.position.y < vrect.y - 135.0 and look_touch_id == -1:
				look_touch_id = event.index
		else:
			if event.index == joy_touch_id:
				joy_touch_id = -1
				joy_vec = Vector2.ZERO
				joy_bg.visible = false
			elif event.index == look_touch_id:
				look_touch_id = -1

	if event is InputEventScreenDrag:
		if event.index == joy_touch_id:
			var d: Vector2 = event.position - joy_start
			if d.length() > 45.0:
				d = d.normalized() * 45.0
			joy_vec = d / 45.0
			joy_knob.position = Vector2(33, 33) + d
		elif event.index == look_touch_id:
			var sens: float = 0.005 * look_sensitivity
			player_body.rotate_y(-event.relative.x * sens)
			player_head.rotate_x(-event.relative.y * sens)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		toggle_scope()

	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_R:
			start_reload(p)
		elif event.keycode == KEY_F:
			inspect_timer = 1.65
		elif event.keycode == KEY_G:
			throw_specific_grenade(p, "he")
		elif event.keycode == KEY_B:
			open_buy_menu()
		elif event.keycode == KEY_SPACE:
			jump_queued = true
		elif event.keycode == KEY_C or event.keycode == KEY_CTRL:
			is_crouching = not is_crouching
		elif event.keycode == KEY_1 and p["weapons"]["primary"] != null:
			p["slot"] = "primary"
			update_gun_visual(p)
		elif event.keycode == KEY_2:
			p["slot"] = "pistol"
			update_gun_visual(p)
		elif event.keycode == KEY_3:
			p["slot"] = "knife"
			update_gun_visual(p)
		elif event.keycode == KEY_ESCAPE:
			show_menu()

func _physics_process(delta: float) -> void:
	if phase == "MENU":
		if menu_cam != null:
			menu_cam_angle += delta * 0.12
			menu_cam.position = Vector3(sin(menu_cam_angle) * 32.0, 20.0, cos(menu_cam_angle) * 32.0)
			menu_cam.look_at(Vector3(0, 2.0, 0), Vector3.UP)
		return
	if phase == "MATCH_END" or edit_hud_mode:
		return

	if bot_sfx_cd > 0.0:
		bot_sfx_cd = maxf(0.0, bot_sfx_cd - delta)
	if flash_alpha > 0.0:
		flash_alpha = maxf(0.0, flash_alpha - delta * 0.5)
		flash_rect.color.a = flash_alpha
	if damage_alpha > 0.0:
		damage_alpha = maxf(0.0, damage_alpha - delta * 1.4)
		damage_rect.color.a = damage_alpha

	if muzzle_timer > 0.0:
		muzzle_timer -= delta
		if muzzle_timer <= 0.0 and muzzle_flash_mesh != null:
			muzzle_flash_mesh.visible = false

	if gun_pivot != null:
		gun_recoil = lerpf(gun_recoil, 0.0, 12.0 * delta)
		gun_pivot.position.z = -0.40 + gun_recoil
		if plant_anim_mode:
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.04, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.15 + sin(Time.get_ticks_msec() * 0.025) * 0.018, 12.0 * delta)
			gun_pivot.rotation_degrees = Vector3(12.0, -8.0, sin(Time.get_ticks_msec() * 0.03) * 6.0)
		elif inspect_timer > 0.0:
			inspect_timer = maxf(0.0, inspect_timer - delta)
			var prog: float = (1.65 - inspect_timer) / 1.65
			var ip: float = sin(prog * PI)
			var p_cur: Dictionary = get_player()
			var cur_wid: String = str(get_active_weapon(p_cur)["id"]) if not p_cur.is_empty() else ""
			var broot: Node3D = gun_pivot.get_node_or_null("ButterflyRoot")
			if cur_wid == "butterfly" and broot != null:
				# Hands stay steady while the butterfly knife itself flips and twirls in the palm!
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.14, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(6.0 * ip, 8.0 * ip, -8.0 * ip)
				broot.position = Vector3(-0.03, 0.03 + ip * 0.035, -0.04)
				broot.rotation_degrees = Vector3(12.0 + sin(prog * TAU) * 32.0, 22.0 + 360.0 * prog, -26.0 + 720.0 * prog)
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null: bh1.rotation_degrees.x = sin(prog * TAU * 2.0) * 145.0
				if bh2 != null: bh2.rotation_degrees.x = -sin(prog * TAU * 2.0) * 145.0
			elif gun_pivot.get_node_or_null("KnifeSpinRoot") != null:
				var kroot: Node3D = gun_pivot.get_node("KnifeSpinRoot")
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.14, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(6.0 * ip, 8.0 * ip, -6.0 * ip)
				kroot.rotation_degrees = Vector3(8.0 + sin(prog * TAU) * 20.0, 18.0 + 360.0 * prog, -20.0 + 360.0 * prog)
			else:
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 8.0 * delta)
				gun_pivot.rotation_degrees = Vector3(22.0 * ip, 58.0 * ip, -44.0 * ip)
		else:
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.17, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.14, 10.0 * delta)
			gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(Vector3.ZERO, 10.0 * delta)
			var broot: Node3D = gun_pivot.get_node_or_null("ButterflyRoot")
			if broot != null:
				broot.position = broot.position.lerp(Vector3(-0.03, 0.03, -0.04), 12.0 * delta)
				broot.rotation_degrees = broot.rotation_degrees.lerp(Vector3(12.0, 22.0, -26.0), 12.0 * delta)
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null: bh1.rotation_degrees.x = lerpf(bh1.rotation_degrees.x, 0.0, 12.0 * delta)
				if bh2 != null: bh2.rotation_degrees.x = lerpf(bh2.rotation_degrees.x, 0.0, 12.0 * delta)
			var kroot: Node3D = gun_pivot.get_node_or_null("KnifeSpinRoot")
			if kroot != null:
				kroot.rotation_degrees = kroot.rotation_degrees.lerp(Vector3(8.0, 18.0, -20.0), 12.0 * delta)

	if buy_timer > 0.0 and (phase == "BUY" or phase == "LIVE"):
		buy_timer = maxf(0.0, buy_timer - delta)
		if buy_timer <= 0.0 and buy_panel.visible:
			close_buy_menu()

	if phase == "BUY":
		freeze_timer -= delta
		if freeze_timer <= 0.0:
			phase = "LIVE"
			lbl_banner.text = "РАУНД НАЧАЛСЯ!"
	elif phase == "LIVE":
		if bomb_state != "PLANTED" and game_mode != "train":
			round_timer -= delta
			if round_timer <= 0.0:
				end_round("CT", "Время вышло")
		else:
			bomb_timer -= delta
			bomb_beep_acc += delta
			var beep_int := maxf(0.18, bomb_timer / 36.0)
			if bomb_led_mesh != null:
				bomb_led_mesh.visible = bomb_beep_acc < (beep_int * 0.35)
			if bomb_beep_acc >= beep_int:
				bomb_beep_acc = 0.0
				play_tone(2400.0 if bomb_timer < 10.0 else 1800.0, 0.08, 0.18, 0.0, true)
			if bomb_timer <= 0.0:
				bomb_state = "EXPLODED"
				bomb_mesh.visible = false
				play_noise_burst(0.65, 0.5, 65.0)
				for a in actors:
					if a["alive"]:
						var body_a: CharacterBody3D = a["node"]
						if body_a.global_position.distance_to(bomb_pos) < 18.0:
							apply_damage(a, 200, {})
				end_round("T", "Бомба взорвалась")
	elif phase == "ROUND_END":
		round_end_timer -= delta
		if round_end_timer <= 0.0:
			if score_t >= WIN_ROUNDS or score_ct >= WIN_ROUNDS:
				phase = "MATCH_END"
				lbl_banner.text = "ПОБЕДА %s! (%d : %d)" % ["T" if score_t >= WIN_ROUNDS else "CT", score_t, score_ct]
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				round_num += 1
				start_round()

	for a in actors:
		if not a["alive"]:
			continue
		if float(a["fire_cd"]) > 0.0:
			a["fire_cd"] = float(a["fire_cd"]) - delta
		if float(a["blind_timer"]) > 0.0:
			a["blind_timer"] = float(a["blind_timer"]) - delta
		if float(a["reload_timer"]) > 0.0:
			a["reload_timer"] = float(a["reload_timer"]) - delta
			if float(a["reload_timer"]) <= 0.0:
				var ws: Dictionary = get_active_weapon(a)
				var wd: Dictionary = WEAPONS[ws["id"]]
				var take: int = mini(int(wd["mag"]) - int(ws["mag"]), int(ws["res"]))
				ws["mag"] = int(ws["mag"]) + take
				ws["res"] = int(ws["res"]) - take

		if a["is_player"]:
			update_player(a, delta)
		else:
			update_bot(a, delta)

	update_death_spectate(delta)
	update_grenades(delta)
	update_hud()

func update_death_spectate(delta: float) -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or p["alive"]:
		return
	if death_timer > 0.0:
		death_timer = maxf(0.0, death_timer - delta)
		if player_head != null:
			player_head.position.y = lerpf(player_head.position.y, -0.55, 6.0 * delta)
		if player_cam != null:
			player_cam.rotation_degrees.z = lerpf(player_cam.rotation_degrees.z, 34.0, 6.0 * delta)
		death_fade_alpha = lerpf(death_fade_alpha, 0.96, 3.5 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
	else:
		death_fade_alpha = lerpf(death_fade_alpha, 0.0, 6.0 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
		var mate: Dictionary = {}
		for a in actors:
			if a["alive"] and a["team"] == player_team and not a["is_player"]:
				if str(a["id"]) == spectate_id or mate.is_empty():
					mate = a
		if not mate.is_empty() and spectate_cam != null:
			spectate_id = str(mate["id"])
			var mbody: CharacterBody3D = mate["node"]
			var fwd: Vector3 = -mbody.global_transform.basis.z
			spectate_cam.global_position = mbody.global_position + Vector3(0, 0.62, 0) + fwd * 0.25
			spectate_cam.look_at(spectate_cam.global_position + fwd * 10.0, Vector3.UP)
			spectate_cam.current = true
			lbl_banner.text = "НАБЛЮДЕНИЕ: %s  (HP %d)" % [spectate_id, int(mate["hp"])]

func update_player(p: Dictionary, delta: float) -> void:
	var body: CharacterBody3D = p["node"]
	var move_2d: Vector2 = joy_vec
	if move_2d.length() < 0.05:
		if Input.is_key_pressed(KEY_W): move_2d.y -= 1.0
		if Input.is_key_pressed(KEY_S): move_2d.y += 1.0
		if Input.is_key_pressed(KEY_A): move_2d.x -= 1.0
		if Input.is_key_pressed(KEY_D): move_2d.x += 1.0

	var target_cam_y := 0.15 if is_crouching else 0.65
	player_head.position.y = lerpf(player_head.position.y, target_cam_y, 12.0 * delta)

	var wd: Dictionary = WEAPONS[get_active_weapon(p)["id"]]
	var base_spd: float = float(wd["speed"]) * (0.55 if is_crouching else 1.0)
	var dir: Vector3 = (body.transform.basis * Vector3(move_2d.x, 0, move_2d.y)).normalized()
	if body.is_on_floor():
		bhop_grace = maxf(0.0, bhop_grace - delta)
		if bhop_grace <= 0.0:
			bhop_speed = lerpf(bhop_speed, base_spd, 14.0 * delta)
	var spd: float = maxf(base_spd, bhop_speed)
	body.velocity.x = dir.x * spd
	body.velocity.z = dir.z * spd
	var want_hop: bool = jump_queued or (game_mode == "train" and Input.is_key_pressed(KEY_SPACE))
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta
		bhop_grace = 0.16
	elif want_hop:
		body.velocity.y = 5.6
		is_crouching = false
		if dir.length() > 0.1:
			bhop_speed = minf(10.8, maxf(base_spd, bhop_speed) + 0.85)
	jump_queued = false
	body.move_and_slide()

	if body.is_on_floor() and Vector2(body.velocity.x, body.velocity.z).length() > 0.8:
		step_timer -= delta
		if step_timer <= 0.0:
			play_footstep(is_crouching)
			step_timer = 0.52 if is_crouching else 0.34
	else:
		step_timer = 0.05

	if buy_panel.visible and not can_player_buy(p):
		close_buy_menu()

	var pc_fire: bool = (not OS.has_feature("mobile")) and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	var want_fire: bool = (fire_held or pc_fire) and not buy_panel.visible
	if want_fire and phase == "LIVE":
		fire_weapon(p, player_cam.global_position, -player_cam.global_transform.basis.z)

	var p2: Vector2 = to_2d(body.global_position)
	var sites: Dictionary = MAPS[current_map]["sites"]
	var site: String = ""
	for k in sites.keys():
		var rect: Rect2 = sites[k]
		if rect.has_point(p2):
			site = str(k)

	var can_plant: bool = (phase == "LIVE" and p["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == p and site != "")
	var can_defuse: bool = (phase == "LIVE" and p["team"] == "CT" and bomb_state == "PLANTED" and body.global_position.distance_to(bomb_pos) < 3.2)
	btn_plant.visible = can_plant
	btn_defuse.visible = can_defuse

	if (plant_held or Input.is_key_pressed(KEY_E)) and can_plant:
		if not plant_anim_mode:
			plant_anim_mode = true
			plant_beep_acc = 0.0
			build_c4_hand_model()
		plant_beep_acc += delta
		if plant_beep_acc >= 0.35:
			plant_beep_acc = 0.0
			play_tone(1500.0 + randf_range(-120.0, 180.0), 0.04, 0.14, 0.0, true)
		action_progress += delta / 2.6
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			plant_anim_mode = false
			update_gun_visual(p)
			plant_bomb(body.global_position, site, p)
	elif (defuse_held or Input.is_key_pressed(KEY_E)) and can_defuse:
		action_progress += delta / 3.0
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			bomb_state = "DEFUSED"
			bomb_mesh.visible = false
			prog_bar.visible = false
			play_tone(1200.0, 0.25, 0.2, 1600.0, true)
			end_round("CT", "Бомба обезврежена")
	else:
		if plant_anim_mode:
			plant_anim_mode = false
			update_gun_visual(p)
		action_progress = 0.0
		prog_bar.visible = false

func plant_bomb(pos: Vector3, site: String, planter: Dictionary) -> void:
	bomb_state = "PLANTED"
	bomb_pos = Vector3(pos.x, 0.1, pos.z)
	bomb_site = site
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.position = bomb_pos
	bomb_mesh.visible = true
	planter["money"] = mini(16000, int(planter["money"]) + 300)
	prog_bar.visible = false
	play_tone(2200.0, 0.15, 0.25, 0.0, true)
	lbl_banner.text = "БОМБА УСТАНОВЛЕНА НА ТОЧКЕ %s!" % site

func nearest_wp_idx(pos2: Vector2, wps: Array) -> int:
	var best_i: int = 0
	var best_d: float = 999999.0
	for i in range(wps.size()):
		var d: float = pos2.distance_to(wps[i])
		if d < best_d:
			best_d = d
			best_i = i
	return best_i

func compute_wp_path(start_idx: int, goal_idx: int, graph: Dictionary) -> Array:
	if start_idx == goal_idx:
		return [goal_idx]
	var queue: Array = [start_idx]
	var parent: Dictionary = {start_idx: -1}
	while not queue.is_empty():
		var cur: int = int(queue.pop_front())
		if cur == goal_idx:
			break
		for nxt in graph[cur]:
			if not parent.has(nxt):
				parent[nxt] = cur
				queue.append(nxt)
	if not parent.has(goal_idx):
		return [goal_idx]
	var path: Array = []
	var step: int = goal_idx
	while step != -1:
		path.push_front(step)
		step = int(parent[step])
	return path

func animate_bot_limbs(body: CharacterBody3D, bot: Dictionary, speed: float, delta: float) -> void:
	var leg_l: Node3D = body.get_node_or_null("LegL")
	var leg_r: Node3D = body.get_node_or_null("LegR")
	var arm_l: Node3D = body.get_node_or_null("ArmL")
	var arm_r: Node3D = body.get_node_or_null("ArmR")
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	if speed > 0.4:
		bot["anim_t"] = float(bot["anim_t"]) + delta * (speed * 2.3)
		var sw: float = sin(float(bot["anim_t"])) * 0.58
		var bob: float = abs(cos(float(bot["anim_t"]))) * 0.04
		if leg_l != null: leg_l.rotation.x = sw
		if leg_r != null: leg_r.rotation.x = -sw
		if arm_l != null: arm_l.rotation.x = -sw * 0.35
		if arm_r != null: arm_r.rotation.x = sw * 0.20
		if wh != null: wh.position.y = 0.18 + bob
	else:
		if leg_l != null: leg_l.rotation.x = lerpf(leg_l.rotation.x, 0.0, 10.0 * delta)
		if leg_r != null: leg_r.rotation.x = lerpf(leg_r.rotation.x, 0.0, 10.0 * delta)
		if arm_l != null: arm_l.rotation.x = lerpf(arm_l.rotation.x, 0.0, 10.0 * delta)
		if arm_r != null: arm_r.rotation.x = lerpf(arm_r.rotation.x, 0.0, 10.0 * delta)
		if wh != null: wh.position.y = lerpf(wh.position.y, 0.18, 10.0 * delta)

func update_bot(bot: Dictionary, delta: float) -> void:
	if phase != "LIVE":
		return
	var body: CharacterBody3D = bot["node"]
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta

	if float(bot["blind_timer"]) > 0.0:
		body.rotate_y(3.5 * delta)
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		body.move_and_slide()
		return

	var sep := Vector3.ZERO
	for other in actors:
		if other == bot or not other["alive"]:
			continue
		var obody: CharacterBody3D = other["node"]
		var diff: Vector3 = body.global_position - obody.global_position
		diff.y = 0.0
		var dist: float = diff.length()
		if dist > 0.01 and dist < 2.1:
			sep += diff.normalized() * (2.1 - dist) * 2.4

	var react_mult: float = 1.35 if difficulty == "easy" else (0.65 if difficulty == "hard" else 0.95)
	var target: Dictionary = {}
	var best_d: float = 36.0
	for other in actors:
		if not other["alive"] or other["team"] == bot["team"]:
			continue
		var obody: CharacterBody3D = other["node"]
		var d: float = body.global_position.distance_to(obody.global_position)
		if d < best_d and has_los(body.global_position + Vector3(0, 1.30, 0), obody.global_position + Vector3(0, 1.30, 0), body):
			best_d = d
			target = other

	if not target.is_empty():
		var tbody: CharacterBody3D = target["node"]
		var tpos: Vector3 = tbody.global_position
		var to_enemy: Vector3 = tpos - body.global_position
		to_enemy.y = 0.0
		if to_enemy.length() > 0.05:
			var target_yaw: float = atan2(-to_enemy.x, -to_enemy.z)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, 14.0 * delta)
		if float(bot["fire_cd"]) <= 0.0:
			var aim_dir: Vector3 = (tpos + Vector3(0, 1.15, 0) - (body.global_position + Vector3(0, 1.25, 0))).normalized()
			fire_weapon(bot, body.global_position + Vector3(0, 1.25, 0), aim_dir)
			bot["fire_cd"] = maxf(float(bot["fire_cd"]), 0.22 * react_mult)

		bot["strafe_timer"] = float(bot["strafe_timer"]) - delta
		if float(bot["strafe_timer"]) <= 0.0:
			bot["strafe_dir"] = -1.0 if randf() < 0.5 else 1.0
			bot["strafe_timer"] = randf_range(0.7, 1.4)
		var dir_e: Vector3 = to_enemy.normalized()
		var side: Vector3 = dir_e.cross(Vector3.UP) * float(bot["strafe_dir"])
		# Hold tactical distance instead of charging into a single pile
		var fwd_push: float = 0.3 if best_d > 14.0 else (-0.45 if best_d < 6.0 else 0.0)
		var move_v: Vector3 = (side * 0.65 + dir_e * fwd_push).normalized() * 3.1 + sep
		body.velocity.x = move_v.x
		body.velocity.z = move_v.z
		body.move_and_slide()
		animate_bot_limbs(body, bot, Vector2(move_v.x, move_v.z).length(), delta)
		return

	var mdata: Dictionary = MAPS[current_map]
	var wps: Array = mdata["waypoints"]
	var graph: Dictionary = mdata["graph"]
	var lanes: Dictionary = mdata["lanes"]
	var sites: Dictionary = mdata["sites"]

	var b2: Vector2 = to_2d(body.global_position)
	var g_idx: int = int(lanes[bot["lane"]])
	var goal_key: String = str(bot["lane"])
	var goal_2d: Vector2 = wps[g_idx]

	if bomb_state == "PLANTED":
		goal_2d = to_2d(bomb_pos)
		g_idx = nearest_wp_idx(goal_2d, wps)
		goal_key = "PLANTED"
		if bot["team"] == "CT" and body.global_position.distance_to(bomb_pos) < 2.6:
			bomb_state = "DEFUSED"
			bomb_mesh.visible = false
			end_round("CT", "Бот обезвредил C4")
			return
	elif bot["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == bot:
		var t_site_rect: Rect2 = sites[bot["target_site"]]
		goal_2d = t_site_rect.position + t_site_rect.size * 0.5
		g_idx = nearest_wp_idx(goal_2d, wps)
		goal_key = "CARRIER_" + str(bot["target_site"])
		if t_site_rect.has_point(b2):
			plant_bomb(body.global_position, str(bot["target_site"]), bot)
			return

	var wp_path: Array = bot["wp_path"]
	if str(bot["wp_goal_key"]) != goal_key or wp_path.is_empty():
		var s_idx: int = nearest_wp_idx(b2, wps)
		bot["wp_path"] = compute_wp_path(s_idx, g_idx, graph)
		bot["wp_step"] = 0
		bot["wp_goal_key"] = goal_key
		wp_path = bot["wp_path"]

	var step_i: int = int(bot["wp_step"])
	var nav_2d: Vector2 = goal_2d
	if step_i < wp_path.size():
		var wp_idx: int = int(wp_path[step_i])
		nav_2d = wps[wp_idx] + bot["wp_offset"]
		if b2.distance_to(nav_2d) < 55.0:
			bot["wp_step"] = step_i + 1

	var dir3: Vector3 = to_3d(nav_2d, body.global_position.y) - body.global_position
	dir3.y = 0.0
	if dir3.length() > 0.65:
		dir3 = (dir3.normalized() * 4.8 + sep)
		var move_dir: Vector3 = Vector3(dir3.x, 0, dir3.z)
		if move_dir.length() > 0.1:
			var target_yaw: float = atan2(-move_dir.x, -move_dir.z)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, 8.0 * delta)
		body.velocity.x = dir3.x
		body.velocity.z = dir3.z
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		if float(bot["stuck_timer"]) > 1.2:
			var moved: float = body.global_position.distance_to(bot["last_pos"])
			bot["last_pos"] = body.global_position
			bot["stuck_timer"] = 0.0
			if moved < 0.4:
				bot["wp_step"] = mini(wp_path.size() - 1, int(bot["wp_step"]) + 1)
	else:
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		# Hold angle / ambush for 3.5s before rotating to another site
		if float(bot["stuck_timer"]) > 3.5:
			bot["stuck_timer"] = 0.0
			var next_lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN"]
			bot["lane"] = next_lanes[randi() % next_lanes.size()]
			bot["wp_goal_key"] = "" 
	body.move_and_slide()
	animate_bot_limbs(body, bot, Vector2(body.velocity.x, body.velocity.z).length(), delta)

func has_los(from: Vector3, to: Vector3, exclude_body: Node = null) -> bool:
	var q := PhysicsRayQueryParameters3D.create(from, to)
	q.collision_mask = 1
	if exclude_body != null:
		q.exclude = [exclude_body]
	var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
	return res.is_empty()

func fire_weapon(a: Dictionary, origin: Vector3, dir: Vector3) -> void:
	if float(a["fire_cd"]) > 0.0 or float(a["reload_timer"]) > 0.0:
		return
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if WEAPONS[ws["id"]]["slot"] != "knife" and int(ws["mag"]) <= 0:
		start_reload(a)
		return

	if WEAPONS[ws["id"]]["slot"] != "knife":
		ws["mag"] = int(ws["mag"]) - 1
	a["fire_cd"] = float(wd["rate"])

	if a["is_player"]:
		sfx_shoot(str(ws["id"]))
		gun_recoil = 0.06
		if muzzle_flash_mesh != null and WEAPONS[ws["id"]]["slot"] != "knife":
			muzzle_flash_mesh.visible = true
			muzzle_timer = 0.05
	else:
		var p: Dictionary = get_player()
		if not p.is_empty() and p["node"] != null and bot_sfx_cd <= 0.0:
			var d: float = p["node"].global_position.distance_to(a["node"].global_position)
			if d < 28.0:
				var atten: float = pow(clampf(1.0 - d / 28.0, 0.05, 1.0), 1.6) * 0.72
				sfx_shoot(str(ws["id"]), atten)
				bot_sfx_cd = 0.085

	var pellets: int = int(wd["pellets"])
	var sp: float = float(wd["spread"]) * (0.6 if (a["is_player"] and is_crouching) else 1.0)
	for _i in pellets:
		var spread_dir: Vector3 = (dir + Vector3(randf_range(-sp, sp), randf_range(-sp, sp), randf_range(-sp, sp))).normalized()
		var q := PhysicsRayQueryParameters3D.create(origin, origin + spread_dir * float(wd["range"]))
		q.collision_mask = 1 | 2
		q.exclude = [a["node"]]
		var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
		if not res.is_empty():
			var hit_node = res["collider"]
			for other in actors:
				if other["alive"] and other["node"] == hit_node and other["team"] != a["team"]:
					apply_damage(other, int(wd["dmg"]), a)
					break

func start_reload(a: Dictionary) -> void:
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if int(wd["mag"]) == 0 or int(ws["mag"]) >= int(wd["mag"]) or int(ws["res"]) <= 0:
		return
	a["reload_timer"] = float(wd["reload"])
	if a["is_player"]:
		play_tone(420.0, 0.08, 0.14, 280.0, true)

func apply_damage(victim: Dictionary, dmg: int, attacker: Dictionary) -> void:
	victim["hp"] = int(victim["hp"]) - dmg
	if victim["is_player"] and int(victim["hp"]) > 0:
		damage_alpha = 0.42
		play_noise_burst(0.075, 0.28, 105.0)
		play_tone(190.0, 0.055, 0.18, 95.0, true)
	if not attacker.is_empty() and attacker["is_player"]:
		play_tone(1100.0, 0.04, 0.18, 600.0, true)
	if int(victim["hp"]) <= 0:
		victim["hp"] = 0
		victim["alive"] = false
		if victim["is_player"]:
			damage_alpha = 0.65
			death_timer = 1.6
			fire_held = false
			inspect_timer = 0.0
			scope_level = 0
			apply_scope_state()
			if gun_pivot != null: gun_pivot.visible = false
			play_noise_burst(0.24, 0.38, 70.0)
			play_tone(310.0, 0.36, 0.25, 105.0, true)
			lbl_banner.text = "ВЫ ПОГИБЛИ!"
		var vnode: CharacterBody3D = victim["node"]
		if not victim["is_player"]:
			vnode.visible = false
			vnode.process_mode = Node.PROCESS_MODE_DISABLED
		if not attacker.is_empty() and attacker["team"] != victim["team"]:
			attacker["money"] = mini(16000, int(attacker["money"]) + 300)
		check_elimination()

func check_elimination() -> void:
	if phase != "LIVE" or game_mode == "train":
		return
	var t_alive: bool = actors.any(func(a): return a["team"] == "T" and a["alive"])
	var ct_alive: bool = actors.any(func(a): return a["team"] == "CT" and a["alive"])
	if not ct_alive:
		end_round("T", "Все CT уничтожены")
	elif not t_alive and bomb_state != "PLANTED":
		end_round("CT", "Все T уничтожены")

func end_round(winner: String, reason: String) -> void:
	if phase == "ROUND_END" or phase == "MATCH_END":
		return
	phase = "ROUND_END"
	round_end_timer = 2.0
	if winner == "T":
		score_t += 1
	else:
		score_ct += 1
	for a in actors:
		a["money"] = mini(16000, int(a["money"]) + (3250 if a["team"] == winner else 1900))
		if not a["alive"]:
			a["weapons"]["primary"] = null
			a["grenades"] = {"he": 0, "flash": 0, "smoke": 0, "molly": 0}
	play_tone(523.0 if winner == player_team else 220.0, 0.25, 0.2, 784.0 if winner == player_team else 140.0, true)
	lbl_banner.text = "%s ПОБЕДИЛИ · %s" % ["ТЕРРОРИСТЫ" if winner == "T" else "СПЕЦНАЗ", reason]

func throw_specific_grenade(a: Dictionary, gid: String) -> void:
	if phase != "LIVE" or int(a["grenades"].get(gid, 0)) <= 0:
		return
	a["grenades"][gid] = int(a["grenades"][gid]) - 1
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.16
	sm.height = 0.32
	mi.mesh = sm
	mi.material_override = make_mat(GRENADES[gid]["color"])
	var body_a: CharacterBody3D = a["node"]
	var start_pos: Vector3 = player_cam.global_position if a["is_player"] else body_a.global_position + Vector3(0, 1.4, 0)
	var fwd: Vector3 = -player_cam.global_transform.basis.z if a["is_player"] else -body_a.global_transform.basis.z
	mi.position = start_pos + fwd * 0.8
	world_root.add_child(mi)
	if a["is_player"]:
		play_tone(500.0, 0.06, 0.14, 720.0, true)
	grenades_active.append({"id": gid, "node": mi, "vel": fwd * 18.0 + Vector3.UP * 4.5, "fuse": 1.35, "owner": a})

func update_grenades(delta: float) -> void:
	for i in range(grenades_active.size() - 1, -1, -1):
		var g: Dictionary = grenades_active[i]
		var gnode: MeshInstance3D = g["node"]
		var vel: Vector3 = g["vel"]
		vel.y -= 12.0 * delta
		gnode.position += vel * delta
		if gnode.position.y < 0.2:
			gnode.position.y = 0.2
			vel.y *= -0.4
			vel.x *= 0.6
			vel.z *= 0.6
		g["vel"] = vel
		g["fuse"] = float(g["fuse"]) - delta
		if float(g["fuse"]) <= 0.0:
			detonate_grenade(g)
			gnode.queue_free()
			grenades_active.remove_at(i)

	for i in range(smokes_active.size() - 1, -1, -1):
		smokes_active[i]["timer"] = float(smokes_active[i]["timer"]) - delta
		if float(smokes_active[i]["timer"]) <= 0.0:
			smokes_active[i]["node"].queue_free()
			smokes_active.remove_at(i)

	for i in range(fires_active.size() - 1, -1, -1):
		var fz: Dictionary = fires_active[i]
		fz["timer"] = float(fz["timer"]) - delta
		fz["tick"] = float(fz["tick"]) + delta
		if float(fz["tick"]) >= 0.35:
			fz["tick"] = 0.0
			var fpos: Vector3 = fz["pos"]
			for a in actors:
				if a["alive"] and a["node"].global_position.distance_to(fpos) < 3.4:
					apply_damage(a, 12, fz["owner"])
		if float(fz["timer"]) <= 0.0:
			fz["node"].queue_free()
			fires_active.remove_at(i)

func detonate_grenade(g: Dictionary) -> void:
	var gnode: MeshInstance3D = g["node"]
	var pos: Vector3 = gnode.position
	if g["id"] == "he":
		play_noise_burst(0.45, 0.4, 85.0)
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				var d: float = body_a.global_position.distance_to(pos)
				if d < 7.0:
					apply_damage(a, int(85.0 * (1.0 - d / 7.0)), g["owner"])
	elif g["id"] == "flash":
		play_tone(1900.0, 0.22, 0.2, 1200.0, true)
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				if body_a.global_position.distance_to(pos) < 16.0:
					a["blind_timer"] = 2.8
					if a["is_player"]:
						flash_alpha = 0.92
	elif g["id"] == "smoke":
		play_noise_burst(0.3, 0.15, 320.0)
		var sm := MeshInstance3D.new()
		var sph := SphereMesh.new()
		sph.radius = 4.2
		sph.height = 4.5
		sm.mesh = sph
		sm.material_override = make_mat(Color(0.75, 0.78, 0.82, 0.75), 0.75)
		sm.position = pos + Vector3(0, 1.5, 0)
		world_root.add_child(sm)
		smokes_active.append({"node": sm, "timer": 11.0})
	elif g["id"] == "molly":
		play_noise_burst(0.35, 0.25, 220.0)
		var fm := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 3.2
		cyl.bottom_radius = 3.4
		cyl.height = 0.18
		fm.mesh = cyl
		var fmat := make_mat(Color(0.98, 0.42, 0.08, 0.78), 0.78)
		fmat.emission_enabled = true
		fmat.emission = Color(1.0, 0.35, 0.05)
		fmat.emission_energy_multiplier = 2.0
		fm.material_override = fmat
		fm.position = Vector3(pos.x, 0.09, pos.z)
		world_root.add_child(fm)
		fires_active.append({"node": fm, "pos": fm.position, "timer": 7.0, "tick": 0.0, "owner": g["owner"]})

func open_buy_menu() -> void:
	var p: Dictionary = get_player()
	if p.is_empty():
		return
	if not can_player_buy(p):
		lbl_banner.text = "Магазин работает только на спавне в первые 40с!"
		return
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	buy_money_lbl.text = "Магазин (%dс) · $%d" % [int(ceil(buy_timer)), int(p["money"])]
	for c in buy_grid.get_children():
		c.queue_free()

	var shop_list := ["p250", "deagle", "mac10", "mp9", "xm1014", "galil", "famas", "ak47", "m4a1s", "aug", "ssg08", "awp"]
	for wid in shop_list:
		var w: Dictionary = WEAPONS[wid]
		var b := Button.new()
		b.text = "%s ($%d)" % [w["name"], w["price"]]
		b.custom_minimum_size = Vector2(205, 42)
		b.disabled = int(p["money"]) < int(w["price"])
		var id_copy: String = wid
		b.pressed.connect(func():
			p["money"] = int(p["money"]) - int(WEAPONS[id_copy]["price"])
			var slot: String = str(WEAPONS[id_copy]["slot"])
			p["weapons"][slot] = {"id": id_copy, "mag": WEAPONS[id_copy]["mag"], "res": WEAPONS[id_copy]["res"]}
			p["slot"] = slot
			update_gun_visual(p)
			play_tone(640.0, 0.06, 0.15, 0.0, true)
			open_buy_menu()
		)
		buy_grid.add_child(b)

	for gid in ["he", "flash", "smoke", "molly"]:
		var gd: Dictionary = GRENADES[gid]
		var gb := Button.new()
		gb.text = "%s ($%d)" % [gd["name"], gd["price"]]
		gb.custom_minimum_size = Vector2(205, 42)
		gb.disabled = int(p["money"]) < int(gd["price"]) or int(p["grenades"][gid]) >= 2
		var g_copy: String = gid
		gb.pressed.connect(func():
			p["money"] = int(p["money"]) - int(GRENADES[g_copy]["price"])
			p["grenades"][g_copy] = int(p["grenades"][g_copy]) + 1
			play_tone(640.0, 0.06, 0.15, 0.0, true)
			open_buy_menu()
		)
		buy_grid.add_child(gb)

	buy_panel.visible = true

func close_buy_menu() -> void:
	buy_panel.visible = false
	if not OS.has_feature("mobile") and phase != "MENU":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func update_hud() -> void:
	lbl_score.text = "T  %d  :  %d  CT" % [score_t, score_ct]
	if bomb_state == "PLANTED":
		lbl_timer.text = "C4: %dс" % int(ceil(bomb_timer))
		lbl_timer.modulate = Color(1, 0.25, 0.25)
	else:
		lbl_timer.modulate = Color(1, 1, 1)
		var sec: int = int(ceil(freeze_timer if phase == "BUY" else round_timer))
		lbl_timer.text = "%d:%02d" % [sec / 60, sec % 60]

	var p: Dictionary = get_player()
	if not p.is_empty():
		var can_buy := can_player_buy(p)
		btn_buy.disabled = not can_buy
		if buy_timer > 0.0:
			lbl_buy_timer.text = ("Покупка: %dс" % int(ceil(buy_timer))) if is_player_in_spawn(p) else ("Вернись на спавн (%dс)" % int(ceil(buy_timer)))
		else:
			lbl_buy_timer.text = "Время закупки вышло"

		var ws: Dictionary = get_active_weapon(p)
		var is_knife: bool = (WEAPONS[ws["id"]]["slot"] == "knife")
		var ammo_txt: String = "НОЖ" if is_knife else ("%d / %d" % [int(ws["mag"]), int(ws["res"])])
		if float(p["reload_timer"]) > 0.0:
			ammo_txt = "ПЕРЕЗАРЯДКА..."
		lbl_vitals.text = "HP %d  |  %s (%s)  |  $%d" % [int(p["hp"]), WEAPONS[ws["id"]]["name"], ammo_txt, int(p["money"])]

		if btn_scope != null:
			btn_scope.visible = (str(ws["id"]) in ["awp", "ssg08", "aug"])
		for gid in nade_buttons.keys():
			var cnt: int = int(p["grenades"].get(gid, 0))
			var gb: Button = nade_buttons[gid]
			gb.text = "%s (%d)" % [GRENADES[gid]["short"], cnt]
			gb.disabled = (cnt <= 0)

		if slot_buttons.has("primary"):
			var pb: Button = slot_buttons["primary"]
			pb.disabled = p["weapons"]["primary"] == null
