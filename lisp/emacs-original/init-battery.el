;;; init-battery.el --- battery mode set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package battery
  :ensure nil
  :hook (after-init . display-battery-mode))
(provide 'init-battery)
