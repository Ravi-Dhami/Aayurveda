import 'dart:convert';

EPunchEmpDetailModel ePunchEmpDetailModelFromJson(String str) => EPunchEmpDetailModel.fromJson(json.decode(str));

String ePunchEmpDetailModelToJson(EPunchEmpDetailModel data) => json.encode(data.toJson());

class EPunchEmpDetailModel {
  final String? statusCode;
  final String? message;
  final String? data;

  EPunchEmpDetailModel({
    this.statusCode,
    this.message,
    this.data,
  });

  factory EPunchEmpDetailModel.fromJson(Map<String, dynamic> json) => EPunchEmpDetailModel(
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "message": message,
    "data": data,
  };
}


List<EPunchEmpDetailTableModel> ePunchEmpDetailTableModelFromJson(String str) => List<EPunchEmpDetailTableModel>.from(json.decode(str).map((x) => EPunchEmpDetailTableModel.fromJson(x)));

String ePunchEmpDetailTableModelToJson(List<EPunchEmpDetailTableModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class EPunchEmpDetailTableModel {
  final String? empCode;
  final String? empName;
  final String? shiftCode;
  final String? shiftDesc;
  final String? dt;
  final String? inTime;
  final String? outTime;
  final int? inPunchDone;
  final int? outpunchDone;
  final String? epunchInLocation;
  final String? epunchOutLocation;
  final String? imeiNo;
  final int? epunchFaceDetectInd;
  final String? punchInPhoto;
  final String? punchOutPhoto;
  final int? prevDayOutpunchMissedInd;
  final int? osdEXistInd;
  final String? prevDate;
  final String? currDate;
  final String? shiftInTime;
  final String? shiftOutTime;
  final String? shiftHrs;
  final String? effectiveHrs;
  final String? pojectDeptName;
  final dynamic prevDayInTime;
  final dynamic prevDayOutTime;
  final String? prevDayShiftInTime;
  final String? prevDayShiftOutTime;
  final int? prevDayShiftDays;
  final int? shiftDays;
  final int? prevDayPunchPending;
  final int? prevDayLoadDataInd;

  EPunchEmpDetailTableModel({this.pojectDeptName, this.prevDayInTime, this.prevDayOutTime, this.prevDayShiftInTime, this.prevDayShiftOutTime, this.prevDayShiftDays, this.shiftDays, this.prevDayPunchPending, this.empName,
    this.empCode,
    this.shiftCode,
    this.shiftDesc,
    this.dt,
    this.inTime,
    this.outTime,
    this.inPunchDone,
    this.outpunchDone,
    this.epunchInLocation,
    this.epunchOutLocation,
    this.imeiNo,
    this.epunchFaceDetectInd,
    this.punchInPhoto,
    this.punchOutPhoto,
    this.prevDayOutpunchMissedInd,
    this.osdEXistInd,
    this.prevDate,
    this.currDate,
    this.shiftInTime,
    this.shiftOutTime,
    this.shiftHrs,
    this.effectiveHrs,
    this.prevDayLoadDataInd
  });

  factory EPunchEmpDetailTableModel.fromJson(Map<String, dynamic> json) => EPunchEmpDetailTableModel(
    empCode: json["EMP_CODE"],
    empName: json["EmpName"],
    shiftCode: json["SHIFT_CODE"],
    shiftDesc: json["SHIFT_DESC"],
    dt: json["DT"],
    inTime: json["InTime"],
    outTime: json["Out_Time"] ,
    inPunchDone: json["InPunch_Done"],
    outpunchDone: json["Outpunch_Done"],
    epunchInLocation: json["EpunchIn_Location"],
    epunchOutLocation: json["EpunchOut_Location"],
    imeiNo: json["IMEI_No"],
    epunchFaceDetectInd: json["Epunch_FaceDetect_Ind"],
    punchInPhoto: json["PunchIn_Photo"],
    punchOutPhoto: json["PunchOut_Photo"],
    prevDayOutpunchMissedInd: json["PrevDay_Outpunch_Missed_Ind"],
    osdEXistInd: json["OSD_EXist_Ind"],
    prevDate: json["Prev_Date"] ,
    currDate: json["Curr_Date"] ,
    shiftInTime: json["Shift_InTime"] ,
    shiftOutTime: json["Shift_OutTime"] ,
    shiftHrs: json["Shift_Hrs"],
    effectiveHrs: json["Effective_Hrs"],
    pojectDeptName: json["PojectDeptName"],
    prevDayInTime: json["PrevDay_InTime"],
    prevDayOutTime: json["PrevDay_Out_Time"],
    prevDayShiftInTime: json["PrevDay_Shift_InTime"],
    prevDayShiftOutTime: json["PrevDay_Shift_OutTime"],
    prevDayShiftDays: json["PrevDay_SHIFT_DAYS"],
    shiftDays: json["SHIFT_DAYS"],
    prevDayPunchPending: json["PrevDayPunch_Pending"],
    prevDayLoadDataInd: json["PrevDayLoadData_Ind"],
  );

  Map<String, dynamic> toJson() => {
    "EMP_CODE": empCode,
    "EmpName": empName,
    "SHIFT_CODE": shiftCode,
    "SHIFT_DESC": shiftDesc,
    "DT": dt,
    "InTime": inTime,
    "Out_Time": outTime,
    "InPunch_Done": inPunchDone,
    "Outpunch_Done": outpunchDone,
    "EpunchIn_Location": epunchInLocation,
    "EpunchOut_Location": epunchOutLocation,
    "IMEI_No": imeiNo,
    "Epunch_FaceDetect_Ind": epunchFaceDetectInd,
    "PunchIn_Photo": punchInPhoto,
    "PunchOut_Photo": punchOutPhoto,
    "PrevDay_Outpunch_Missed_Ind": prevDayOutpunchMissedInd,
    "OSD_EXist_Ind": osdEXistInd,
    "Prev_Date": prevDate,
    "Curr_Date": currDate,
    "Shift_InTime": shiftInTime,
    "Shift_OutTime": shiftOutTime,
    "Shift_Hrs": shiftHrs,
    "ActualHRS": effectiveHrs,
  };
}
