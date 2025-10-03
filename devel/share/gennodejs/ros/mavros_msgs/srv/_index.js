
"use strict";

let SetMavFrame = require('./SetMavFrame.js')
let FileOpen = require('./FileOpen.js')
let FileRename = require('./FileRename.js')
let LogRequestList = require('./LogRequestList.js')
let CommandBool = require('./CommandBool.js')
let WaypointPush = require('./WaypointPush.js')
let CommandVtolTransition = require('./CommandVtolTransition.js')
let MessageInterval = require('./MessageInterval.js')
let FileRead = require('./FileRead.js')
let SetMode = require('./SetMode.js')
let CommandTOL = require('./CommandTOL.js')
let FileRemove = require('./FileRemove.js')
let ParamPush = require('./ParamPush.js')
let WaypointPull = require('./WaypointPull.js')
let VehicleInfoGet = require('./VehicleInfoGet.js')
let ParamGet = require('./ParamGet.js')
let ParamPull = require('./ParamPull.js')
let FileRemoveDir = require('./FileRemoveDir.js')
let LogRequestData = require('./LogRequestData.js')
let ParamSet = require('./ParamSet.js')
let FileClose = require('./FileClose.js')
let CommandHome = require('./CommandHome.js')
let WaypointSetCurrent = require('./WaypointSetCurrent.js')
let CommandAck = require('./CommandAck.js')
let FileMakeDir = require('./FileMakeDir.js')
let WaypointClear = require('./WaypointClear.js')
let CommandTriggerInterval = require('./CommandTriggerInterval.js')
let StreamRate = require('./StreamRate.js')
let FileTruncate = require('./FileTruncate.js')
let CommandInt = require('./CommandInt.js')
let FileList = require('./FileList.js')
let MountConfigure = require('./MountConfigure.js')
let CommandLong = require('./CommandLong.js')
let FileChecksum = require('./FileChecksum.js')
let CommandTriggerControl = require('./CommandTriggerControl.js')
let LogRequestEnd = require('./LogRequestEnd.js')
let FileWrite = require('./FileWrite.js')

module.exports = {
  SetMavFrame: SetMavFrame,
  FileOpen: FileOpen,
  FileRename: FileRename,
  LogRequestList: LogRequestList,
  CommandBool: CommandBool,
  WaypointPush: WaypointPush,
  CommandVtolTransition: CommandVtolTransition,
  MessageInterval: MessageInterval,
  FileRead: FileRead,
  SetMode: SetMode,
  CommandTOL: CommandTOL,
  FileRemove: FileRemove,
  ParamPush: ParamPush,
  WaypointPull: WaypointPull,
  VehicleInfoGet: VehicleInfoGet,
  ParamGet: ParamGet,
  ParamPull: ParamPull,
  FileRemoveDir: FileRemoveDir,
  LogRequestData: LogRequestData,
  ParamSet: ParamSet,
  FileClose: FileClose,
  CommandHome: CommandHome,
  WaypointSetCurrent: WaypointSetCurrent,
  CommandAck: CommandAck,
  FileMakeDir: FileMakeDir,
  WaypointClear: WaypointClear,
  CommandTriggerInterval: CommandTriggerInterval,
  StreamRate: StreamRate,
  FileTruncate: FileTruncate,
  CommandInt: CommandInt,
  FileList: FileList,
  MountConfigure: MountConfigure,
  CommandLong: CommandLong,
  FileChecksum: FileChecksum,
  CommandTriggerControl: CommandTriggerControl,
  LogRequestEnd: LogRequestEnd,
  FileWrite: FileWrite,
};
