@tool
class_name DamageSource
extends Resource

enum DamageType {PAINT_BLUE, PAINT_RED,PAINT_PURPLE, EGIPCIAN_MAGIC, NONE}

const DAMAGE_COLORS: Dictionary[DamageType, Color] = {
	DamageType.PAINT_BLUE: Color(0, 0, 1, 1),
	DamageType.PAINT_RED: Color(1, 0, 0, 1),
	DamageType.EGIPCIAN_MAGIC: Color(0.303, 0.65, 0.0, 1.0),
	DamageType.PAINT_PURPLE: Color(0.7, 0.0, 0.6, 1.0),
	DamageType.NONE: Color(1, 1, 1, 1),
}

@export var damage: float
@export var damage_type: DamageType = DamageType.NONE

static func get_damage_color(type: DamageType) -> Color:
	return DAMAGE_COLORS.get(type, DAMAGE_COLORS[DamageType.NONE])

func get_color() -> Color:
	return get_damage_color(damage_type)

static func get_color_name(type: DamageSource.DamageType) -> String:
	if(type == DamageType.PAINT_BLUE):
		return "Azul"
	elif(type == DamageType.PAINT_RED):
		return "Vermelho"
	elif(type == DamageType.PAINT_PURPLE):
		return "Roxo"
	elif(type == DamageType.EGIPCIAN_MAGIC):
		return "Verde"
	else: return "Nenhum"
