#lang sicp

; psi^2 = psi + 1,
; Разделим на psi:
; psi = psi/psi + 1/psi,
; psi = 1 + 1/psi.
; Заменим psi = x:
; x = 1 + 1/x
;                 >.<

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (let ((next (f guess)))
      (if (close-enough? guess next)
          next
          (try next))))
  (try first-guess))

(define (sqrt x)
  (fixed-point (lambda (y) (average y (/ x y)))
               1.0))

(define (average x y)
  (/ (+ x y) 2))

(define (golden-ratio x)
  (fixed-point (lambda (y) (+ 1 (/ 1 y))) 1.0))

(define (square x) (* x x))