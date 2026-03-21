instance creation
new
	Smalltalk platformName = 'Win32' ifTrue:[^CGLWin32 basicNew initialize].
	Smalltalk platformName = 'unix'
		ifTrue:
			[(Smalltalk windowSystemName = 'Quartz')
				"implicitly big endian"
				ifTrue: [^CGLUnixQuartz basicNew initialize].
				"default to X11 window system"
				Smalltalk isLittleEndian
					ifTrue: [^CGLUnixX11LE basicNew initialize]
					ifFalse: [^CGLUnixX11BE basicNew initialize]].
	Smalltalk platformName = 'Mac OS' ifTrue:[
		Smalltalk osVersion asNumber < 1000 
			ifTrue: [^CGLMacOS9 basicNew initialize]
			ifFalse:[^CGLMacOSX basicNew initialize].
	].
	Smalltalk platformName = 'JS' ifTrue: [^CGLUnixX11LE basicNew initialize].
	^self error:'Cannot identify platform'