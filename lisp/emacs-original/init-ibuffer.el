;;; init-ibuffer.el --- ibuffer set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package ibuffer
  :ensure nil
  :defer t
  :bind
  ("C-x C-b" . ibuffer)
  :custom
  (ibuffer-human-readable-size t)
  (ibuffer-show-empty-filter-groups nil)
  (ibuffer-saved-filter-groups
   '(("ibuffer"
      ("ELisp"
       (mode . emacs-lisp-mode))
      ("C / CPP"
       (or
	(mode . c-mode)
	(mode . c-ts-mode)
	(mode . c++-mode)
	(mode . c++-ts-mode)))
      ("Rust"
       (mode . rust-ts-mode))
      ("Org"
       (mode . org-mode))
      ("Dired"
       (mode . dired-mode))
      ("Gnus"
       (or
	(mode . gnus-group-mode)
	(mode . gnus-article-mode)
	(mode . gnus-summary-mode)
	(mode . message-mode)))))))
(provide 'init-ibuffer)
