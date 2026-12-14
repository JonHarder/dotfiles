;;; my-social --- Contains all social adjacent configuration  -*- lexical-binding: t; -*-

;;; Commentary:


;;; Code:
(use-package org-social
  :straight t
  :init
  (setq org-social-file (with-temp-buffer
						  (insert-file (expand-file-name "~/org-social-vfile"))
						  (buffer-string)))
  (setq org-social-relay "https://relay.org-social.org/")
  (setq org-social-my-public-url "https://host.org-social.org/jharder/social.org")
  :commands (org-social-timeline)
  :bind (("C-c s t" . org-social-timeline)
		 ("C-c s n" . org-social-new-post)
		 ("C-c s r" . org-social-new-reply)
		 ("C-c s o" . org-social-open-file)))

(provide 'my-social)
;;; my-social.el ends here
