#lang sicp

(define (make-segment start-point end-point)
  (cons start-point end-point))

(define (start-segment segment)
  (car segment))

(define (end-segment segment)
  (cdr segment))

(define (make-point x y)
  (cons x y))

(define (x-point point)
  (car point))

(define (y-point point)
  (cdr point))

(define (ractangle-perimeter ractangle)
  (+ (* 2 (width-ractangle ractangle))
     (* 2 (length-ractangle ractangle))))

(define (ractangle-area ractangle)
  (* (width-ractangle ractangle)
     (length-ractangle ractangle)))

(define (width-ractangle ractangle)
  (x-point (end-segment (car ractangle))))

(define (length-ractangle ractangle)
  (y-point (end-segment (cdr ractangle))))

(define (make-ractangle width length)
  (cons (make-segment (cons 0 0) (cons width 0))
        (make-segment (cons 0 0) (cons 0 length))))

; Другое представление.
; Имена селекторов будут теми же, чтобы процедуры могли работать и с тем, и
; с этим представлением.
; (define (make-ractangle width length)
;   (cons width length))
; (define (width-ractangle ractangle)
;   (car ractangle))
; (define (length-ractangle ractangle)
;   (cdr ractangle))
