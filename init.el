;; -*- lexical-binding: t; -*-
(menu-bar-mode -1)
(tool-bar-mode -1) ;hides outdated icons
(scroll-bar-mode -1) ;hides scroll bar
(setq inhibit-splash-screen t) ; Remove default welcome screen
(setq use-file-dialog nil) ; ask for textual confirmation instead of GUI
(setq eww-search-prefix "http://frogfind.com/?q=")
(setq org-startup-indented t)
(setq default-directory "~/")
(setq-default default-directory "~/")


(defvar bootstrap-version)
(let ((bootstrap-file
    (expand-file-name
      "straight/repos/straight.el/bootstrap.el"
      (or (bound-and-true-p straight-base-dir)
        user-emacs-directory)))
    (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
      (url-retrieve-synchronously
       "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
       'silent 'inhibit-cookies)
    (goto-char (point-max))
    (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(straight-use-package '(org :type built-in))

(straight-use-package 'use-package)

(setq straight-use-package-by-default t)
(setq use-package-always-defer t)

(use-package emacs
  :init
  (setq initial-scratch-message nil)
  (defun display-startup-echo-area-message ()
    (message "")))

(use-package emacs
  :init
  (defalias 'yes-or-no-p 'y-or-n-p))

(use-package emacs
  :init
  (set-charset-priority 'unicode)
  (setq locale-coding-system 'utf-8
        coding-system-for-read 'utf-8
        coding-system-for-write 'utf-8)
  (set-terminal-coding-system 'utf-8)
  (set-keyboard-coding-system 'utf-8)
  (set-selection-coding-system 'utf-8)
  (prefer-coding-system 'utf-8)
  (setq default-process-coding-system '(utf-8-unix . utf-8-unix)))

(use-package emacs
  :init
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 2))

(use-package evil
  :demand ; No lazy loading
  :config
  (evil-mode 1))

(use-package emacs
  :init
  (set-face-attribute 'default nil
		      :font "JetBrainsMono NF"
          ))

(use-package doom-themes
  :demand
  :config
  (load-theme 'doom-nord-light t))

(use-package emacs
  :init
  (defun ab/enable-line-numbers ()
    "Enable relative line numbers"
    (interactive)
    (display-line-numbers-mode)
    (setq display-line-numbers 'relative))
  (add-hook 'prog-mode-hook #'ab/enable-line-numbers))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode t))

(use-package nerd-icons)

(use-package nyan-mode
  :init
  (nyan-mode))

(use-package minesweeper
  :ensure t
  :commands (minesweeper))

(use-package org-modern
  :ensure t
  :init
  (setq org-modern-fold-stars
        '(("▶" . "▼")   ; level 1
          ("▷" . "▽")   ; level 2
          ("▹" . "▿")   ; level 3
          ("▸" . "▾"))) ; level 4+
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda)))

(use-package elcord
  :ensure t)

(use-package magit
  :ensure t)
