;;; platforms/linux.el -*- lexical-binding: t; -*-

(setq my/font-size 14)

(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
;; Doom's smooth-scroll module turns on `ultra-scroll-mode', which handles the
;; touchpad.  Don't add another scrolling mode here: touchpad-scroll-mode keeps
;; scrolling from a 60 Hz timer, which can block input when redisplay is slow.

(use-package! server
  :config
  (unless (server-running-p)
    (server-start)))
