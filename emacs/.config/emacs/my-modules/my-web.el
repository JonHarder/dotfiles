;; -*- lexical-binding: t; -*-
(defun google-this (start end)
  "google-this googles either the selected region or the symbol at point.

It makes use of the `browse-url' method which can be configured
to query using a variety of tools.  By default, it will search
using an external browser configured via the operating system."
  (interactive "rGoogle: ")
  (let ((query (if (region-active-p)
                   (buffer-substring start end)
                 (thing-at-point 'symbol t))))
    (browse-url (format "https://google.com/search?q=%s" query))))

(global-set-key (kbd "C-c w g") #'google-this)

(use-package elpher
  :straight (:type git :host github :repo "emacsmirror/elpher")
  :commands (elpher)
  :bind (("C-c w e" . elpher)))

(use-package eww
  :bind (("C-c w w" . eww)
		 :map eww-mode-map
		 ("s-[" . eww-back-url)
		 ("s-]" . eww-forward-url))
  :config
  (setq eww-auto-rename-buffer 'title))

(use-package shr-tag-pre-highlight
  :defer t
  :straight t
  :after shr
  :commands (shr-tag-pre-highlight)
  :init
  (add-to-list 'shr-external-rendering-functions '(pre . shr-tag-pre-highlight)))

(use-package ace-link
  :straight t
  :after eww
  :bind (:map eww-mode-map ("f" . ace-link-eww)
			  :map help-mode-map ("f" . ace-link-help)
			  :map Man-mode-map ("f" . ace-link-man)))

(setq browse-url-browser-function #'eww-browse-url)

(provide 'my-web)
