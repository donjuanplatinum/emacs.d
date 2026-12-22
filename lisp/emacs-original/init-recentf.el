;;; init-recentf.el --- recentf set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package recentf
  :ensure nil
  :init (recentf-mode 1)
  :custom
  (recentf-max-saved-items 100))
(provide 'init-recentf)
