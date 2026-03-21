accessing
addRotationAroundY: anAngle

	| rtrans res |
	rtrans := CroquetMatrix4x4 identity.
	rtrans rotationAroundY: anAngle.
	res := CroquetMatrix4x4 new.
	self privateTransformMatrix: self with: rtrans into: res.
	self replaceFrom: 1 to: 16 with: res startingAt: 1.
