(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(org-download))
 '(safe-local-variable-values
   '((eval with-eval-after-load 'compile
      (add-to-list 'compilation-error-regexp-alist-alist
       '(learncpp-sanitizer-frame
         "^ +#[0-9]+ 0x[0-9a-f]+ in .+ \\([A-Za-z]:[^:\12]*exercises[^:\12]*\\):\\([0-9]+\\)"
         1 2 nil 1))
      (add-to-list 'compilation-error-regexp-alist 'learncpp-sanitizer-frame))
     (eval let
      ((root (locate-dominating-file default-directory "check.ps1"))
       (file (or buffer-file-name default-directory)))
      (when
          (and root
               (string-match-p "/exercises/[^/]+/[^/]+/" (expand-file-name file)))
        (setq-local compile-command
                    (format "pwsh -NoProfile -File \"%s\" \"%s\""
                            (expand-file-name "check.ps1" root)
                            (directory-file-name
                             (file-name-directory (expand-file-name file))))))))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(font-lock-comment-face ((t (:weight bold))))
 '(font-lock-keyword-face ((t (:weight bold)))))
