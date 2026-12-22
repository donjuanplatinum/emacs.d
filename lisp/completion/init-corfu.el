;;; init-corfu.el --- corfu config. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package corfu
  :defer t
  :custom-face
  (corfu-default ((t (:background "#C99AAA"
				  :foreground "#282c34"))))
  :custom
  (corfu-cycle t)
  (corfu-preselect 'prompt)
  (corfu-auto-prefix 1)
  (corfu-auto t)
  (corfu-popupinfo-delay '(1.0 . 0.3))
  :hook (prog-mode . corfu-mode)
  :bind
  (:map corfu-map
	("M-p" . corfu-popupinfo-scroll-up)
	("M-n" . corfu-popupinfo-scroll-down))
  :config
  (require 'corfu-popupinfo)
  (corfu-popupinfo-mode 1))

(provide 'init-corfu)
