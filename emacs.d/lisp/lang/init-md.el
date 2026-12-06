;;; init-md.el --- markdown config. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package markdown-mode
  :defer t
  :mode ("\\.md\\'" "\\.markdown\\'")
  :custom
  (markdown-fontify-code-blocks-natively t))
(provide 'init-md)
