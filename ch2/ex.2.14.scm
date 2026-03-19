#lang sicp

(define (make-interval a b) (cons a b))

(define (upper-bound interval)
  (if (> (car interval) (cdr interval))
      (car interval)
      (cdr interval)))

(define (lower-bound interval)
  (if (> (car interval) (cdr interval))
      (cdr interval)
      (car interval)))

(define (sub-interval x y)
  (make-interval (- (upper-bound x) (lower-bound y))
                 (- (lower-bound x) (upper-bound y))))

(define (add-interval x y)
  (make-interval (+ (lower-bound x) (lower-bound y))
                 (+ (upper-bound x) (upper-bound y))))

(define (mul-interval x y)
  (let ((p1 (* (lower-bound x) (lower-bound y)))
        (p2 (* (lower-bound x) (upper-bound y)))
        (p3 (* (upper-bound x) (lower-bound y)))
        (p4 (* (upper-bound x) (lower-bound y))))
    (make-interval (min p1 p2 p3 p4)
                   (max p1 p2 p3 p4))))

(define (div-interval x y)
  (mul-interval x (make-interval (/ 1.0 (upper-bound y))
                                 (/ 1.0 (lower-bound y)))))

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

(define (par1 r1 r2)
  (div-interval (mul-interval r1 r2)
                (add-interval r1 r2)))

(define (par2 r1 r2)
  (let ((one (make-interval 1 1)))
    (div-interval one
                  (add-interval (div-interval one r1)
                                (div-interval one r2)))))

; (define i (make-interval 6.12 6.13))
; (define ii (make-interval 6.10 6.11))

; (div-interval i i)
; (div-interval i ii)
; (div-interval (make-center-percent (center i) (percent i))
;               (make-center-percent (center i) (percent i)))
; (div-interval (make-center-percent (center i) (percent i))
;               (make-center-percent (center ii) (percent ii)))

(define r1 (make-center-percent 100 0.1))
(define r2 (make-center-percent 200 0.1))

(par1 r1 r1)
(abs (- (car (par1 r1 r1))
        (cdr (par1 r1 r1))))
(par1 r1 r2)
(abs (- (car (par1 r1 r2))
        (cdr (par1 r1 r2))))
(newline)
(par2 r1 r1)
(abs (- (car (par2 r1 r1))
        (cdr (par2 r1 r1))))
(par2 r1 r2)
(abs (- (car (par2 r1 r2))
        (cdr (par2 r1 r2))))
(newline)
(div-interval r1 r1) ; Не получится 1.
(div-interval r1 r2)