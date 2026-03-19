#lang sicp

; Математическая задача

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

(define i (make-interval 6.12 7.48))
(define ii (make-interval 6.11 7.47))

(+ (width i) (width ii))
(width (add-interval i ii))
; x_width = abs(x_upper - x_lower) / 2
; 2x_width = abs(x_upper - x_lower)
; y_width = abs(y_upper - y_lower) / 2
; 2y_width = abs(y_upper - y_upper)
(newline)
; Пусть x и y интервалы.
; z = x + y
; z_width = abs((x + y)_upper - (x + y)_lower) / 2
; 2z_width = abs((x + y)_upper - (x + y)_lower)
; 2z_width = abs(x_upper + y_upper - (x_lower + y_lower))
; 2z_width = abs(x_upper - x_lower + y_upper - y-lower)
; 2z_width = abs(2x_width + 2y_width)
; 2z_width = 2x_width + 2y_width
; z_width = x_width + y_width.
; Аналогично с вычитанием.
; z = x - y
(newline)
(+ (width ii) (width i))
(width (sub-interval ii i))
; z_width = abs((x - y)_upper - (x - y)_lower) / 2
; 2z_width = abs((x - y)_upper - (x - y)_lower)
; 2z_width = abs(x_upper - y_lower - (x_lower - y_upper))
; 2z_width = abs(x_upper - y_lower - x_lower + y_upper)
; 2z_width = abs(x_upper - x_lower + y_upper - y_lower)
; 2z_width = abs(2x_width + 2y_width)
; 2z_width = 2x_width + 2y_width
; z_width = x_width + y_width.
(newline)
(* (width ii) (width i))
(width (mul-interval ii i))
; z = x * y
; Посмотрите на определение умножения интервалов.
; z_width = abs(max{p1, p2, p3, p4} - max{p1, p2, p3, p4}) / 2
; 2z_width = abs(max{p1, p2, p3, p4} - max{p1, p2, p3, p4})
; Сложно судить, от чего зависит радиус произведения, потому что
; значения p_i могут быть чем угодно: они зависят от границ интервалов.
; То есть, радиус произведения на зависит от радиусов интервалов.

; z = x / y
; Деление основана на умножении. А эту задачу мы уже решили (выше).