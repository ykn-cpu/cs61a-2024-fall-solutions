(define (over-or-under num1 num2) 
(if (< num1 num2) 
  -1 
  (if (= num1 num2) 
    0 
      1))
)
; Alternative Solution
(define (over-or-under num1 num2)
(cond 
 ((< num1 num2) -1)
 ((= num1 num2) 0)
 ((> num1 num2) 1)
)
)

(define (make-adder num) 
(lambda (inc) (+ num inc))
)
; Alternative Solution
(define (make-adder num) 
(define (adder inc) (+ num inc))
adder
)

(define (composed f g) 
(lambda (x) (f (g x)))
)
; Alternative Solution
(define (composed f g)
(define (func x) (f (g x)))
func
)

#|(define (repeat f n) 
(define (func res times_repeated)
(cond 
((= n 0) (lambda (x) x))
 (else 
 (if (= times_repeated n) 
  res 
  (func (lambda (x) (f (res x))) (+ times_repeated 1))))
))
(func f 1)
)|#
; Alternative Solution
(define (repeat f n)
(if (= n 0)
    (lambda (x) x)
    (composed f (repeat f (- n 1)))
)
)

(define (max a b)
  (if (> a b)
      a
      b))

(define (min a b)
  (if (> a b)
      b
      a))

(define (gcd a b) 
(if (zero? (modulo a b)) 
b
(gcd b (modulo a b)))
)
