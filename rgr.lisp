;;; Функціональна реалізація обчислення F_i
(defun calc-f (i)
  "Обчислює значення функції F для індексу i рекурсивно"
  (cond
    ((= i 1) 1.0)
    
    ((= i 10) 1.0)
    
    ((and (>= i 2) (<= i 9))
     (* (cos (calc-f (- i 1))) 
        2.0 
        (cos (float i))))
    
    ((and (>= i 11) (<= i 20))
     (* (cos (calc-f (- i 1))) 
        (/ 100.0 i)))
    
    (t nil)))

;;; Функція для тестування та виводу результатів
(defun test-program ()
  (format t "~%=== Результати обчислень ===~%")
  (format t " i |      F_i~%")
  (format t "---|--------------~%")
  (loop for i from 1 to 20 do
        (let ((val (calc-f i)))
          (if val
              (format t "~2d | ~10,5f~%" i val)
              (format t "~2d | Помилка діапазону~%" i)))))

(test-program)