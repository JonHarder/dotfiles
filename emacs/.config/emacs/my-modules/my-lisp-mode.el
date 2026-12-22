;;; my-lisp-mode --- Basic lisp configuration  -*- lexical-binding: t; -*-

;;; Commentary:
;;; This is mostly for Emacs Lisp editing itself, not for the configuration of other lisps like clojure.

;;; Code:
(straight-use-package 'aggressive-indent)
(add-hook 'emacs-lisp-mode-hook #'aggressive-indent-mode)


(use-package paredit
  :straight t
  :hook emacs-lisp-mode)

;; common lisp
;; quicklisp integration
(load (expand-file-name "~/.quicklisp/slime-helper.el"))
(setq inferior-lisp-program "sbcl")

(provide 'my-lisp-mode)
;;; my-lisp-mode.el ends here
