;;; init-org-alert.el --- Org alert set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package org-alert
  :after org
  :custom
  (alert-default-sytle 'libnotify)
  (org-alert-interval 3000)
  :config
  (org-alert-enable))
(provide 'init-org)

