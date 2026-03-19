#lang sicp

(define zero (lambda (f) (lambda (x) x)))

(define (add-1 n)
  (lambda (ff) (lambda (xx) (ff ((n ff) xx)))))

; (add-1 zero)
; (lambda (ff)
;   (lambda (xx)
;     (ff (((lambda (f) (lambda (x) x)) ff) xx)))) =>
; (ff ((lambda (x) x) xx)) =>
; (ff xx).

(define one (lambda (f) (lambda (x) (f x))))
(define two (lambda (f) (lambda (x) (f (f x)))))
(define three (lambda (f) (lambda (x) (f (f (f x))))))
; По сути, этих вещей должно быть достаточно, чтобы решить
; последнюю часть задачи. Но...
; Решение ниже нашёл в интернете и обнаружил, что это определение
; похоже на (add-1): чеховское ружьё выстрелило.

(define (+ m n)
  (lambda (f) (lambda (x) ((m f) ((n f) x)))))

; Чисто из любопытства: (* m n)?
; Из Википедии: mull = λmn.λfx. m (n f) x.
(define (* m n) ; mull = λmn
  (lambda (f)
    (lambda (x) ; λfx
      ((m (n f)) x)))) ; m (n f) x

((zero inc) 0)
((one inc) 0)
((two inc) 0)
(((+ one two) inc) 0)
(((* three two) inc) 0)
