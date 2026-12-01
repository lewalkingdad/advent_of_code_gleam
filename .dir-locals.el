;;; Directory Local Variables            -*- no-byte-compile: t -*-
;;; For more information see (info "(emacs) Directory Variables")

((gleam-ts-mode
  . ((eglot-server-programs . ((gleam-ts-mode . ("gleam" "lsp"))))
     ;; Matches `gleam format' (2 spaces, no tabs); mirrors .editorconfig.
     (gleam-ts-indent-offset . 2)
     (indent-tabs-mode . nil)
     (fill-column . 80)
     (eval . (eglot-ensure)))))
