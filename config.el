;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-
(setq user-full-name "Matros Oskal"
      user-mail-address "matros.penalize243@passfwd.com")

;;(setq fancy-splash-image "~/Pictures/a.png")
(remove-hook '+dashboard-functions #'+dashboard-widget-footer)
(defun my-weebery-is-always-greater ()
  (let ((banner '("⢡⠀⠰⣶⣤⣦⣤⣔⣠⣄⣄⣐⣀⡀⠄⠀⠂⠄⡐⢠⢢⠀⣀⠲⡰⡄⠦⠔⠢⣥⠛⠲⢢⡆⣙⠲⠥⡍⠧⡍⠚⣠⡑⣈⣦⠗⣃⣩⡚⠸⡷⢺⢉⠶⡱⠰⡛⡬⠜⠮⠏⣝⣋⣍"
                   "⠄⠁⢸⣿⣿⡍⣽⢟⣿⣿⣿⣿⣿⠿⣿⣿⣿⣷⣶⣶⣶⣶⣶⣧⣤⣬⣥⣀⣀⣈⣐⣙⣲⢤⠩⠝⠒⣉⠱⢤⣗⢃⠰⢇⡒⠌⠄⠡⡑⣞⠔⡩⡍⠶⣒⣣⢰⠐⣜⠸⢽⣃⢭⢏"
                   "⡀⢁⠂⢸⣯⠟⢜⣵⣿⣿⣿⠻⢿⣿⡷⢸⣿⣿⢣⣿⣿⣿⣿⣿⣿⡹⣿⡏⠻⠹⡛⣿⣿⣿⣿⡿⠿⣿⣿⣶⣶⣶⣶⣾⣶⣥⣬⣭⣤⣤⣙⣊⣲⡝⣐⣛⡈⠊⢓⡄⢆⡣⣌⣬⡵"
                   "⢤⠈⠇⣿⢻⣴⡸⡀⠀⡀⠀⠀⠀⠀⠉⠁⢿⣿⠸⣛⡿⢿⣿⣿⣿⣇⣿⣇⣷⡇⢃⢿⣿⣿⣿⡇⡇⢹⣿⣿⣿⣿⣿⡿⣸⡿⣻⣯⢻⣿⣿⢛⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣶⣿⣷"
                   "⢈⡉⢤⣿⣾⣿⡇⣇⠀⢹⣿⣷⣤⣤⡀⠀⠘⡇⠀⠀⠙⢷⣎⡿⣿⣿⡘⡧⣿⣿⣦⢸⣿⣿⣿⡇⣿⡌⢿⣿⣿⣿⣿⣧⣿⢹⣿⣿⡎⣿⣿⢸⡸⣿⣿⣿⣿⣿⡘⣿⣿⢸⣿⣿⣿"
                   "⠨⢌⢸⣇⣿⣿⡇⣿⣆⠈⣿⣿⣿⣿⡿⠇⢠⠀⢀⠀⠀⠀⠨⣵⣾⣿⣧⠃⣿⣿⣿⣎⢿⣿⣿⣿⢹⣏⡘⣿⣿⣿⡿⢸⣿⣾⣽⣿⣗⢻⣿⢸⣥⢿⣿⣿⣿⣿⢀⣿⢃⣿⣿⣿⣧"
                   "⡐⢈⢸⣿⣿⣿⣷⢹⣿⡧⠙⣿⣿⣿⣷⡀⣜⡄⠘⠃⡠⠂⠀⠘⣿⣿⣿⣧⢹⣿⣿⣿⡜⡙⢿⣿⡎⣿⡖⢸⣿⣿⡇⣧⣽⣯⣭⣿⣿⡆⣿⡏⣿⣎⣿⣿⣿⣿⢨⠘⣼⣿⣿⣿⡷"
                   "⢈⡥⣾⣿⣿⣿⣿⣇⢻⣶⣶⣴⣛⣿⣿⣷⣙⠷⣭⣽⣾⠆⣰⣷⣽⣿⣿⣿⣿⣿⣿⣿⣿⡜⢨⡻⣿⢸⣿⣆⢹⣿⢹⡿⠿⠿⠛⠛⠋⠘⠘⡇⢿⣿⡜⣿⣿⣿⠰⢱⣿⣿⣿⣿⠃"
                   "⢋⠀⣿⢹⣿⣿⣿⡟⣎⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠻⣮⡃⢻⣿⠅⠙⠀⢀⣀⣀⣀⠀⠀⠀⠀⠙⠀⠀⠈⠘⣿⣿⢀⣿⣿⣿⣿⣿⢏"
                   "⣄⢻⣿⡇⠙⣿⣿⣧⢢⡀⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣷⣿⣿⣯⣶⣾⣿⣿⣿⣿⣿⣿⣄⠠⢸⠀⠀⣠⠀⠠⠀⣈⢧⣾⣿⣿⣿⣿⣟⠆"
                   "⠲⣸⣇⡇⠀⠎⠻⣿⣧⠻⣶⣌⣻⣿⣿⣿⣿⣿⣿⣿⣿⣽⣿⡿⣿⣻⣿⣿⣿⣿⣿⣿⣿⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⢤⣬⣄⡈⠁⡠⠃⠀⢁⣾⣿⣿⣿⣿⣿⡿⠢"
                   "⡻⢿⣿⣥⣬⣿⠥⠬⣻⣷⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣮⣟⣿⣿⣿⣯⣟⡿⣿⣿⣟⣯⣿⣿⣾⣝⣿⣿⣿⣿⣿⣿⣿⣿⣦⣉⣟⣚⡙⠛⠛⠛⡛⣤⢏⣾⣿⣿⣿⣿⣿⣿⡟⠥"
                   "⣭⣀⡀⠈⣉⠉⡉⠙⠛⠛⠒⠛⠟⠛⠿⠿⠿⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⢷⣾⣽⣻⣿⣽⣿⡿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡿⠷⡾⡿⣣⣿⣿⢿⣿⣿⣿⣿⣿⣟⡘"
                   "⣚⠓⣦⠼⢢⠅⠮⡡⣞⡤⡘⢆⡐⢠⠐⢄⡀⢠⢀⢠⠀⠀⠀⢈⡠⡉⠉⠉⠉⠙⠛⠒⠚⠛⠟⠛⠾⠭⠽⠿⣿⣿⣿⣿⣿⣿⣿⠿⠫⣗⣩⣣⣞⣵⣿⣟⣳⣿⣿⣿⣿⢿⣼⢠⢃"
                   "⢇⡽⢊⢮⢳⠝⠲⢣⠖⠶⠮⡘⠴⣠⣉⡐⢦⡄⣋⠈⠋⣒⡬⢐⠸⢡⣲⡉⢖⠀⠘⣄⢊⡰⢄⢠⠀⢤⠐⡠⢀⡀⠀⢈⡁⠉⠉⡉⠉⡉⠓⠒⠛⠛⠿⠻⠿⠿⠿⠿⣷⣛⣿⠅⢺"
                   "⣱⠪⡽⢾⡫⢅⣏⠳⠌⡹⠩⡹⠄⢔⡈⢷⣃⠸⣮⠴⠾⠠⣉⠖⢣⣢⡁⠏⠡⡈⢅⡰⠉⡱⢁⠂⠩⢞⠈⡙⢂⠒⠡⠉⡙⣉⡄⠑⡌⣌⠁⡃⡀⢄⠠⡡⢤⢐⠠⢠⡀⣐⣤⠊⡰")))
    (propertize (string-join banner "\n") 'face '+dashboard-banner)))
(setq +dashboard-ascii-banner-fn #'my-weebery-is-always-greater)

(add-to-list 'exec-path (expand-file-name "~/.emacs.d/bin"))
(setq shell-file-name "C:/msys64/usr/bin/bash.exe")
(setq explicit-shell-file-name "C:/Program Files/PowerShell/7/pwsh.exe")

(setq-default fill-column 80)
(setq default-frame-alist
      (append '((vertical-scroll-bars . nil))
              (if (string= (system-name) "DESKTOP-PP099OG")
                  ;; Desktop
                  '((top . 5) (left . 0) (height . 47) (width . 189))
                ;; Default/Laptop
                '((top . 7) (left . 0) (height . 47) (width . 100)))))

(setq doom-font (font-spec :family "JetBrainsMono NFM Light" :size 16 :weigth 'semi-bold)
      doom-variable-pitch-font (font-spec :family "JetBrainsMono NFM Light" :size 18)
      doom-big-font (font-spec :family "JetBrainsMono NFM Light" :size 20))
(after! doom-themes
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t))
(custom-set-faces!
  '(font-lock-comment-face :weight bold)
  '(font-lock-keyword-face :weight bold))

(after! lsp-mode
  ;; First, explicitly disable digestif by setting its command to nil
  (setq lsp-latex-server-command nil)

  ;; Tell LSP to forget about digestif entirely
  (setq lsp-disabled-clients '(digestif))

  ;; Now set up texlab as the LaTeX language server
  (setq lsp-tex-server 'texlab)
  (setq lsp-latex-server 'texlab)

  ;; Configure texlab with full settings
  (setq lsp-texlab-server-command "texlab")
  (setq lsp-texlab-build-executable "latexmk")
  (setq lsp-texlab-build-args '("-pdf" "-interaction=nonstopmode" "-synctex=1")))

(use-package! treemacs
  ;; :init, not :config: treemacs reads its saved projects while it loads. If a project
  ;; folder is missing, the default `ask' prompt blocks a daemon before its server starts.
  :init
  (setq treemacs-position 'right
        treemacs-missing-project-action 'remove))

;; Linting
(use-package! rainbow-delimiters
  :hook (emacs-lisp-mode . rainbow-delimiters-mode))
(add-hook 'emacs-lisp-mode-hook #'flycheck-mode)
(setq flycheck-emacs-lisp-load-path 'inherit)

;; Structural editing
(add-hook 'emacs-lisp-mode-hook #'lispy-mode)

;; QoL
(add-hook 'emacs-lisp-mode-hook #'eldoc-mode)
(add-hook 'emacs-lisp-mode-hook #'hl-line-mode)

;; Better eval feedback
(setq eval-expression-print-length nil
      eval-expression-print-level nil)

;; Parenthesis feedback
(after! smartparens
  (add-hook! 'emacs-lisp-mode-hook #'show-smartparens-mode)
  (setq sp-show-pair-delay 0))

(use-package! pdf-view
  :hook (pdf-tools-enabled . pdf-view-midnight-minor-mode)
  :hook (pdf-tools-enabled . hide-mode-line-mode)
  :config
  (setq pdf-view-midnight-colors '("#530000" . "#e2cdaf")))

(setq reftex-default-bibliography "~/Documents/Latex/")
(use-package! lsp-ltex
  :hook (LaTeX-mode . lsp)         ;; Enable LSP in AUCTeX's LaTeX-mode
  :custom
  (lsp-ltex-language "en-US"))

(after! tex-mode
  (add-to-list 'major-mode-remap-alist '(latex-mode . LaTeX-mode)))

(map! :after latex
      :map LaTeX-mode-map
      :localleader
      "l" #'latex-preview-pane-mode)

;; This prevents the built-in latex-mode from loading
(setq auto-mode-alist (rassq-delete-all 'latex-mode auto-mode-alist))

;; This ensures AUCTeX's LaTeX-mode is running for .tex files
;; For extra certainty, we can also handle related file extensions
(dolist (pattern '("\\.tex\\'" "\\.ltx\\'" "\\.dtx\\'" "\\.ins\\'"))
  (add-to-list 'auto-mode-alist `(,pattern . LaTeX-mode)))

(after! org
  (setq org-directory (expand-file-name "~/org/")
        org-clock-sound (expand-file-name "~/Music/orgclock.wav"))
  
  (setq org-hide-emphasis-markers t
        org-src-fontify-natively t
        org-src-window-setup 'current-window)

  (add-hook! 'org-mode-hook #'auto-fill-mode)
  (require 'org-habit)
  
  (add-hook! 'org-src-mode-hook
             (lambda ()
               (flycheck-mode -1))))

(after! org
  (setq org-agenda-files '("c:/Users/Job_man/org/agenda/" "c:/src/LearnCpp/progress.org"))
  (setq org-agenda-show-future-repeats nil)
  (put 'org-agenda-files 'customized-value nil)
  
  (setq org-priority-faces '((?A :foreground "#ff6c6b" :weight bold)
                             (?B :foreground "#fca503" :weight bold)
                             (?C :foreground "#fcec03" :weight bold))
        org-agenda-block-separator 8411)
  
  (setq org-agenda-custom-commands
        '(("v" "A stylized agenda view"
           ((tags "PRIORITY=\"A\"-habit"
                  ((org-agenda-skip-function '(org-agenda-skip-entry-if 'todo 'done))
                   (org-agenda-overriding-header "High-priority tasks:")
                   (org-agenda-files (remove "c:/Users/Job_man/org/agenda/todo.org"
                                             (org-agenda-files)))))
            (tags "PRIORITY=\"B\"-habit"
                  ((org-agenda-skip-function '(org-agenda-skip-entry-if 'todo 'done))
                   (org-agenda-overriding-header "Medium-priority tasks:")
                   (org-agenda-files (remove "c:/Users/Job_man/org/agenda/todo.org"
                                             (org-agenda-files)))))
            (tags "PRIORITY=\"C\"-habit"
                  ((org-agenda-skip-function '(org-agenda-skip-entry-if 'todo 'done))
                   (org-agenda-overriding-header "Low-priority tasks:")
                   (org-agenda-files (remove "c:/Users/Job_man/org/agenda/todo.org"
                                             (org-agenda-files)))))
            (agenda "")
            (alltodo ""))))))

(after! org
  (require 'org-roam-protocol)
  (setq org-roam-directory "~/org/roam/"
        org-roam-graph-viewer "c:/Program Files/BraveSoftware/Brave-Browser/Application/brave.exe"
        ;;org-roam-graph-executable "c:/Program Files/Graphviz/bin/dot.exe"))
        org-roam-graph-executable "c:/msys64/ucrt64/bin/dot.exe"
        org-roam-graph-link-hidden-types '("file" "https" "http" "fuzzy")))

(use-package! websocket
    :after org-roam)

(use-package! org-roam-ui
    :after org-roam 
    :config
    (setq org-roam-ui-sync-theme t
          org-roam-ui-follow t
          org-roam-ui-update-on-save t
          org-roam-ui-open-on-start t))

(after! org-roam
  ;; C++ topic notes for C:/src/LearnCpp. The link to the C++ note lets the tutor find them.
  (add-to-list 'org-roam-capture-templates
               '("c" "C++ topic" plain
                 "* Summary\n%?\n\n* Example\n#+begin_src cpp\n\n#+end_src\n\n* Traps\n\n* Links\n- [[id:e5c495da-faa6-430e-8d5e-fbf999cad4e5][C++]]\n"
                 :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org"
                                    "#+TITLE: ${title}\n#+AUTHOR: Matros Oskal\n")
                 :unnarrowed t)
               t))

(after! org
  (require 'org-download)
  (add-hook 'dired-mode-hook 'org-download-enable)
  (setq-default org-download-method 'directory
                org-download-image-dir "~/Pictures/"
                org-download-heading-lvl nil))

(after! org
  (setq org-default-notes-file "~/org/notes.org")
  (setq +org-capture-todo-file "~/org/agenda/todo.org"))

(map! "Ø" #'evil-multiedit-toggle-or-restrict-region)

(setenv "LANG" "en_US")
(setenv "DICPATH" "C:/Dictionaries/")

(setq ispell-program-name "hunspell")
(setq ispell-hunspell-dict-paths-alist
      '(("en_US" "C:/Dictionaries/en_US.aff")))
(setq ispell-local-dictionary "en_US")
(setq ispell-local-dictionary-alist
      '(("en_US" "[[:alpha:]]" "[^[:alpha:]]" "[']" nil ("-d" "en_US") nil utf-8)))

(after! writegood-mode
  (defun my/writegood-in-org-code-p (pos)
    "Return non-nil when POS is in Org code, verbatim text or a block."
    (seq-some (lambda (face) (memq face '(org-code org-verbatim org-block)))
              (ensure-list (get-text-property pos 'face))))

  ;; Replaces the writegood function: skip duplicates in code, keep them in prose.
  (defun writegood-duplicates-font-lock-keywords ()
    `((,writegood-duplicates-font-lock-keywords-regexp
       0 (unless (my/writegood-in-org-code-p (match-beginning 0))
           '(face writegood-duplicates-face help-echo ,writegood-duplicates-tooltip))
       prepend))))

;; GNU as for MIPS uses # for comments. A ; separates two statements.
(setq-hook! 'asm-mode-hook asm-comment-char ?#)
(font-lock-add-keywords 'asm-mode '(("\\$[[:alnum:]]+" . font-lock-variable-name-face)))

(defun my/psx-run-emulator ()
  "Run the project's PS-EXE in PCSX-Redux with the GDB server and the debugger on."
  (interactive)
  (let* ((root (or (doom-project-root) default-directory))
         (exe (car (directory-files root t "\\.ps-exe\\'"))))
    (unless exe
      (user-error "No .ps-exe file in %s. Build the project first" root))
    (when-let* ((old (get-process "pcsx-redux")))
      (when (process-live-p old)
        ;; The launcher starts pcsx-redux.main as a child, so stop the whole process tree.
        (call-process "taskkill" nil nil nil "/T" "/F" "/PID" (number-to-string (process-id old))))
      (delete-process old))
    (when (ignore-errors (delete-process (make-network-process :name "psx-port-check"
                                                               :host "localhost" :service 3333))
                         t)
      (user-error "Port 3333 is in use. Close the other PCSX-Redux first"))
    ;; The crash reporter writes .sentry-native into the working folder, so keep it out of projects.
    (let ((default-directory "C:/tools/pcsx-redux/"))
      (start-process "pcsx-redux" "*pcsx-redux*" "C:/tools/pcsx-redux/pcsx-redux.exe"
                     "-exe" exe "-run" "-gdb" "-debugger" "-interpreter"))
    (message "PCSX-Redux started with %s" (file-name-nondirectory exe))))

(after! dape
  (add-to-list 'dape-configs
               '(pcsx-redux
                 modes (c-mode c-ts-mode asm-mode)
                 ensure dape-ensure-command
                 command "gdb-multiarch"
                 ;; The emulator runs this BIOS. Its symbols let gdb step over BIOS calls without warnings.
                 command-args ("--interpreter=dap"
                               "-ex" "add-symbol-file C:/tools/pcsx-redux/openbios.elf")
                 command-cwd dape-command-cwd
                 continue-after-attach t
                 :request "attach"
                 :program (car (directory-files (dape-cwd) t "\\.elf\\'"))
                 :target "localhost:3333"))

  ;; PCSX-Redux keeps running when gdb connects, but gdb reports a stop with
  ;; reason "attach". Replace that stale stop with a continue, so gdb and dape agree.
  (cl-defmethod dape-handle-event :around (conn (_event (eql stopped)) body)
    (if (and (plist-get (dape--config conn) 'continue-after-attach)
             (equal (plist-get body :reason) "attach"))
        (let ((thread (list :threadId (plist-get body :threadId))))
          (dape-request conn :continue thread
                        (lambda (_body error)
                          (unless error
                            (dape-handle-event conn 'continued
                                               (append thread '(:allThreadsContinued t)))))))
      (cl-call-next-method))))

(use-package! projectile
  :config
  (projectile-mode 1))

;; Doom sets MSYS_NO_PATHCONV for Git Bash. MSYS2 bash obeys it too, so make then passes
;; paths like /c/src to native gcc and ld. MSYS2_ARG_CONV_EXCL already protects fd.
(after! projectile
  (setenv "MSYS_NO_PATHCONV" nil))
