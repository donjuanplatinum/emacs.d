;;; load-rime.el --- rime set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package rime
  :defer t
  :custom
  (default-input-method "rime")
  (rime-show-candidate 'sidewindow))

(provide 'init-rime)
