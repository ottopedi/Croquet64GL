GL_ARB_transpose_matrix
glMultTransposeMatrixf: m
	"This method was automatically generated"
	"^glExt glMultTransposeMatrixf: m"
	^self glMultMatrixf: m transposed "hack to work around broken ext
methods on unix"