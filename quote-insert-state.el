;;; quote-insert-state.el -*- lexical-binding: t; -*-

(evil-define-state quote-insert
  "Insert State with spaces remapped"
  :tag "<TI>"
  :message "-- Quote Insert --"
  :suppress-keymap nil
  :entry-hook (evil-start-track-last-insertion)
  :exit-hook (evil-stop-track-last-insertion)
  :input-method t
  )


(map! :map evil-quote-insert-state-map
      "." ".BCE"
      "," " -> "
      ;; TODO map a control to choose the SPC replacement
      )


(map! :map quote-mode-map
      ;; TODO activate the state somewhere better
      "i" #'evil-quote-insert-state
      ;; tag
      ;; verify
      ;; amend
      ;; add person
      )

(provide 'quote-insert-state)
;;; quote-insert-state.el ends here
