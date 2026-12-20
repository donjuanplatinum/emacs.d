;;; init-org-agenda.el --- Org-agenda set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package org-agenda
  :ensure nil
  :after org
  :custom
  (org-agenda-files '("~/org/habits.org"
		      "~/org/birth.org"
		      "~/org/daliy.org"
		      "~/org/sched.org"))
  (org-habit-graph-column 55)
  :bind
  ("C-c o a" . org-agenda)
  :init
  (with-eval-after-load 'org
    (add-to-list 'org-modules 'org-habit)))
(provide 'init-org-agenda)
