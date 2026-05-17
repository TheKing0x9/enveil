(import spork/path)

(defn expand-user
  [path]
  (if (= (string/slice path 0 1) "~")
    (string/replace "~" (os/getenv "HOME") path) path))

(defn normalize-env-file
  [file]
  (if (= (path/ext file) ".env") file (string file ".env")))

(defn mode-selection-count
  [load? list? edit?]
  (count |(truthy? $) [load? list? edit?]))
