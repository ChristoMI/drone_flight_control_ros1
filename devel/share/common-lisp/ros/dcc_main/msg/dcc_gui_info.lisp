; Auto-generated. Do not edit!


(cl:in-package dcc_main-msg)


;//! \htmlinclude dcc_gui_info.msg.html

(cl:defclass <dcc_gui_info> (roslisp-msg-protocol:ros-message)
  ((button
    :reader button
    :initarg :button
    :type cl:string
    :initform "")
   (GestureFileName
    :reader GestureFileName
    :initarg :GestureFileName
    :type cl:string
    :initform "")
   (VisualizerFileName
    :reader VisualizerFileName
    :initarg :VisualizerFileName
    :type cl:string
    :initform "")
   (ParticipantNumber
    :reader ParticipantNumber
    :initarg :ParticipantNumber
    :type cl:string
    :initform "")
   (FileNamePlayback
    :reader FileNamePlayback
    :initarg :FileNamePlayback
    :type cl:string
    :initform "")
   (FileNameVisualizerPlayback
    :reader FileNameVisualizerPlayback
    :initarg :FileNameVisualizerPlayback
    :type cl:string
    :initform "")
   (FileNameGesturePlayback
    :reader FileNameGesturePlayback
    :initarg :FileNameGesturePlayback
    :type cl:string
    :initform ""))
)

(cl:defclass dcc_gui_info (<dcc_gui_info>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <dcc_gui_info>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'dcc_gui_info)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dcc_main-msg:<dcc_gui_info> is deprecated: use dcc_main-msg:dcc_gui_info instead.")))

(cl:ensure-generic-function 'button-val :lambda-list '(m))
(cl:defmethod button-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:button-val is deprecated.  Use dcc_main-msg:button instead.")
  (button m))

(cl:ensure-generic-function 'GestureFileName-val :lambda-list '(m))
(cl:defmethod GestureFileName-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:GestureFileName-val is deprecated.  Use dcc_main-msg:GestureFileName instead.")
  (GestureFileName m))

(cl:ensure-generic-function 'VisualizerFileName-val :lambda-list '(m))
(cl:defmethod VisualizerFileName-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:VisualizerFileName-val is deprecated.  Use dcc_main-msg:VisualizerFileName instead.")
  (VisualizerFileName m))

(cl:ensure-generic-function 'ParticipantNumber-val :lambda-list '(m))
(cl:defmethod ParticipantNumber-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:ParticipantNumber-val is deprecated.  Use dcc_main-msg:ParticipantNumber instead.")
  (ParticipantNumber m))

(cl:ensure-generic-function 'FileNamePlayback-val :lambda-list '(m))
(cl:defmethod FileNamePlayback-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:FileNamePlayback-val is deprecated.  Use dcc_main-msg:FileNamePlayback instead.")
  (FileNamePlayback m))

(cl:ensure-generic-function 'FileNameVisualizerPlayback-val :lambda-list '(m))
(cl:defmethod FileNameVisualizerPlayback-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:FileNameVisualizerPlayback-val is deprecated.  Use dcc_main-msg:FileNameVisualizerPlayback instead.")
  (FileNameVisualizerPlayback m))

(cl:ensure-generic-function 'FileNameGesturePlayback-val :lambda-list '(m))
(cl:defmethod FileNameGesturePlayback-val ((m <dcc_gui_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dcc_main-msg:FileNameGesturePlayback-val is deprecated.  Use dcc_main-msg:FileNameGesturePlayback instead.")
  (FileNameGesturePlayback m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <dcc_gui_info>) ostream)
  "Serializes a message object of type '<dcc_gui_info>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'button))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'button))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'GestureFileName))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'GestureFileName))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'VisualizerFileName))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'VisualizerFileName))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ParticipantNumber))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ParticipantNumber))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'FileNamePlayback))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'FileNamePlayback))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'FileNameVisualizerPlayback))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'FileNameVisualizerPlayback))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'FileNameGesturePlayback))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'FileNameGesturePlayback))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <dcc_gui_info>) istream)
  "Deserializes a message object of type '<dcc_gui_info>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'button) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'button) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'GestureFileName) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'GestureFileName) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'VisualizerFileName) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'VisualizerFileName) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ParticipantNumber) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ParticipantNumber) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'FileNamePlayback) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'FileNamePlayback) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'FileNameVisualizerPlayback) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'FileNameVisualizerPlayback) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'FileNameGesturePlayback) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'FileNameGesturePlayback) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<dcc_gui_info>)))
  "Returns string type for a message object of type '<dcc_gui_info>"
  "dcc_main/dcc_gui_info")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'dcc_gui_info)))
  "Returns string type for a message object of type 'dcc_gui_info"
  "dcc_main/dcc_gui_info")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<dcc_gui_info>)))
  "Returns md5sum for a message object of type '<dcc_gui_info>"
  "17e31cf0b24e8bdeb4b5d521a4527ce5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'dcc_gui_info)))
  "Returns md5sum for a message object of type 'dcc_gui_info"
  "17e31cf0b24e8bdeb4b5d521a4527ce5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<dcc_gui_info>)))
  "Returns full string definition for message of type '<dcc_gui_info>"
  (cl:format cl:nil "string button~%string GestureFileName~%string VisualizerFileName~%string ParticipantNumber~%string FileNamePlayback~%string FileNameVisualizerPlayback~%string FileNameGesturePlayback~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'dcc_gui_info)))
  "Returns full string definition for message of type 'dcc_gui_info"
  (cl:format cl:nil "string button~%string GestureFileName~%string VisualizerFileName~%string ParticipantNumber~%string FileNamePlayback~%string FileNameVisualizerPlayback~%string FileNameGesturePlayback~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <dcc_gui_info>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'button))
     4 (cl:length (cl:slot-value msg 'GestureFileName))
     4 (cl:length (cl:slot-value msg 'VisualizerFileName))
     4 (cl:length (cl:slot-value msg 'ParticipantNumber))
     4 (cl:length (cl:slot-value msg 'FileNamePlayback))
     4 (cl:length (cl:slot-value msg 'FileNameVisualizerPlayback))
     4 (cl:length (cl:slot-value msg 'FileNameGesturePlayback))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <dcc_gui_info>))
  "Converts a ROS message object to a list"
  (cl:list 'dcc_gui_info
    (cl:cons ':button (button msg))
    (cl:cons ':GestureFileName (GestureFileName msg))
    (cl:cons ':VisualizerFileName (VisualizerFileName msg))
    (cl:cons ':ParticipantNumber (ParticipantNumber msg))
    (cl:cons ':FileNamePlayback (FileNamePlayback msg))
    (cl:cons ':FileNameVisualizerPlayback (FileNameVisualizerPlayback msg))
    (cl:cons ':FileNameGesturePlayback (FileNameGesturePlayback msg))
))
