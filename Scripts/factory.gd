class_name Factory

static func create_bullet(scene: PackedScene) -> Bullet:
	return scene.instantiate() as Bullet

static func create_paint_bullet(scene: PackedScene) -> PaintBullet:
	return scene.instantiate() as PaintBullet
