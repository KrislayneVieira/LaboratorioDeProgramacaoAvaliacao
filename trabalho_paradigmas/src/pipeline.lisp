(defstruct cliente nome idade renda score valor-solicitado)
(defstruct resultado status mensagem limite juros)

(defun calcular-condicoes (renda score)
  (cond ((< score 500) (list 0 0))
        ((< score 700) (list (* renda 2) 0.15))
        (t (list (* renda 5) 0.10))))

(defun analisar-cliente (c)
  (let* ((dados (calcular-condicoes (cliente-renda c) (cliente-score c)))
         (limite (first dados))
         (juros (second dados)))
    (cond
      ((< (cliente-idade c) 18)
       (make-resultado :status "REPROVADO" :mensagem "Menor Idade" :limite 0 :juros 0))
      ((= limite 0)
       (make-resultado :status "REPROVADO" :mensagem "Score Baixo" :limite 0 :juros 0))
      ((> (cliente-valor-solicitado c) limite)
       (make-resultado :status "REPROVADO" :mensagem "Valor Excede" :limite limite :juros juros))
      (t
       (make-resultado :status "APROVADO" :mensagem "OK" :limite limite :juros juros)))))

(defun main ()
  (let ((lista (list
                 (make-cliente :nome "Joao Silva" :idade 25 :renda 5000 :score 750 :valor-solicitado 15000)
                 (make-cliente :nome "Pedro Menor" :idade 17 :renda 2000 :score 800 :valor-solicitado 1000)
                 (make-cliente :nome "Carlos Excesso" :idade 35 :renda 3000 :score 650 :valor-solicitado 50000))))
    (format t "--- RESULTADO LISP (FUNCIONAL) ---~%")
    (mapcar (lambda (c)
              (let ((res (analisar-cliente c)))
                (format t "Cliente: ~a | ~a (~a) | Limite: ~a~%" 
                        (cliente-nome c) (resultado-status res) (resultado-mensagem res) (resultado-limite res))))
            lista)))

(main)