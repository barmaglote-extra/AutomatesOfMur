using Measurements, Unitful
92 ± 3

a = 5.0 ± 0.1             # символ ± вводится как \pm и Tab
b = measurement(3.0, 0.2) # то же самое, без спецсимвола

Measurements.value(a)        # 5.0
Measurements.uncertainty(a)  # 0.1

a + b
a * b        # 15.0 ± 1.0
sin(1.0 ± 0.1)   # 0.84 ± 0.054

a - a

L = (2.00 ± 0.01)u"m"
t = (1.50 ± 0.02)u"s"
v = L / t    # 1.333 ± 0.019 m s^-1