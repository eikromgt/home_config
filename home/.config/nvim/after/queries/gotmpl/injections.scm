;; extends

; Highlight HTML in Go templates: the gotmpl parser keeps tag markup as opaque
; `(text)` nodes, so inject the html parser over them.
; - `extends` merges with nvim-treesitter's own gotmpl injections instead of
;   replacing them.
; - `combined` parses all text regions as one html source, so a start tag and
;   its end tag still pair up when a {{ }} action sits between them.
((text) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined))
