(import ../enveil/common)
(use spork/test)

(start-suite "common")
(assert (= (common/normalize-env-file "dev") "dev.env"))
(assert (= (common/normalize-env-file "prod.env") "prod.env"))

(assert (= (common/mode-selection-count false false false) 0))
(assert (= (common/mode-selection-count true false false) 1))
(assert (= (common/mode-selection-count true true false) 2))

(assert (= (common/expand-user "/tmp/abc") "/tmp/abc"))
(assert (= (common/expand-user "~/abc") (string (os/getenv "HOME") "/abc")))
(end-suite)
