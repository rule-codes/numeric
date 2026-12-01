#if SHADER
    @_extern(wasm, module: "shader", name: "exp")
    @_extern(c, "shader_exp")
    @usableFromInline
    internal func shaderExp(_ x: Float) -> Float

    @_extern(wasm, module: "shader", name: "sin")
    @_extern(c, "shader_sin")
    @usableFromInline
    internal func shaderSin(_ x: Float) -> Float

    @_extern(wasm, module: "shader", name: "cos")
    @_extern(c, "shader_cos")
    @usableFromInline
    internal func shaderCos(_ x: Float) -> Float

    @_extern(wasm, module: "shader", name: "atan2")
    @_extern(c, "shader_atan2")
    @usableFromInline
    internal func shaderAtan2(_ y: Float, _ x: Float) -> Float

    @_extern(wasm, module: "shader", name: "pow")
    @_extern(c, "shader_pow")
    @usableFromInline
    internal func shaderPow(_ x: Float, _ y: Float) -> Float
#endif
