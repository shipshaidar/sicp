#lang sicp

(define (make-interval x y)
  (cons x y))

(define (lower-bound interval)
  (min (car interval) (cdr interval)))

(define (upper-bound interval)
  (max (car interval) (cdr interval)))

(define (mul-interval-old x y)
  (let ((p1 (* (lower-bound x) (lower-bound y)))
        (p2 (* (lower-bound x) (upper-bound y)))
        (p3 (* (upper-bound x) (lower-bound y)))
        (p4 (* (upper-bound x) (upper-bound y))))
    (make-interval (min p1 p2 p3 p4)
                   (max p1 p2 p3 p4))))

; Суть задачи состоит в том, чтобы предсказать, когда произведение концов
; интервала будет минимальна и максимальна. Для наглядности можно составить
; такую таблицу знаков концов интервалов и соответстующие минимумы и
; максимумы произведений интервалов:

; lbx --- ubx --- lby --- uby --> min, max
;  +       +       +       +  --> lbx*lby, ubx*uby
;  +       +       +       -  --> invalid (потому что один интервал вывернут)
;  +       +       -       +  --> ubx*lby, ubx*uby
;  +       +       -       -  --> ubx*lby, lbx*uby
;  +       -       +       +  --> invalid
;  +       -       +       -  --> invalid
;  +       -       -       +  --> invalid
;  +       -       -       -  --> invalid
;  -       +       +       +  --> lbx*uby, ubx*uby
;  -       +       +       -  --> invalid
;  -       +       -       +  --> old (оба интервала переходят через 0)
;  -       +       -       -  --> ubx*lby, lbx*lby
;  -       -       +       +  --> lbx*uby, ubx*lby
;  -       -       +       -  --> invalid
;  -       -       -       +  --> lbx*uby, ubx*lby
;  -       -       -       -  --> ubx*upy, lbx*lby

(define (mul-interval x y)
  (let ((lbx (lower-bound x))
        (ubx (upper-bound x))
        (lby (lower-bound y))
        (uby (upper-bound y)))
    (cond ((and (> lbx 0)
                (> ubx 0)
                (> lby 0)
                (> uby 0)) (make-interval (* lbx lby) (* ubx uby)))
          ((and (> lbx 0)
                (> ubx 0)
                (< lby 0)
                (> uby 0)) (make-interval (* ubx lby) (* ubx uby)))
          ((and (> lbx 0)
                (> ubx 0)
                (< lby 0)
                (< uby 0)) (make-interval (* ubx lby) (* lbx uby)))
          ((and (< lbx 0)
                (> ubx 0)
                (> lby 0)
                (> uby 0)) (make-interval (* lbx uby) (* ubx uby)))
          ((and (< lbx 0)
                (> ubx 0)
                (< lby 0)
                (< uby 0)) (make-interval (* ubx lby) (* lbx lby)))
          ((and (< lbx 0)
                (< ubx 0)
                (> lby 0)
                (> uby 0)) (make-interval (* lbx uby) (* ubx lby)))
          ((and (< lbx 0)
                (< ubx 0)
                (< lby 0)
                (> uby 0)) (make-interval (* lbx uby) (* lbx lby)))
          ((and (< lbx 0)
                (< ubx 0)
                (< lby 0)
                (< uby 0)) (make-interval (* ubx uby) (* lbx lby)))
          (else
           (make-interval (min (* lbx lby) (* lbx uby) (* ubx lby) (* ubx uby))
                          (max (* lbx lby) (* lbx uby) (* ubx lby) (* ubx uby)))))))

(define i (make-interval -5 7))
(define ii (make-interval 6.12 -7.48))
(define iii (make-interval 6.11 7.47))
          