;;; quote-tags.el -*- lexical-binding: t; -*-
;; Handlers for jg-tags

(spec-handling-add! tagging
                    (quote-mode
                     :set +quote-set-tags
                     :new +quote-set-new-tag
                     :get +quote-get-tags
                     )
                    )

(defun +quote-set-tags (x))
(defun +quote-set-new-tag (x))
(defun +quote-get-tags () )

(provide 'quote-tags)
;;; quote-tags.el ends here
