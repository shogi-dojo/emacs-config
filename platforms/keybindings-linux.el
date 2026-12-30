;;; platforms/keybindings-linux.el -*- lexical-binding: t; -*-

(setq my/platform-keybinding-format "C-c %s"
      my/vterm-paste-source 'gui-selection
      ;; Universal copy and paste keys, for desktop shortcuts such as Super+C/Super+V.
      my/platform-extra-keybinding-keys
      '((copy . "C-<insert>")
        (paste . "S-<insert>")))
