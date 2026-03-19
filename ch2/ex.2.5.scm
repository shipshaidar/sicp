#lang sicp

(define (cons x y)
  (* (expt 2 x) (expt 3 y)))

(define (car z)
  (divide z 2))

(define (cdr z)
  (divide z 3))

(define (divide n d)
  (define (iter x acc)
    (if (= (remainder x d) 0)
        (iter (/ x d) (+ acc 1))
        acc))
  (iter n 0))

(define p (cons 1 2))
(define pp (cons 10 20))
(car p)
(cdr p)
(car pp)
(cdr pp)