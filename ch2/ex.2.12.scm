#lang sicp

(define (make-interval x y)
  (cons x y))

(define (lower-bound interval)
  (min (car interval) (cdr interval)))

(define (upper-bound interval)
  (max (car interval) (cdr interval)))

(define (width interval)
  (/ (abs (- (upper-bound interval) (lower-bound interval)))
     2))

(define (make-center-width c w)
  (make-interval (- c w) (+ c w)))

(define (center i)
  (/ (+ (lower-bound i) (upper-bound i))
     2))

(define (make-center-percent center precision)
  (make-interval (- center (* precision 0.01))
                 (+ center (* precision 0.01))))

(define (percent interval)
  (* (width interval)
     100.0))

(define i (make-interval 3.35 3.65))
i
(make-center-percent (center i) (percent i))