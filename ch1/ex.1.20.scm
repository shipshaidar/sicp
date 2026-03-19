#lang sicp

(define (gcd a b)
  (if (= b 0)
      a
      (gcd b (remainder a b))))

; Нормальный порядок вычислений (запускать код кусочками):
; (вычисляются при проверке условия и при возвращении значений).
(gcd 206 40)
(if (= 40 0)
    206
    (gcd 40 (remainder 206 40)))

(if (= (remainder 206 40) 0) ; +1
    40
    (gcd (remainder 206 40)
         (remainder 40 (remainder 206 40))))

(if (= (remainder 40 (remainder 206 40)) 0) ; +2
    (remainder 206 40)
    (gcd (remainder 40 (remainder 206 40))
         (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))

(if (= (remainder (remainder 206 40) (remainder 40 (remainder 206 40))) 0) ; +4
    (remainder 40 (remainder 206 40))
    (gcd (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
         (remainder (remainder 40 (remainder 206 40))
                    (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))))

(if (= (remainder (remainder 40 (remainder 206 40))
                    (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))) 0) ; +7
    (remainder (remainder 206 40) (remainder 40 (remainder 206 40))) ; +4
    (gcd (remainder (remainder 40 (remainder 206 40))
                    (remainder (remainder 206 40) (remainder 40 (remainder 206 40))))
         (remainder (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))
                    (remainder (remainder 40 (remainder 206 40))
                    (remainder (remainder 206 40) (remainder 40 (remainder 206 40)))))))
; 4 + 7 + 4 + 2 + 1 = 18

; Аппликативный порядок.
(gcd 206 40)
(if (= 40 0)
    206
    (gcd 40 (remainder 206 40))) ; +1
(if (= 6 0)
    40
    (gcd 6 (remainder 40 6))) ; +1
(if (= 4 0)
    6
    (gcd 4 (remainder 6 4))) ; +1
(if (= 2 0)
    4
    (gcd 2 (remainder 4 2))) ; +1
(if (= 0 0)
    2
    (gcd 0 (remainder 2 0))) ; этого вычисления не произойдёт, потому что
                             ; if вычисляется лениво.
; 1 + 1 + 1 + 1 = 4.
 