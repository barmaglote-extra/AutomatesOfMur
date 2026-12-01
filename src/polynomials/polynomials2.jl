using Polynomials

p = Polynomial([1, 2, 3])   # 1 + 2x + 3x²
q = Polynomial([0, 1])      # x

p + q       # 1 + 3x + 3x²
p * q       # x + 2x² + 3x³

derivative(p)   # 2 + 6x
integrate(p)    # x + x² + x³