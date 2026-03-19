#lang sicp
; Математическая задача.

; Выразим интервалы с погрешностью так:
; i+di и j+dj.
; (i+di)(j+dj) = ij + idj + jdi + didj,
; Выносим общее за скобки:
; ij + ijidj/ij + ijjdi/ij + ijdidj/ij,
; ij(1 + idj/ij + jdi/ij + didj/ij),
; ij(1 + dj/j + di/i + didj/ij).
; Отбросим последнее слагаемое, так как оно очень мало относительно остальных:
; ij(1 + dj/j + di/i).

; Таким образом, (i + di)(j + dj) ~ ij(1 + dj/j + di/i).