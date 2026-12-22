;;; load-path.el --- Files to load elisp files. -*- no-byte-compile: t; lexical-binding: t -*-

;; Emacs original

;;; Paths
(add-to-list 'load-path (expand-file-name "lisp/basic" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/completion" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/emacs-original" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/search" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/tools" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/misc" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/lang" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/input-method" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/dbg" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "lisp/org" user-emacs-directory))
;;; Require

;; user config
(load (expand-file-name "my-conf.el" user-emacs-directory))

;; Basic
(require 'basic-key)
(require 'basic-conf)

(if (and use-benchmark-init
	 (not only-original-packages))
    (progn (require 'package)
	   (package-initialize)
	   (use-package benchmark-init
	     :ensure t
	     :config
	     ;; To disable collection of benchmark data after init is done.
	     (add-hook 'after-init-hook 'benchmark-init/deactivate))))
;; Emacs original
(require 'init-ibuffer)
(require 'init-savehist)
(require 'init-recentf)
(require 'init-battery)
(require 'init-which-key)
(require 'init-smtpmail)
(require 'init-gnus)

;;; Org
(require 'init-org)
(require 'init-org-agenda)


;; Now we need `package'.
(unless only-original-packages
  (if (not use-benchmark-init)
      (progn
	(require 'package)
	(package-initialize)))


  ;; Completion
  (require 'init-orderless)
  (require 'init-corfu)
  (require 'init-vertico)

  ;; Search
  (require 'init-consult)

  ;; Misc
  (require 'init-ace-window)
  (require 'init-keycast)

  ;; Tools
  (require 'init-git)
  (require 'init-undo-tree)
  (require 'init-quick-sdcv)

  ;; Lang
  (require 'init-md)

  ;; Input method
  (require 'init-rime)

  ;; Org
  (require 'init-org-drill))

;;; End of require
(provide 'load-path)
