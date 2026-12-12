;;; init-git.el --- Git set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package magit
  :defer t
  :custom
  (transient-default-level 7)
  :bind
  (:map git-commit-mode-map
	("C-c C-w" . magit-generate-changelog)))

(use-package git-gutter
  :defer nil
  :custom
  (git-gutter:modified-sign "=")
  (git-gutter:added-sign "+")
  (git-gutter:deleted-sign "-")
  (git-gutter:window-width 2)
  :custom-face
  (git-gutter:modified ((t (:foreground "yellow"))))
  (git-gutter:added ((t (:foreground "medium spring green"))))
  (git-gutter:deleted ((t (:foreground "red"))))
  :bind
  ("C-x C-g" . git-gutter)
  ("C-x v =" . git-gutter:popup-hunk)
  ("C-x p" . git-gutter:previous-hunk)
  ("C-x n" . git-gutter:next-hunk)
  ("C-x v s" . git-gutter:stage-hunk)
  ("C-x v r" . git-gutter:revert-hunk)
  :config (global-git-gutter-mode +1))

(use-package blamer
  :defer t
  :hook (prog-mode . blamer-mode)
  :custom
  (blamer-idle-time 2)
  (blamer-min-offset 70)
  (blamer-view 'overlay-right)
  :config
  (global-blamer-mode 1))
(provide 'init-git)
