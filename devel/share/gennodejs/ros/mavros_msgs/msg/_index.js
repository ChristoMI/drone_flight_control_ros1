
"use strict";

let ParamValue = require('./ParamValue.js');
let CameraImageCaptured = require('./CameraImageCaptured.js');
let ESCTelemetry = require('./ESCTelemetry.js');
let Vibration = require('./Vibration.js');
let RTCM = require('./RTCM.js');
let EstimatorStatus = require('./EstimatorStatus.js');
let LogData = require('./LogData.js');
let RTKBaseline = require('./RTKBaseline.js');
let FileEntry = require('./FileEntry.js');
let PlayTuneV2 = require('./PlayTuneV2.js');
let ESCInfoItem = require('./ESCInfoItem.js');
let GPSRAW = require('./GPSRAW.js');
let HilGPS = require('./HilGPS.js');
let OnboardComputerStatus = require('./OnboardComputerStatus.js');
let LogEntry = require('./LogEntry.js');
let CompanionProcessStatus = require('./CompanionProcessStatus.js');
let LandingTarget = require('./LandingTarget.js');
let ActuatorControl = require('./ActuatorControl.js');
let GPSRTK = require('./GPSRTK.js');
let GlobalPositionTarget = require('./GlobalPositionTarget.js');
let TerrainReport = require('./TerrainReport.js');
let RCIn = require('./RCIn.js');
let WaypointReached = require('./WaypointReached.js');
let DebugValue = require('./DebugValue.js');
let RCOut = require('./RCOut.js');
let Param = require('./Param.js');
let HilControls = require('./HilControls.js');
let MountControl = require('./MountControl.js');
let OpticalFlowRad = require('./OpticalFlowRad.js');
let VehicleInfo = require('./VehicleInfo.js');
let HilSensor = require('./HilSensor.js');
let MagnetometerReporter = require('./MagnetometerReporter.js');
let BatteryStatus = require('./BatteryStatus.js');
let ESCTelemetryItem = require('./ESCTelemetryItem.js');
let HilActuatorControls = require('./HilActuatorControls.js');
let ESCStatusItem = require('./ESCStatusItem.js');
let Thrust = require('./Thrust.js');
let OverrideRCIn = require('./OverrideRCIn.js');
let ESCStatus = require('./ESCStatus.js');
let ADSBVehicle = require('./ADSBVehicle.js');
let CamIMUStamp = require('./CamIMUStamp.js');
let ManualControl = require('./ManualControl.js');
let StatusText = require('./StatusText.js');
let CommandCode = require('./CommandCode.js');
let HomePosition = require('./HomePosition.js');
let Altitude = require('./Altitude.js');
let PositionTarget = require('./PositionTarget.js');
let Mavlink = require('./Mavlink.js');
let WaypointList = require('./WaypointList.js');
let ESCInfo = require('./ESCInfo.js');
let Waypoint = require('./Waypoint.js');
let WheelOdomStamped = require('./WheelOdomStamped.js');
let RadioStatus = require('./RadioStatus.js');
let NavControllerOutput = require('./NavControllerOutput.js');
let AttitudeTarget = require('./AttitudeTarget.js');
let VFR_HUD = require('./VFR_HUD.js');
let GPSINPUT = require('./GPSINPUT.js');
let Trajectory = require('./Trajectory.js');
let ExtendedState = require('./ExtendedState.js');
let TimesyncStatus = require('./TimesyncStatus.js');
let HilStateQuaternion = require('./HilStateQuaternion.js');
let Tunnel = require('./Tunnel.js');
let State = require('./State.js');

module.exports = {
  ParamValue: ParamValue,
  CameraImageCaptured: CameraImageCaptured,
  ESCTelemetry: ESCTelemetry,
  Vibration: Vibration,
  RTCM: RTCM,
  EstimatorStatus: EstimatorStatus,
  LogData: LogData,
  RTKBaseline: RTKBaseline,
  FileEntry: FileEntry,
  PlayTuneV2: PlayTuneV2,
  ESCInfoItem: ESCInfoItem,
  GPSRAW: GPSRAW,
  HilGPS: HilGPS,
  OnboardComputerStatus: OnboardComputerStatus,
  LogEntry: LogEntry,
  CompanionProcessStatus: CompanionProcessStatus,
  LandingTarget: LandingTarget,
  ActuatorControl: ActuatorControl,
  GPSRTK: GPSRTK,
  GlobalPositionTarget: GlobalPositionTarget,
  TerrainReport: TerrainReport,
  RCIn: RCIn,
  WaypointReached: WaypointReached,
  DebugValue: DebugValue,
  RCOut: RCOut,
  Param: Param,
  HilControls: HilControls,
  MountControl: MountControl,
  OpticalFlowRad: OpticalFlowRad,
  VehicleInfo: VehicleInfo,
  HilSensor: HilSensor,
  MagnetometerReporter: MagnetometerReporter,
  BatteryStatus: BatteryStatus,
  ESCTelemetryItem: ESCTelemetryItem,
  HilActuatorControls: HilActuatorControls,
  ESCStatusItem: ESCStatusItem,
  Thrust: Thrust,
  OverrideRCIn: OverrideRCIn,
  ESCStatus: ESCStatus,
  ADSBVehicle: ADSBVehicle,
  CamIMUStamp: CamIMUStamp,
  ManualControl: ManualControl,
  StatusText: StatusText,
  CommandCode: CommandCode,
  HomePosition: HomePosition,
  Altitude: Altitude,
  PositionTarget: PositionTarget,
  Mavlink: Mavlink,
  WaypointList: WaypointList,
  ESCInfo: ESCInfo,
  Waypoint: Waypoint,
  WheelOdomStamped: WheelOdomStamped,
  RadioStatus: RadioStatus,
  NavControllerOutput: NavControllerOutput,
  AttitudeTarget: AttitudeTarget,
  VFR_HUD: VFR_HUD,
  GPSINPUT: GPSINPUT,
  Trajectory: Trajectory,
  ExtendedState: ExtendedState,
  TimesyncStatus: TimesyncStatus,
  HilStateQuaternion: HilStateQuaternion,
  Tunnel: Tunnel,
  State: State,
};
