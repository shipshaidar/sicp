#lang sicp

(define (integral f a b dx)
  (define (add-dx x) (+ x dx))
  (* (sum f (+ a (/ dx 2)) add-dx b)
     dx))

(define (sum term a next b)
  (if (> a b)
      0
      (+ (term a)
         (sum term (next a) next b))))

(define (cube x) (* x x x))

; Сгруппируйте вещи с коэффициентами 2 и 4.
; Переведите формулу на язык Scheme.
(define (integral-simpson f a b n)
  (define h (/ (- b a) n))
  (define h/3 (/ (/ (- b a) n) 3.0))
  (define (y_k k)
    (f (+ a (* k h))))
  (define (next x) (+ x 2))
  
  (* h/3
     (+ (* 4
           (sum y_k 1 next (- n 1)))
        (* 2
           (sum y_k 2 next (- n 2)))
        (y_k 0)
        (y_k n))))


(integral-simpson cube 0 1 100)
(integral-simpson cube 0 1 1000)
(integral cube 0 1 0.01)
(integral cube 0 1 0.001)