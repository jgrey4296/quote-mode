;;; quote-mode.el -*- lexical-binding: t; -*-
(require 'quote-faces)
(require 'quote-utilities)

(defvar-local quote-mode-map
  (make-sparse-keymap))

;; List of '(regex (groupnum "face")+)
(defconst quote-font-lock-keywords
  (list
   '("^#.+$" (0 'font-lock-comment-face))
   ;; Year start and end
   `(,(rx line-start
          (group-n 1 (+ (or digit ?,)) (? ".BCE"))
          (? blank (group-n 2 "->")
             blank (group-n 3 (+ (or digit ?,)) (? ".BCE")))
          ;; Event Desc
          (+ blank) (group-n 4 (regexp "\".+?\""))
          ;; country
          (+ blank) (group-n 5 (+ alnum))
          ;; People
          (? (* blank) (group-n 6 (* blank (+ word) ?_ (+ word))))
          ;; Tags
          (? (+ blank) (group-n 7 ?: "tags")
             blank (group-n 8 (+ (or word ?,))))
          ;; Wiki
          (? (+ blank) (group-n 9 ?: "link")
             blank (group-n 10 (+ (not blank))))
          ;; Desc
          (? blank (group-n 11 ?: "desc"))
          line-end
          )
     (1 'quote-face-1)
     (2 'quote-face-2  nil t)
     (3 'quote-face-0  nil t)
     (4 'quote-face-1)
     (5 'quote-face-2)
     (6 'quote-face-3  nil t)
     (7 'quote-face-0  nil t)
     (8 'quote-face-1  nil t)
     (9 'quote-face-2  nil t)
     (10 'quote-face-3 nil t)
     (11 'quote-face-0 nil t))

   `("^.+$" (0 'quote-face-1))
   )
  "Highlighting for quote-mode"
  )

(defun quote-indent-line ()
  ;; TODO
  )

(defun quote-align-line ()
  ;; TODO
  )

(define-derived-mode quote-mode fundamental-mode
  "quote"
  "For Editing Quote Specs"
  (interactive)
  (kill-all-local-variables)
  (use-local-map quote-mode-map)

  (set (make-local-variable 'font-lock-defaults) (list quote-font-lock-keywords t))
  ;; (set (make-local-variable 'font-lock-syntactic-face-function) nil)
  ;; (set (make-local-variable 'indent-line-function) 'quote-indent-line)
  ;; (set (make-local-variable 'comment-style) '(plain))
  ;; (set (make-local-variable 'comment-start) "#")
  ;; (set (make-local-variable 'comment-use-syntax) t)
  ;; (set-syntax-table quote-mode-syntax-table)
  ;;
  (setq major-mode 'quote-mode)
  (setq mode-name "quote")
  (run-mode-hooks)
  (outline-minor-mode)
  (yas-minor-mode)
  )
(add-to-list 'auto-mode-alist '("\\.quote" . quote-mode))

(provide 'quote-mode)
;;; quote-mode.el ends here
