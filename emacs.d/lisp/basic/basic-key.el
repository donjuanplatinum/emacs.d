;;; basic-key.el --- Basic keymap. -*- no-byte-compile: t; lexical-binding: t -*-

;;; Basic key binding.
(keymap-global-set "C-c c" 'set-mark-command)

(provide 'basic-key)
