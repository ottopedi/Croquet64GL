converting
asVector3
	| wValue |
	wValue := self w.
	wValue = 0.0 ifTrue:[^CroquetVector3 zero].
	^CroquetVector3 x: self x / wValue y: self y / wValue z: self z / wValue