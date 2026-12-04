;;; Minimal Emacs setup, built declaratively as Emacs' `default.el`.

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
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(setq ring-bell-function 'ignore)
(setq use-short-answers t)
(setq-default line-spacing 0.15)
(setq scroll-margin 4)
(setq scroll-conservatively 101)
(setq auto-window-vscroll nil)
(setq frame-resize-pixelwise t)
(setq window-resize-pixelwise t)
(setq use-dialog-box nil)
(setq-default cursor-in-non-selected-windows nil)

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
(when (file-exists-p custom-file)
  (load custom-file t))

;; --- Encoding ---
(prefer-coding-system 'utf-8)
(set-language-environment "UTF-8")

;; --- Fonts (GUI only) ---
(when (display-graphic-p)
  (set-face-attribute 'default nil :height 135)
  (when (member "Maple Mono Normal NF CN" (font-family-list))
    (set-face-attribute 'default nil :family "Maple Mono Normal NF CN")
    (set-face-attribute 'fixed-pitch nil :family "Maple Mono Normal NF CN")
    (set-face-attribute 'fixed-pitch-serif nil :family "Maple Mono Normal NF CN")))

;; --- Frame appearance ---
(when (display-graphic-p)
  (add-to-list 'default-frame-alist '(internal-border-width . 8))
  (add-to-list 'default-frame-alist '(undecorated . t))
  (set-frame-parameter nil 'internal-border-width 8)
  (set-frame-parameter nil 'undecorated t))

;; --- Theme ---
(setq modus-themes-italic-constructs t)
(setq modus-themes-bold-constructs t)
(ignore-errors (load-theme 'modus-vivendi-tinted t))