;;; load-rime.el --- rime set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package rime
  :defer t
  :custom
  (default-input-method "rime")
  (rime-show-candidate 'sidewindow)
  :config
  (when-let ((dir
              (seq-some
               (lambda (dir)
                 (let ((dir (expand-file-name dir)))
                   (when (file-directory-p dir)
                     dir)))
               '("~/.local/share/fcitx5/rime"
                 "~/.config/fcitx5/rime"
                 "~/.config/ibus/rime"
                 "~/.local/share/rime"))))
    (setq rime-user-data-dir dir)))

(provide 'init-rime)
