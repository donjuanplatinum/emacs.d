;;; init.el --- Initial file for Emacs -*- lexical-binding: t -*-

;;; GC configs.

;; At startup stage, only trigger gc when reach 128MB.
(setq gc-cons-threshold (* 128 1024 1024)
      gc-cons-percentage 0.6)

(add-hook 'emacs-startup-hook
	  (lambda ()
	    (setq gc-cons-threshold (* 16 1024 1024))))

;;; Package mirror.
(setq package-archives '(("gnu-mirror"   . "https://mirrors.ustc.edu.cn/elpa/gnu/")
			 ("melpa-mirror"  . "https://mirrors.ustc.edu.cn/elpa/melpa/")
			 ("nongnu-mirror" . "https://mirrors.ustc.edu.cn/elpa/nongnu/")
			 ("org-mirror" . "https://mirrors.ustc.edu.cn/elpa/org/")))

(defcustom only-original-packages nil
  "Wheter to load only packages originally distributed with Emacs."
  :type 'boolean
  :group 'convenience)

(defcustom use-benchmark-init nil
  "Wheter to enable benchmark-init.  To enable that, `only-original-packages' must set to `nil'."
  :type 'boolean
  :group 'convenience)

(defcustom gnus-renew-mail-time 10
  "How often to renew mail (in minutes)."
  :type 'integer
  :group 'gnus)

(defcustom mail-smtp-server nil
  "Smtp server for smtpmail"
  :type 'string
  :group 'smtpmail)

(defcustom mail-smtp-user nil
  "Smtp user for smtpmail"
  :type 'string
  :group 'smtpmail)

;;; Load lisp files.
(add-to-list 'load-path (expand-file-name
			 "lisp" user-emacs-directory))

(load (concat user-emacs-directory
	      "lisp/load-paths"))
