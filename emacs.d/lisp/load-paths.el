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
;;; Require

;; user config
(load (expand-file-name "my-conf.el" user-emacs-directory))

;; Basic
(require 'basic-key)
(require 'basic-conf)

;; Emacs original
(require 'init-ibuffer)
(require 'init-savehist)
(require 'init-recentf)
(require 'init-gnus)
(require 'init-battery)
(require 'init-which-key)

(unless only-original-packages
  ;; Now we need `package'.
  (require 'package)
  (package-initialize)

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

  ;; Lang
  (require 'init-md)

  ;; Input method
  (require 'init-rime))

;;; End of require
(provide 'load-path)
