;;; basic-conf.el --- Basic configs. -*- no-byte-compile: t; lexical-binding: t -*-

;;; Emacs config.
(use-package emacs
  :ensure nil
  :custom
  ;; Enable context menu. `vertico-multiform-mode' adds a menu in the minibuffer
  ;; to switch display modes.
  (context-menu-mode t)
  ;; ;; Do not allow the cursor in the minibuffer prompt for `vertico'.
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt))
  :init
  ;; Custom file
  (setq custom-file (expand-file-name "custom.el" user-emacs-directory))
  (load custom-file))

;;; Configs
(delete-selection-mode 1)

(electric-pair-mode 1)

(setq ring-bell-function 'ignore)

(global-display-line-numbers-mode 'open)
(column-number-mode 1)

(setq make-backup-files nil)
(setq auto-save-default nil)

;;; Theme
(load-theme 'tsdh-dark)

(provide 'basic-conf)
