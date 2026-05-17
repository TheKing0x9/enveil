(declare-project
  :name "enveil"
  :description ```A small utility to launch an application within a predefined environment ```
  :author ```TheKing0x9```
  :dependencies @["spork" "janet-dotenv"]
  :version "1.0.0")

(declare-executable
  :name "enveil"
  :entry "enveil/init.janet")
