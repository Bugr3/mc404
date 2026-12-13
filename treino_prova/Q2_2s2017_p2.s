.text
.globl misterious

misterious:
    slli t0, a1, 1  # t0 = a1 << 1  <=> t0 = 2*a1 (a1 = 1011  -> t0 = 10110)
    add t1, a0, t0
    lh a0, 0(t1)
    ret