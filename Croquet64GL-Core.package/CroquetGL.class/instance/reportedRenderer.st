debugging
reportedRenderer
	^(self glGetString: GLRenderer) setContentType: ExternalType char; fromCString