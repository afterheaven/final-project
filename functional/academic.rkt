#lang racket

;; Task 2.1 -- Represent student information

(define alice-grades
    '((cs101 95 3)
    (cs102 85 3)
    (math101 90 3)
    (math201 80 3)))

(define bob-grades
    '((cs101 75 3)
    (math101 65 3)
    (cs102 55 3)))

(define charlie-grades
    '((cs101 88 3)
    (cs102 92 3)
    (cs201 85 3)
    (math101 78 3)
    (math201 90 3)))

(define diana-grades
    '((cs101 50 3)
    (math101 70 3)))

;; Task 2.2 -- Basic pure functions

;; func 1 letter grade

(define (letter-grade grade)
    (cond [(>= grade 90)"A"]
          [(>= grade 80)"B"]
          [(>= grade 70)"C"]
          [(>= grade 60)"D"]
          [else "F"]
    )
)

;; func 2 grade points

(define (grade-points grade)
    (cond [(>= grade 90)4.0]
          [(>= grade 80)3.0]
          [(>= grade 70)2.0]
          [(>= grade 60)1.0]
          [else 0.0]
    )
)

;; Task 2.3 -- Recursive functions

(define (count-courses records)
    (if (empty? records)    0
        (+ 1 (count-courses(rest records)))
    )
)

(define (total-credits records)
    (if (empty? records)    0
        (+ (third (first records))
        (total-credits (rest records)))
    )
)

(define (earned-credits records)
    (if (empty? records)    0

    (if (>= (second (first records)) 60)
        (+ (third (first records))
        (earned-credits (rest records)))
        (earned-credits (rest records)))
    )
)

;; Task 2.4 -- Higher-order functions

(define (extract-grades records)
    (map (lambda (x) (second x)) records)
)

(define (passed-courses records)
    (filter (lambda (x) (>= (second x) 60)) records)
)

(define (failed-courses records)
    (filter (lambda (x) (< (second x) 60)) records)
)

(define (honor-courses records)
    (filter (lambda (x) (>= (second x) 90)) records)
)

(define (calculate-average records)
    (if (empty? records)    0
        (exact->inexact (/ (foldl + 0 (map (lambda (x) (second x)) records)) (length records)))
    )
)

(define (apply-to-grades func records)
    (map (lambda (x) (func (second x))) records)
)

;; Task 2.5 -- GPA calculation and function composition

(define (calculate-gpa records)
    (if (empty? records)    0
        (/ (foldl + 0 (map (lambda (x) (* (grade-points (second x)) (third x))) records))
        (foldl + 0 (map (lambda (x) (third x)) records)))
    )
         
)

(define (academic-standing records)
    (cond [(empty? records)"No Records"]
          [(>= (calculate-gpa records) 3.5) "Excellent"]
          [(>= (calculate-gpa records) 3.0) "Good"]
          [(>= (calculate-gpa records) 2.0) "Satisfactory"]
          [else "Academic Probation"]
    )
)

;; Testing

;; Task 2.2 Basic pure functions testing

(letter-grade 95) ; A
(letter-grade 75) ; C
(letter-grade 55) ; F

(grade-points 95) ; 4.0
(grade-points 85) ; 3.0
(grade-points 55) ; 0.0

;; Task 2.3 Recursive functions testing

(count-courses alice-grades) ; 4
(total-credits bob-grades) ; 9
(earned-credits bob-grades) ; 6

(count-courses '()) ; 0
(total-credits '()) ; 0
(earned-credits '()) ; 0

;; Task 2.4 Higher-order functions testing

(extract-grades alice-grades) ; '(95 85 90 80)
(failed-courses bob-grades) ; '((cs102 55 3))
(honor-courses alice-grades) ; '((cs101 95 3) (math101 90 3))
(calculate-average alice-grades) ; 87.5
(apply-to-grades (lambda (grade)(+ grade 5)) alice-grades) ; '(100 90 95 85)
(calculate-average '()) ; 0

;; Task 2.5 GPA calculation and function composition testing

(calculate-gpa '()) ; 0
(calculate-gpa alice-grades) ; 3.5
(calculate-gpa bob-grades) ; 1.0
(calculate-gpa charlie-grades) ; 3.2
(calculate-gpa diana-grades) ; 1.0

(calculate-average alice-grades) ; 87.5
(calculate-average bob-grades) ; 65.0
(calculate-average charlie-grades) ; 86.6
(calculate-average diana-grades) ; 60.0

(earned-credits alice-grades) ; 12
(earned-credits bob-grades) ; 6
(earned-credits charlie-grades) ; 15
(earned-credits diana-grades) ; 3

(academic-standing '()) ; No records
(academic-standing alice-grades) ; Excellent
(academic-standing bob-grades) ; Academic Probation
(academic-standing charlie-grades) ; Good
(academic-standing diana-grades) ; Academic Probation
