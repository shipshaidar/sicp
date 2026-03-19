#lang sicp

; Незачем улучшать (mul-rat), если можно можно улучшить (make-rat).
; (mul-rat) не должно волновать, какие рациональные числа она умножает,
; отрицательные или положительные. Пусть этим занимается (make-rat).

(define (mul-rat x y)
  (make-rat (* (numer x) (numer y))
            (* (denom x) (denom y))))

(define (make-rat n d)
  (let ((sign (/ (abs d) d)))
    (cons (* n sign) (* d sign))))

(define (numer rat) (car rat))

(define (denom rat) (cdr rat))

(define (print-rat rat)
  (display (numer rat))
  (display "/")
  (display (denom rat)))