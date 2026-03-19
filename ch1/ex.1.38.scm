#lang sicp

(define (cont-frac-iter n d k)
  (define (iter i acc)
    (if (= i 0)
        acc
        (iter (- i 1) (/ (n i) (+ (d i) acc)))))
  (iter k 0))

(define (d-i n)
  (if (= (remainder (+ n 1) 3) 0)
      (* 2 (/ (+ n 1) 3))
      1))

(define eulers-number
  (cont-frac-iter (lambda (i) 1.0)
                  d-i
                  14))
      