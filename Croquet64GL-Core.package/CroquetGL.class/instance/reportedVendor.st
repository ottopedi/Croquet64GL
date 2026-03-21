debugging
reportedVendor
	^(self glGetString: GLVendor) setContentType: ExternalType char; fromCString