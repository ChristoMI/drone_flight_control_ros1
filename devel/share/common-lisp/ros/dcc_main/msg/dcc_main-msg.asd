
(cl:in-package :asdf)

(defsystem "dcc_main-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "dcc_gui_info" :depends-on ("_package_dcc_gui_info"))
    (:file "_package_dcc_gui_info" :depends-on ("_package"))
  ))