(import spork/argparse :prefix "")
(import spork/path)
(import janet-dotenv)
(import ./common)

(def- enveil-description
`A small utility to launch an application within a predefined environment
Usage:
    enveil [--list | --edit <name> | --load <name>...] [options]`)

(def- argparse-params
    [ enveil-description
   "edit" {:kind :option
           :short "e"
           :help "Edit the given .env file. Specify an editor using --editor option"}
   "editor" {:kind :option
             :help "Editor to launch for editing .env files"
             :default "xdg-open"}
   "list" {:kind :flag
           :short "l"
           :help "Lists all available .env files"}
   "load" {:kind :flag
           :help "Load the given .env file(s)"}
   "launch" {:kind :option
             :help "Application to launch with the environment"
             :default (os/getenv "SHELL")}
   :default {:kind :accumulate}])

(def- xdg-home (os/getenv "XDG_CONFIG_HOME" (common/expand-user "~/.config")))
(def- enveil-home (path/abspath (os/getenv "ENVEIL_HOME" (path/join xdg-home "env/"))))

(defn- handle-edit
  [file editor]
  (def file-path (path/join enveil-home (common/normalize-env-file file)))
  (def exit-code (os/execute [editor file-path] :p))
  (print "Process exited with exit code: " exit-code))

(defn- handle-load
  [envs launch]
  (def current-pwd (os/cwd))
  (os/cd enveil-home)
  (each env envs
    (def file-path (common/normalize-env-file env))
    (janet-dotenv/load-dotenv file-path true))
  (os/cd current-pwd)
  (def exit-code (os/execute (string/split " " launch) :p))
  (print "Process exited with exit code: " exit-code))

(defn main
  [& args]
  (if-not (os/stat enveil-home)
    (do
      (print "Cannot stat directory " enveil-home ". Creating a new directory")
      (os/mkdir enveil-home)))
  (def- env-files (filter |(= (path/ext $) ".env") (os/dir enveil-home)))

  (let [res (argparse ;argparse-params)]
    (unless res
      (os/exit 1))

    (def load? (get res "load" false))
    (def list? (get res "list" false))
    (def edit? (get res "edit" false))

    (if (> (common/mode-selection-count load? list? edit?) 1)
      (do
        (eprint "Error: Only one of load, list or edit can be used at a time. Exiting ...")
        (os/exit 1)))

    (cond
      load? (handle-load (res :default) (res "launch"))
      list? (do (print "Following .env files are present") (each e env-files (print e)))
      edit? (handle-edit (res "edit") (res "editor"))
      (do (print "Error: One of load, list or edit is needed. Exiting ...")
        (os/exit 1)))))
