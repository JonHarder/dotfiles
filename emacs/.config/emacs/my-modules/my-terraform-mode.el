;; -*- lexical-binding: t; -*-

(use-package terraform-mode
  :straight t
  :init
  (setq terraform-format-on-save t)
  :hook (terraform-mode . hs-minor-mode))

(defun terraform-init ()
  (interactive)
  (compile "terraform init"))

(defun terraform-plan ()
  (interactive)
  (compile "terraform plan"))

(defun terraform-apply ()
  (interactive)
  (compile "terraform apply"))

(provide 'my-terraform-mode)
