class_name DamageSource
extends Resource

enum DamageType {PAINT_BLUE, PAINT_RED, EGIPCIAN_MAGIC, NONE}

@export var damage: float
@export var damage_type: DamageType = DamageType.NONE
