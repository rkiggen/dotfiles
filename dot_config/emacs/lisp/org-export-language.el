;;; Multilingual Org → PDF export
;;
;; In the Org file:
;;   #+title_en: …      #+subtitle_en: …
;;   #+title_nl: …      #+subtitle_nl: …
;; and tag the language-specific headings with :en: or :nl:.
;; Untagged headings are left out once a language is chosen, so tag every
;; top-level heading (a heading can carry both tags if it's shared).

(defun rk/org-export-languages ()
  "Return the languages that have a #+TITLE_<lang> keyword in this buffer."
  (let ((case-fold-search t)
        langs)
    (save-excursion
      (goto-char (point-min))
      (while (re-search-forward "^[ \t]*#\\+title_\\([[:alnum:]-]+\\):" nil t)
        (push (downcase (match-string-no-properties 1)) langs)))
    (delete-dups (nreverse langs))))

(defun rk/org-export-keyword (name lang)
  "Return the value of #+NAME_LANG in this buffer, or nil."
  (let ((key (upcase (format "%s_%s" name lang))))
    (cadr (assoc key (org-collect-keywords (list key))))))

(defun rk/org-export-pdf-language (lang)
  "Export the current Org buffer to PDF in language LANG.
LANG and the keyword names are case-insensitive (en/EN, #+title_nl/#+TITLE_NL).
Uses #+TITLE_<LANG> and #+SUBTITLE_<LANG> as title and subtitle,
exports only subtrees tagged LANG (in lower or upper case), sets #+LANGUAGE to LANG and
writes <file>-<LANG>.pdf.  The Org file itself is not changed:
the keywords are replaced in Org's temporary export copy."
  (interactive
   (let ((langs (rk/org-export-languages)))
     (unless langs
       (user-error "No #+TITLE_<lang> keywords found in this buffer"))
     (list (let ((completion-ignore-case t))
             (completing-read "Export language: " langs nil t nil nil (car langs))))))
  (setq lang (downcase lang))
  (let* ((title    (rk/org-export-keyword "title" lang))
         (subtitle (rk/org-export-keyword "subtitle" lang))
         (outfile  (org-export-output-file-name (format "-%s.tex" lang)))
         (org-export-before-processing-functions
          (cons (lambda (_backend)
                  (rk/org-export--set-keywords
                   `(("title"       . ,title)
                     ("subtitle"    . ,subtitle)
                     ;; Tags are case-sensitive in Org: accept :nl: and :NL:.
                     ("select_tags" . ,(format "%s %s" lang (upcase lang)))
                     ("language"    . ,lang))))
                org-export-before-processing-functions)))
    (unless title
      (message "No #+TITLE_%s found; keeping the default #+TITLE" (upcase lang)))
    (org-export-to-file 'latex outfile nil nil nil nil nil
      (lambda (file) (org-latex-compile file)))))

(defun rk/org-export--set-keywords (keywords)
  "Replace in-buffer keywords with KEYWORDS, an alist of (NAME . VALUE).
Entries whose VALUE is nil are left as they are."
  (let ((case-fold-search t))
    (save-excursion
      (pcase-dolist (`(,name . ,value) keywords)
        (when value
          (goto-char (point-min))
          ;; Remove existing #+NAME: lines (not #+NAME_xx:).
          (while (re-search-forward
                  (format "^[ \t]*#\\+%s:.*\n?" (regexp-quote name)) nil t)
            (replace-match ""))
          (goto-char (point-min))
          (insert (format "#+%s: %s\n" name value)))))))
