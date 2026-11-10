org-mode


(ttl & "#+title: " p n "#+author: " p n "#+language: " p n n)
(qt & "#+begin_quote" n> r> n> "#+end_quote")
(exmpl & "#+begin_example" n> r> n> "#+end_example")
(cntr & "#+begin_center" n> r> n> "#+end_center")
(comm & "#+begin_comment" n> r> n> "#+end_comment")
(vrs & "#+begin_verse" n> r> n> "#+end_verse")
(src & "#+begin_src " p n r n "#+end_src" :post (org-edit-src-code))
(rst & "#+begin_src restclient" p n r n "#+end_src" :post (org-edit-src-code))
(elsp & "#+begin_src emacs-lisp" n r n "#+end_src" :post (org-edit-src-code))
(readonly ":tangle yes :tangle-mode (identity #o444) :mkdirp yes" n)
(oxhugo & ":PROPERTIES:"  n ":EXPORT_FILE_NAME: " (p "Simple Filename") n ":EXPORT_DATE: " (format-time-string "%Y-%m-%d") n ":EXPORT_HUGO_DRAFT: false" n ":END:")
(readmecollapse  "*** " (p "Heading") n "#+HTML: <details> <summary> " (p "sub-heading")  " </summary>" n (r> "link or any comments") n n "#+HTML: </details>" n)

;; latex setup files
(techreport & "#+SETUPFILE: /home/rkiggen/.config/emacs/publishing/latex/technical-report.setup" n)	

(busproposal & "#+SETUPFILE: /home/rkiggen/.config/emacs/publishing/latex/business-proposal.setup" n
             "#+LATEX_HEADER: \\renewcommand{\\ProposalClient}{Example Customer}" n
             "#+LATEX_HEADER: \\renewcommand{\\ProposalVersion}{1.0}" n
             "#+LATEX_HEADER: \\renewcommand{\\ProposalValidity}{30 November 2026}")

(techmanual & "#+SETUPFILE: /home/rkiggen/.config/emacs/publishing/latex/technical-manual.setup" n
            "#+LATEX_CLASS: technical-manual" n
            "#+LATEX_CLASS_OPTIONS: [a4paper,11pt,oneside,open=any,parskip=half]" n
            "#+OPTIONS: toc:2 num:t" n
            "#+LATEX_HEADER: \\renewcommand{\\ManualSubtitle}{Installation, configuration and operations guide}" n
            "#+LATEX_HEADER: \\renewcommand{\\ManualVersion}{1.2}" n
            "#+LATEX_HEADER: \\renewcommand{\\ManualDocumentId}{DOC-OPS-001}" n
            "#+LATEX_HEADER: \\renewcommand{\\ManualClassification}{INTERNAL TECHNICAL DOCUMENTATION}" n
            "# Optional: uncomment and set a logo path relative to the directory from which" n
            "# XeLaTeX runs. Keep the image alongside the manual or in a shared assets folder." n
            "# #+LATEX_HEADER: \\renewcommand{\\ManualLogo}{assets/company-logo.pdf}")

;; taken from https://github.com/minad/tempel/blob/5b09f612cfd805dba5e90bf06580583cab045499/README.org#template-file-format
(caption & "#+caption: ")
(drawer & ":" p ":" n r ":end:")
(begin & "#+begin_" (s name) n r n "#+end_" name)
(quote & "#+begin_quote" n> r> n "#+end_quote")
(sidenote & "#+begin_sidenote" n> r> n "#+end_sidenote")
(marginnote & "#+begin_marginnote" n> r> n "#+end_marginnote")
(example & "#+begin_example" n> r> n "#+end_example")
(center & "#+begin_center" n> r> n "#+end_center")
(ascii & "#+begin_export ascii" n> r> n "#+end_export")
(html & "#+begin_export html" n> r> n "#+end_export")
(latex & "#+begin_export latex" n> r> n "#+end_export")
(comment & "#+begin_comment" n> r> n "#+end_comment")
(verse & "#+begin_verse" n> r> n "#+end_verse")
(gnuplot & "#+begin_src gnuplot :var data=" (p "table") " :file " (p "plot.png") n r n "#+end_src" :post (org-edit-src-code))
(elisp & "#+begin_src emacs-lisp" n r n "#+end_src" :post (org-edit-src-code))
(inlsrc "src_" p "{" q "}")
(title & "#+title: " p n "#+author: " p n "#+language: " p n n)


