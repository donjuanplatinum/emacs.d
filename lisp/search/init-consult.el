;;; init-consult.el --- consult config. -*- no-byte-compile: t; lexical-binding: t -*-

(use-package consult
  :defer t
  :bind (
	 ("C-x b" . consult-buffer)
	 ("C-c i" . consult-info)
	 ("M-y" . consult-yank-pop)
	 ("M-g g" . consult-goto-line)
	 ;; search
	 ("M-s d" . consult-find)
	 ("M-s g" . consult-grep)
	 ("C-s" . consult-line)
	 ("M-s s" . my/consult-line-multi-all))
  :init
  (defun my/consult-line-multi-all ()
    (interactive)
    (consult-line-multi t)))
(provide 'init-consult)
