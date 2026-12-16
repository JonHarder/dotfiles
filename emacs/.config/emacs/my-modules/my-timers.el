;;; my-timers --- Clocking and timer related configuration ;; -*- lexical-binding: t; -*-

;;; Commentary:


;;; Code:
(use-package tmr
  :straight t
  :init
  (tmr-mode-line-mode 1)
  :bind (("C-c r r" . tmr-with-details)
		 ("C-c r l" . tmr-list-timers)
		 ("C-c r t" . tmr)))

(provide 'my-timers)
;;; my-timers.el ends here
