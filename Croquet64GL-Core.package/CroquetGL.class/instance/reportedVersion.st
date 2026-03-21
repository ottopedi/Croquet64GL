accessing
reportedVersion
	
	^ (self glGetString: GLVersion) setContentType: ExternalType char; fromCString "eg: '1.5 ATI-1.3.42' " 