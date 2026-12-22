;;; init-smtpmail.el --- smtpmail set. -*- no-byte-compile: t; lexical-binding: t -*-
(use-package smtpmail
  :ensure nil
  :custom
  (smtpmail-smtp-server mail-smtp-server)
  (smtpmail-smtp-service 465)
  (smtpmail-stream-type 'ssl)
  (smtpmail-smtp-user mail-smtp-user)
  :config
  (setq message-send-mail-function 'smtpmail-send-it))
(provide 'init-smtpmail)
