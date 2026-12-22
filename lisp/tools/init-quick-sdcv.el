;;; init-quick-sdcv.el --- quick-sdcv set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package quick-sdcv
  :defer t
  :custom
  ;; We dont want to select to the
  ;; sdcv buffer when searching frequently.
  (quick-sdcv-select-window nil)
  :bind
  ("M-s p" . quick-sdcv-search-at-point)
  ("M-s i" . quick-sdcv-search-input))

(provide 'init-quick-sdcv)
