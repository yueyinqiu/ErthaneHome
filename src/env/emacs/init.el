;;; Minimal Emacs setup, managed declaratively via Home Manager.
;;; Home Manager appends this file to Emacs' `default.el`.

;; --- Startup / UI ---
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)
(menu-bar-mode -1)
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(blink-cursor-mode -1)
(setq-default cursor-type 'bar)
(global-display-line-numbers-mode 1)
(column-number-mode 1)
(show-paren-mode 1)
(electric-pair-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(setq ring-bell-function 'ignore)
(setq use-short-answers t)

;; --- Editing defaults ---
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq-default fill-column 80)
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

;; Keep Emacs' mutable state in ~/.config/emacs instead of the Nix store.
(setq user-emacs-directory (expand-file-name "~/.config/emacs/"))
(make-directory user-emacs-directory t)
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(setq package-user-dir (expand-file-name "elpa" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file t))

;; --- Encoding ---
(prefer-coding-system 'utf-8)
(set-language-environment "UTF-8")

;; --- Fonts ---
(when (member "Maple Mono NF CN" (font-family-list))
  (set-face-attribute 'default nil :family "Maple Mono NF CN" :height 120))
(when (member "Microsoft YaHei" (font-family-list))
  (set-fontset-font t 'han "Microsoft YaHei"))

;; --- Theme ---
(ignore-errors (load-theme 'modus-vivendi t))

;; --- Package archives (for trying MELPA/ELPA packages) ---
(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)