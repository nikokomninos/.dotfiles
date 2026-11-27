;; Appearance Settings / Original DOOM Settings

(setq doom-font (font-spec :family "JetBrainsMono Nerd Font Mono" :size 13))
(after! doom-themes
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t))
(custom-set-faces!
  '(font-lock-comment-face :slant italic)
  '(font-lock-string-face :slant italic))
(setq display-line-numbers-type 'relative)
(setq doom-theme 'vague)
(setq doom-modeline-height 30)
(setq doom-modeline-major-mode-icon t)
;;(setq fancy-splash-image "~/.config/doom/emacs.png")


;; Package Requires and Initializations



;; General Hooks and Overrides

(add-hook 'doc-view-mode-hook 'pdf-tools-install)
(add-hook 'pdf-view-mode-hook 'pdf-view-midnight-minor-mode)
(remove-hook 'doom-first-input-hook #'evil-snipe-mode)
(setq-default tab-width 2)
(map! :n "C-w v" #'+evil/window-vsplit-and-follow)
(map! :n "C-w s" #'+evil/window-split-and-follow)


;; LSP

(add-hook 'java-ts-mode-hook 'lsp)
(setq corfu-auto t
      corfu-auto-delay 0.0  ; Set to 0.0 or a small value like 0.1
      corfu-auto-prefix 1)   ; Minimum prefix length for auto-completion


;; MacOS Settings

(setq default-frame-alist '((undecorated-round . t)))
(menu-bar-mode 0)


;; LaTeX Settings

(setq TeX-PDF-mode t)
(cl-pushnew "/Library/TeX/texbin" exec-path :test #'equal)
(setq +latex-viewers '(pdf-tools))
(setenv "PATH" (concat (getenv "PATH") ":/Library/TeX/texbin/"))
(setq exec-path (append exec-path '("/Library/TeX/texbin/")))


;; Org Mode Settings

(setq org-directory "~/Documents/org")
(setq org-agenda-files (list org-directory))
(setq org-agenda-custom-commands
      '(("c" "Weekly calendar + tasks + homework"
         ((agenda ""
                  ((org-agenda-span 'week)
                   (org-agenda-start-on-weekday nil)
                   (org-agenda-overriding-header "Weekly Agenda")))
          (tags-todo "task"
                     ((org-agenda-overriding-header "Tasks")))
          (tags-todo "homework"
                     ((org-agenda-overriding-header "Homework")))))))
(setq org-hide-emphasis-markers t)
(setq org-agenda-include-diary t)
(setq org-log-done 'time)


;; Keep desktop capture destinations and prompts aligned with Bloom.
(after! org
  (setq org-capture-templates
        '(("j" "Journal Entry" entry
           (file+olp+datetree "~/Documents/org/journal.org")
           "* %U %?\n")
          ("t" "Todo" entry
           (file+olp "~/Documents/org/tasks.org" "Todo")
           "* TODO %^{Task} :todo:\n%?\n")
          ("h" "Homework" entry
           (file+olp "~/Documents/org/tasks.org" "Homework")
           "* TODO %^{Homework} :homework:\n%?\n")
          ("n" "Note" entry
           (file "~/Documents/org/keep.org")
           "* %^{Title}\n%?\n"
           :prepend t)
          ("e" "Event" entry
           (file+olp "~/Documents/org/calendar.org" "Events")
           "* %^{Event} :event:\n%?\n")
          ("p" "Payment" entry
           (file+olp "~/Documents/org/calendar.org" "Payments")
           "* %^{Payment} :payment:\n%?\n")
          ("b" "Birthday" entry
           (file+olp "~/Documents/org/calendar.org" "Birthdays")
           "* %^{Person}'s Birthday :birthday:\n%?\n")
          ("r" "Reminder" entry
           (file+olp "~/Documents/org/calendar.org" "Reminders")
           "* %^{Reminder} :reminder:\n%?\n"))))

;; Custom Keybindings

(map! :leader
      :desc "Fuzzy find file"
      "f z" #'fzf-find-file-in-dir)

(map! :leader
      :desc "+format:buffer"
      "b f" #'+format/buffer)

;; Shared budget commands (also loaded by Termux Emacs).
(after! org
  (load (expand-file-name "budget-tools/budget.el" org-directory) nil t))
(map! :leader
      (:prefix ("B" . "budget")
       :desc "Open budget" "b" #'nk-budget-open
       :desc "Spend" "s" #'nk-budget-spend
       :desc "Add money" "a" #'nk-budget-add
       :desc "Recalculate" "r" #'nk-budget-recalculate))
