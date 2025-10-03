// Auto-generated. Do not edit!

// (in-package dcc_main.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class dcc_gui_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.button = null;
      this.GestureFileName = null;
      this.VisualizerFileName = null;
      this.ParticipantNumber = null;
      this.FileNamePlayback = null;
      this.FileNameVisualizerPlayback = null;
      this.FileNameGesturePlayback = null;
    }
    else {
      if (initObj.hasOwnProperty('button')) {
        this.button = initObj.button
      }
      else {
        this.button = '';
      }
      if (initObj.hasOwnProperty('GestureFileName')) {
        this.GestureFileName = initObj.GestureFileName
      }
      else {
        this.GestureFileName = '';
      }
      if (initObj.hasOwnProperty('VisualizerFileName')) {
        this.VisualizerFileName = initObj.VisualizerFileName
      }
      else {
        this.VisualizerFileName = '';
      }
      if (initObj.hasOwnProperty('ParticipantNumber')) {
        this.ParticipantNumber = initObj.ParticipantNumber
      }
      else {
        this.ParticipantNumber = '';
      }
      if (initObj.hasOwnProperty('FileNamePlayback')) {
        this.FileNamePlayback = initObj.FileNamePlayback
      }
      else {
        this.FileNamePlayback = '';
      }
      if (initObj.hasOwnProperty('FileNameVisualizerPlayback')) {
        this.FileNameVisualizerPlayback = initObj.FileNameVisualizerPlayback
      }
      else {
        this.FileNameVisualizerPlayback = '';
      }
      if (initObj.hasOwnProperty('FileNameGesturePlayback')) {
        this.FileNameGesturePlayback = initObj.FileNameGesturePlayback
      }
      else {
        this.FileNameGesturePlayback = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type dcc_gui_info
    // Serialize message field [button]
    bufferOffset = _serializer.string(obj.button, buffer, bufferOffset);
    // Serialize message field [GestureFileName]
    bufferOffset = _serializer.string(obj.GestureFileName, buffer, bufferOffset);
    // Serialize message field [VisualizerFileName]
    bufferOffset = _serializer.string(obj.VisualizerFileName, buffer, bufferOffset);
    // Serialize message field [ParticipantNumber]
    bufferOffset = _serializer.string(obj.ParticipantNumber, buffer, bufferOffset);
    // Serialize message field [FileNamePlayback]
    bufferOffset = _serializer.string(obj.FileNamePlayback, buffer, bufferOffset);
    // Serialize message field [FileNameVisualizerPlayback]
    bufferOffset = _serializer.string(obj.FileNameVisualizerPlayback, buffer, bufferOffset);
    // Serialize message field [FileNameGesturePlayback]
    bufferOffset = _serializer.string(obj.FileNameGesturePlayback, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type dcc_gui_info
    let len;
    let data = new dcc_gui_info(null);
    // Deserialize message field [button]
    data.button = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [GestureFileName]
    data.GestureFileName = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [VisualizerFileName]
    data.VisualizerFileName = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [ParticipantNumber]
    data.ParticipantNumber = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [FileNamePlayback]
    data.FileNamePlayback = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [FileNameVisualizerPlayback]
    data.FileNameVisualizerPlayback = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [FileNameGesturePlayback]
    data.FileNameGesturePlayback = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.button.length;
    length += object.GestureFileName.length;
    length += object.VisualizerFileName.length;
    length += object.ParticipantNumber.length;
    length += object.FileNamePlayback.length;
    length += object.FileNameVisualizerPlayback.length;
    length += object.FileNameGesturePlayback.length;
    return length + 28;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dcc_main/dcc_gui_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '17e31cf0b24e8bdeb4b5d521a4527ce5';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string button
    string GestureFileName
    string VisualizerFileName
    string ParticipantNumber
    string FileNamePlayback
    string FileNameVisualizerPlayback
    string FileNameGesturePlayback
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new dcc_gui_info(null);
    if (msg.button !== undefined) {
      resolved.button = msg.button;
    }
    else {
      resolved.button = ''
    }

    if (msg.GestureFileName !== undefined) {
      resolved.GestureFileName = msg.GestureFileName;
    }
    else {
      resolved.GestureFileName = ''
    }

    if (msg.VisualizerFileName !== undefined) {
      resolved.VisualizerFileName = msg.VisualizerFileName;
    }
    else {
      resolved.VisualizerFileName = ''
    }

    if (msg.ParticipantNumber !== undefined) {
      resolved.ParticipantNumber = msg.ParticipantNumber;
    }
    else {
      resolved.ParticipantNumber = ''
    }

    if (msg.FileNamePlayback !== undefined) {
      resolved.FileNamePlayback = msg.FileNamePlayback;
    }
    else {
      resolved.FileNamePlayback = ''
    }

    if (msg.FileNameVisualizerPlayback !== undefined) {
      resolved.FileNameVisualizerPlayback = msg.FileNameVisualizerPlayback;
    }
    else {
      resolved.FileNameVisualizerPlayback = ''
    }

    if (msg.FileNameGesturePlayback !== undefined) {
      resolved.FileNameGesturePlayback = msg.FileNameGesturePlayback;
    }
    else {
      resolved.FileNameGesturePlayback = ''
    }

    return resolved;
    }
};

module.exports = dcc_gui_info;
