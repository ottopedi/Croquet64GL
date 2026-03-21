GL_ARB_transpose_matrix
glLoadTransposeMatrixf: m
	"This method was automatically generated"
	"^glExt glLoadTransposeMatrixf: m."
	 ^self glLoadMatrixf: m transposed "hack to work around broken ext
methods on unix"