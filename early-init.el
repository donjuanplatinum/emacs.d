;;; early-init.el --- Early stage initial file for Emacs -*- lexical-binding: t -*-

;;; GC configs.
(setq gc-cons-threhold (* 64 1024 1024)
      gc-cons-percentage 0.6)

(setq package-enable-at-startup nil)
