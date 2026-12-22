;;; init-org.el --- Org set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package org
  :ensure nil
  :defer t
  :custom
  ;; When we change TODO into DONE, ask us for a note.
  (org-log-into-drawer t)
  (org-log-done 'note)
  :bind
  (:map org-mode-map
	;; Clock.
	("C-c o i" . org-clock-in)
	("C-c o o" . org-clock-out)
	;; Properties.
	("C-c o p" . org-property-action)
	;; Template.
	("C-c o t" . org-insert-structure-template)
	;; Schedule.
	("C-c o s" . org-schedule)))
(provide 'init-org)
