;;; init-vertico.el --- Vertico config. -*- no-byte-compile: t; lexical-binding: t -*-

;; vertico config
(use-package vertico
  :defer t
  :custom-face
  (vertico-current
   ((t (:background "#C99AAA"
		    :foreground "#282C34"))))
  :custom
  (vertico-cycle t)
  :init
  (vertico-mode))

;;; Provide
(provide 'init-vertico)
