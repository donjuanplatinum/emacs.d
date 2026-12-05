;;; init-undo-tree.el --- undo-tree set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package undo-tree
  :hook (after-init . global-undo-tree-mode)
  :defer t
  :custom
  (undo-tree-auto-save-history nil))
(provide 'init-undo-tree)
