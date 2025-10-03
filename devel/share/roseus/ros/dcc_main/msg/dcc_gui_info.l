;; Auto-generated. Do not edit!


(when (boundp 'dcc_main::dcc_gui_info)
  (if (not (find-package "DCC_MAIN"))
    (make-package "DCC_MAIN"))
  (shadow 'dcc_gui_info (find-package "DCC_MAIN")))
(unless (find-package "DCC_MAIN::DCC_GUI_INFO")
  (make-package "DCC_MAIN::DCC_GUI_INFO"))

(in-package "ROS")
;;//! \htmlinclude dcc_gui_info.msg.html


(defclass dcc_main::dcc_gui_info
  :super ros::object
  :slots (_button _GestureFileName _VisualizerFileName _ParticipantNumber _FileNamePlayback _FileNameVisualizerPlayback _FileNameGesturePlayback ))

(defmethod dcc_main::dcc_gui_info
  (:init
   (&key
    ((:button __button) "")
    ((:GestureFileName __GestureFileName) "")
    ((:VisualizerFileName __VisualizerFileName) "")
    ((:ParticipantNumber __ParticipantNumber) "")
    ((:FileNamePlayback __FileNamePlayback) "")
    ((:FileNameVisualizerPlayback __FileNameVisualizerPlayback) "")
    ((:FileNameGesturePlayback __FileNameGesturePlayback) "")
    )
   (send-super :init)
   (setq _button (string __button))
   (setq _GestureFileName (string __GestureFileName))
   (setq _VisualizerFileName (string __VisualizerFileName))
   (setq _ParticipantNumber (string __ParticipantNumber))
   (setq _FileNamePlayback (string __FileNamePlayback))
   (setq _FileNameVisualizerPlayback (string __FileNameVisualizerPlayback))
   (setq _FileNameGesturePlayback (string __FileNameGesturePlayback))
   self)
  (:button
   (&optional __button)
   (if __button (setq _button __button)) _button)
  (:GestureFileName
   (&optional __GestureFileName)
   (if __GestureFileName (setq _GestureFileName __GestureFileName)) _GestureFileName)
  (:VisualizerFileName
   (&optional __VisualizerFileName)
   (if __VisualizerFileName (setq _VisualizerFileName __VisualizerFileName)) _VisualizerFileName)
  (:ParticipantNumber
   (&optional __ParticipantNumber)
   (if __ParticipantNumber (setq _ParticipantNumber __ParticipantNumber)) _ParticipantNumber)
  (:FileNamePlayback
   (&optional __FileNamePlayback)
   (if __FileNamePlayback (setq _FileNamePlayback __FileNamePlayback)) _FileNamePlayback)
  (:FileNameVisualizerPlayback
   (&optional __FileNameVisualizerPlayback)
   (if __FileNameVisualizerPlayback (setq _FileNameVisualizerPlayback __FileNameVisualizerPlayback)) _FileNameVisualizerPlayback)
  (:FileNameGesturePlayback
   (&optional __FileNameGesturePlayback)
   (if __FileNameGesturePlayback (setq _FileNameGesturePlayback __FileNameGesturePlayback)) _FileNameGesturePlayback)
  (:serialization-length
   ()
   (+
    ;; string _button
    4 (length _button)
    ;; string _GestureFileName
    4 (length _GestureFileName)
    ;; string _VisualizerFileName
    4 (length _VisualizerFileName)
    ;; string _ParticipantNumber
    4 (length _ParticipantNumber)
    ;; string _FileNamePlayback
    4 (length _FileNamePlayback)
    ;; string _FileNameVisualizerPlayback
    4 (length _FileNameVisualizerPlayback)
    ;; string _FileNameGesturePlayback
    4 (length _FileNameGesturePlayback)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _button
       (write-long (length _button) s) (princ _button s)
     ;; string _GestureFileName
       (write-long (length _GestureFileName) s) (princ _GestureFileName s)
     ;; string _VisualizerFileName
       (write-long (length _VisualizerFileName) s) (princ _VisualizerFileName s)
     ;; string _ParticipantNumber
       (write-long (length _ParticipantNumber) s) (princ _ParticipantNumber s)
     ;; string _FileNamePlayback
       (write-long (length _FileNamePlayback) s) (princ _FileNamePlayback s)
     ;; string _FileNameVisualizerPlayback
       (write-long (length _FileNameVisualizerPlayback) s) (princ _FileNameVisualizerPlayback s)
     ;; string _FileNameGesturePlayback
       (write-long (length _FileNameGesturePlayback) s) (princ _FileNameGesturePlayback s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _button
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _button (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _GestureFileName
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _GestureFileName (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _VisualizerFileName
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _VisualizerFileName (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _ParticipantNumber
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ParticipantNumber (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _FileNamePlayback
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _FileNamePlayback (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _FileNameVisualizerPlayback
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _FileNameVisualizerPlayback (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _FileNameGesturePlayback
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _FileNameGesturePlayback (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get dcc_main::dcc_gui_info :md5sum-) "17e31cf0b24e8bdeb4b5d521a4527ce5")
(setf (get dcc_main::dcc_gui_info :datatype-) "dcc_main/dcc_gui_info")
(setf (get dcc_main::dcc_gui_info :definition-)
      "string button
string GestureFileName
string VisualizerFileName
string ParticipantNumber
string FileNamePlayback
string FileNameVisualizerPlayback
string FileNameGesturePlayback

")



(provide :dcc_main/dcc_gui_info "17e31cf0b24e8bdeb4b5d521a4527ce5")


