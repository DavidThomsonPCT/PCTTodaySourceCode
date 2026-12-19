unit ufrmEmployee;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Data.DB, cxCheckBox, cxCalendar,
  cxImage, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, System.UITypes, Vcl.Menus, cxCurrencyEdit, cxLabel,
  cxDBLabel, JvImage, dxBarBuiltInMenu, cxPC, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses, Vcl.ComCtrls, dxCore,
  cxDateUtils, System.StrUtils, System.IOUtils, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorLnks, dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore,
  dxPSContainerLnk;

type
  TfrmEmployee = class(TForm)
    dsEmployee: TDataSource;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    edtStatus: TcxDBLookupComboBox;
    pnlEvaluations: TJvCaptionPanel;
    pnlFollowUps: TJvCaptionPanel;
    dsEval: TDataSource;
    dsFollowUp: TDataSource;
    tvEval: TcxGridDBTableView;
    lvEval: TcxGridLevel;
    grdEval: TcxGrid;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    lvFollowUp: TcxGridLevel;
    tvEvalID: TcxGridDBColumn;
    tvEvalEmployeeID: TcxGridDBColumn;
    tvEvalEvalTypeID: TcxGridDBColumn;
    tvEvalNotes: TcxGridDBColumn;
    tvEvalEvalBy: TcxGridDBColumn;
    tvEvalEvalDate: TcxGridDBColumn;
    tvEvalNextEvalDate: TcxGridDBColumn;
    tvFollowUpID: TcxGridDBColumn;
    tvFollowUpEmployeeID: TcxGridDBColumn;
    tvFollowUpFollowUpDate: TcxGridDBColumn;
    tvFollowUpNotes: TcxGridDBColumn;
    tvFollowUpLoggedBy: TcxGridDBColumn;
    tvFollowUpLoggedDate: TcxGridDBColumn;
    tvEvalLoggedBy: TcxGridDBColumn;
    tvEvalLoggedDate: TcxGridDBColumn;
    pmEmployeePhoto: TPopupMenu;
    ClearPhoto1: TMenuItem;
    AssignPhoto1: TMenuItem;
    OpenDialog1: TOpenDialog;
    pnlEmployeeInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    btnAssignPhoto: TButton;
    btnClearPhoto: TButton;
    edtFirstName: TcxDBTextEdit;
    edtMiddleName: TcxDBTextEdit;
    edtLastName: TcxDBTextEdit;
    edtHireDate: TcxDBDateEdit;
    edtRehireable: TcxDBCheckBox;
    mNotes: TcxDBMemo;
    cbManagerID: TcxDBLookupComboBox;
    cbJobTitleID: TcxDBLookupComboBox;
    edtBadgeNumber: TcxDBCurrencyEdit;
    edtEmployeePhoto: TcxImage;
    Label15: TLabel;
    edtPersonalEmail: TcxDBTextEdit;
    Label16: TLabel;
    edtWorkEmail: TcxDBTextEdit;
    Label17: TLabel;
    edtPersonalPhone: TcxDBTextEdit;
    Label18: TLabel;
    edtWorkPhone: TcxDBTextEdit;
    edtRehireDate: TcxDBDateEdit;
    Label19: TLabel;
    cbGender: TcxDBComboBox;
    Label20: TLabel;
    Label21: TLabel;
    cbLocationID: TcxDBLookupComboBox;
    datEval: TFDQuery;
    datFollowUp: TFDQuery;
    qryPhotosPath: TFDQuery;
    qryFutureEvals: TFDQuery;
    datEmployee: TFDQuery;
    cmdRemoveFutureEvals: TFDCommand;
    cmdCreateEvals: TFDCommand;
    Label13: TLabel;
    Label14: TLabel;
    cbEEOC: TcxDBLookupComboBox;
    cbFLSA: TcxDBComboBox;
    Label22: TLabel;
    cbWorkerCategoryID: TcxDBLookupComboBox;
    Label12: TLabel;
    cbMainDepartmentID: TcxDBLookupComboBox;
    Label25: TLabel;
    edtAdjustedStartDate: TcxDBDateEdit;
    gbTermination: TGroupBox;
    Label4: TLabel;
    edtTerminationDate: TcxDBDateEdit;
    Label24: TLabel;
    cbTermReason: TcxDBLookupComboBox;
    Label23: TLabel;
    mTerminationReason: TcxDBMemo;
    btnPoints: TButton;
    qryPoints: TFDQuery;
    btnVerbals: TButton;
    qryVerbals: TFDQuery;
    edtPreferredFirstName: TcxDBTextEdit;
    Label26: TLabel;
    spHelpdeskNewUser: TFDStoredProc;
    pnlVerbals: TJvCaptionPanel;
    grdVerbals: TcxGrid;
    tvVerbals: TcxGridDBTableView;
    lvVerbals: TcxGridLevel;
    datVerbals: TFDQuery;
    dsVerbals: TDataSource;
    tvVerbalsID: TcxGridDBColumn;
    tvVerbalsEmployeeID: TcxGridDBColumn;
    tvVerbalsNotes: TcxGridDBColumn;
    tvVerbalsIssuedBy: TcxGridDBColumn;
    tvVerbalsIssuedDate: TcxGridDBColumn;
    tvVerbalsExpireDate: TcxGridDBColumn;
    tvVerbalsLoggedBy: TcxGridDBColumn;
    tvVerbalsLoggedDate: TcxGridDBColumn;
    btnNotices: TButton;
    qryNotices: TFDQuery;
    spHelpdeskTermUser: TFDStoredProc;
    Button1: TButton;
    edtPreferredLastName: TcxDBTextEdit;
    Label27: TLabel;
    qryPhoneListCount: TFDQuery;
    qryBadgeFound: TFDQuery;
    Label28: TLabel;
    edtBellSchedule: TcxDBCheckBox;
    btnPremiumPay: TButton;
    qryPremiumPays: TFDQuery;
    Label29: TLabel;
    edtAutoInsuranceRequired: TcxDBCheckBox;
    Label30: TLabel;
    edtAutoInsuranceExpireDate: TcxDBDateEdit;
    btnPhoneList: TButton;
    Label31: TLabel;
    Label32: TLabel;
    edtAutoLicenseExpireDate: TcxDBDateEdit;
    Label33: TLabel;
    Button2: TButton;
    edtOnLeaveDate: TcxDBDateEdit;
    Label34: TLabel;
    edtTargetStartDate: TcxDBDateEdit;
    qryNewEmployeeRequest: TFDQuery;
    cmdNewEmployeeRequest: TFDCommand;
    spSendEmail: TFDStoredProc;
    spMangerNewHireRequest: TFDStoredProc;
    Label35: TLabel;
    qryMileStones: TFDQuery;
    dsMileStones: TDataSource;
    Label36: TLabel;
    edtYearsWithP: TcxDBCurrencyEdit;
    edtMilestone: TcxDBTextEdit;
    Label37: TLabel;
    qryPhotoPath: TFDQuery;
    edtDepartment: TcxDBTextEdit;
    edtSubDepartment: TcxDBTextEdit;
    Label38: TLabel;
    cbRefferedByID: TcxDBLookupComboBox;
    acPrint: TAction;
    dxComponentPrinter1: TdxComponentPrinter;
    pnlPrint: TPanel;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnClearPhotoClick(Sender: TObject);
    procedure ClearPhoto1Click(Sender: TObject);
    procedure btnAssignPhotoClick(Sender: TObject);
    procedure AssignPhoto1Click(Sender: TObject);
    procedure edtEmployeePhotoDblClick(Sender: TObject);
    procedure tvEvalDblClick(Sender: TObject);
    procedure tvEvalEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datEmployeeAfterPost(DataSet: TDataSet);
    procedure datEmployeeAfterOpen(DataSet: TDataSet);
    procedure datEmployeeNewRecord(DataSet: TDataSet);
    procedure datEvalNewRecord(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datEmployeeAfterInsert(DataSet: TDataSet);
    procedure datEmployeeBeforePost(DataSet: TDataSet);
    procedure cbJobTitleIDEnter(Sender: TObject);
    procedure btnPointsClick(Sender: TObject);
    procedure btnVerbalsClick(Sender: TObject);
    procedure mNotesDblClick(Sender: TObject);
    procedure tvVerbalsDblClick(Sender: TObject);
    procedure datVerbalsNewRecord(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure btnPhoneListClick(Sender: TObject);
    procedure edtBadgeNumberExit(Sender: TObject);
    procedure cbDepartmentIDEnter(Sender: TObject);
    procedure btnPremiumPayClick(Sender: TObject);
    procedure edtAutoInsuranceExpireDateEnter(Sender: TObject);
    procedure edtHireDateEnter(Sender: TObject);
    procedure edtAutoLicenseExpireDateEnter(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure edtMainDepartmentIDPropertiesChange(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    FDefaultPhotosPath: String;
    FNewEmployee: boolean;
    FFirstName: String;
    FLastName: String;
    FMiddleName: String;
    procedure OpenLookups;
    procedure GetEmployee(const aEmployeeID: integer);
    procedure GetEvaluations(const aEmployeeID: integer);
    procedure GetFollowUps(const aEmployeeID: integer);
    procedure GetVerbals(const aEmployeeID: integer);
    procedure SetEmployeeID(const Value: integer);
    procedure SaveAll;
    procedure CancelAll;
    procedure CancelEmployee;
    procedure CancelEval;
    procedure CancelFollowUp;
    procedure CancelWarnings;
    procedure SaveEmployee;
    procedure SaveEval;
    procedure SaveFollowUp;
    procedure SaveVerbals;
    procedure SetUserID(const Value: String);
    function GetPhotosPath(): String;
    function HasFutureEvals(const aEmployeeID: integer; const aTerminationDate: TDateTime): Boolean;
    function GetPointsCount(const aEmployeeID: integer): integer;
    function GetVerbalsCount(const aEmployeeID: integer): integer;
    function GetNoticesCount(const aEmployeeID: integer): integer;
    function GetPremiumPayCount(const aEmployeeID: integer): integer;
    procedure LaunchBiggerMemo(aMemo: TcxDBMemo);
    procedure GetPhoneListCount;
    function BadgeNumberFound(const aBadgeNumber: integer): String;
  public
    { Public declarations }
    FDepartmentID : integer;
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property UserID: String read FUserID write SetUserID;
    property FirstName: String read FFirstName write FFirstName;
    property MiddleName: String read FMiddleName write FMiddleName;
    property LastName: String read FLastName write FLastName;
  end;

var
  frmEmployee: TfrmEmployee;

implementation

{$R *.dfm}

uses udmEmployees, ufrmLargeImageHR, ufrmEvaluation, ufrmChangelogEmployeeJobTitle,
  ufrmEmployeePoints, ufrmEmployeeVerbals, ufrmMemo, ufrmEmployeeVerbalsDEF,
  ufrmPhoneListDEF, ufrmChangelogEmployeeDepartment, ufrmEmployeePremiumPay,
  ufrmChangelogEmployeeAutoInsurance, ufrmChangelogEmployeeHire,
  ufrmChangelogEmployeeAutoLicense, ufrmChangelogEmployeeOnLeave;

{ TfrmEmployee }

procedure TfrmEmployee.acCancelExecute(Sender: TObject);
begin
  CancelAll;
  if FEmployeeID < 1 then Close;
end;

procedure TfrmEmployee.acNewExecute(Sender: TObject);
begin
  SaveAll;
  datEmployee.Insert;
end;

procedure TfrmEmployee.acPrintExecute(Sender: TObject);
begin
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmEmployee.acSaveExecute(Sender: TObject);
begin
  SaveAll;
end;

procedure TfrmEmployee.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmployee.Active and (datEmployee.State in [dsEdit, dsInsert]) or
    datEval.Active and (datEval.State in [dsEdit, dsInsert]) or
    datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]) or
    datVerbals.Active and (datVerbals.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);

  btnPoints.Enabled := FEmployeeID <> 0;
  btnVerbals.Enabled := FEmployeeID <> 0;
  btnNotices.Enabled := FEmployeeID <> 0;
  btnPremiumPay.Enabled := FEmployeeID <> 0;
end;

procedure TfrmEmployee.AssignPhoto1Click(Sender: TObject);
begin
  btnAssignPhoto.Click;
end;

function TfrmEmployee.BadgeNumberFound(const aBadgeNumber: integer): String;
begin
  Result := '';
  qryBadgeFound.Close;
  qryBadgeFound.Params.ParamByName('BadgeNumber').AsInteger := aBadgeNumber;
  qryBadgeFound.Open();
  if qryBadgeFound.RecordCount > 0 then
  begin
    Result := qryBadgeFound.FieldByName('BadgeFound').AsString;
  end;
  qryBadgeFound.Close;
end;

procedure TfrmEmployee.btnAssignPhotoClick(Sender: TObject);
var
  sFileName: String;
begin
  if OpenDialog1.Execute then
  begin
    qryPhotoPath.Close;
    qryPhotoPath.Open();

    edtEmployeePhoto.Picture.LoadFromFile(OpenDialog1.FileName);
    if not(datEmployee.State in [dsEdit, dsinsert]) then datEmployee.Edit;
    datEmployee.FieldByName('PhotoFileName').AsString := OpenDialog1.FileName;
    sFileName := ExtractFilename(OpenDialog1.Filename);
    try
      TFile.Copy(OpenDialog1.FileName,qryPhotoPath.FieldByName('PhotoPath').AsString+sFileName,True);
    except on E: Exception do
    end;
  end;
end;

procedure TfrmEmployee.btnClearPhotoClick(Sender: TObject);
begin
  edtEmployeePhoto.Clear;
  if not(datEmployee.State in [dsEdit, dsinsert]) then datEmployee.Edit;
  datEmployee.FieldByName('PhotoFileName').Clear;
end;

procedure TfrmEmployee.btnPointsClick(Sender: TObject);
var
  frmEmployeePoints : TfrmEmployeePoints;
begin
  frmEmployeePoints := TfrmEmployeePoints.Create(Self);
  try
    frmEmployeePoints.EmployeeID := FEmployeeID;
    frmEmployeePoints.UserID := FUserID;
    frmEmployeePoints.ShowModal;
  finally
    frmEmployeePoints.Release;
  end;
  btnPoints.Caption := 'Points ('+IntToStr(GetPointsCount(FEmployeeID))+')';
  btnNotices.Caption := 'Notices ('+IntToStr(GetNoticesCount(FEmployeeID))+')';
end;

procedure TfrmEmployee.btnPremiumPayClick(Sender: TObject);
var
  frmEmployeePremiumPay: TfrmEmployeePremiumPay;
begin
  frmEmployeePremiumPay := TfrmEmployeePremiumPay.Create(Self);
  try
    frmEmployeePremiumPay.EmployeeID := FEmployeeID;
    frmEmployeePremiumPay.UserID := UserID;
    frmEmployeePremiumPay.ShowModal;
  finally
    frmEmployeePremiumPay.Release;
    btnPremiumPay.Caption := 'Premium Pay ('+IntToStr(GetPremiumPayCount(FEmployeeID))+')';
  end;
end;

procedure TfrmEmployee.btnVerbalsClick(Sender: TObject);
var
  frmEmployeeVerbals : TfrmEmployeeVerbals;
begin
  frmEmployeeVerbals := TfrmEmployeeVerbals.Create(Self);
  try
    frmEmployeeVerbals.EmployeeID := FEmployeeID;
    frmEmployeeVerbals.UserID := UserID;
    frmEmployeeVerbals.ShowModal;
  finally
    frmEmployeeVerbals.Release;
  end;
  btnVerbals.Caption := 'Verbals ('+IntToStr(GetVerbalsCount(FEmployeeID))+')';
  btnNotices.Caption := 'Notices ('+IntToStr(GetNoticesCount(FEmployeeID))+')';
end;

procedure TfrmEmployee.Button1Click(Sender: TObject);
begin
  if datEmployee.FieldByName('TerminationDate').IsNull then
  begin
    MessageDlg('No Term. Date.', mtError, [mbOK], 0);
  end
  else
  begin
    if (MessageDlg('Create Term. Employee Helpdesk Ticket?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      spHelpdeskTermUser.ParamByName('@EMPLOYEEID').AsInteger := FEmployeeID;
      spHelpdeskTermUser.ExecProc;
    end;
  end;
end;

procedure TfrmEmployee.Button2Click(Sender: TObject);
var
  frmChangelogEmployeeOnLeave: TfrmChangelogEmployeeOnLeave;
begin
  frmChangelogEmployeeOnLeave := TfrmChangelogEmployeeOnLeave.Create(Self);
  try
    frmChangelogEmployeeOnLeave.EmployeeID := FEmployeeID;
    frmChangelogEmployeeOnLeave.UserID := FUserID;
    frmChangelogEmployeeOnLeave.ShowModal;
  finally
    frmChangelogEmployeeOnLeave.Release;
    GetEmployee(FEmployeeID);
  end;
end;

procedure TfrmEmployee.btnPhoneListClick(Sender: TObject);
var
  frmPhoneListDEF: TfrmPhoneListDEF;
begin
  frmPhoneListDEF := TfrmPhoneListDEF.Create(Self);
  try
    frmPhoneListDEF.EmployeeID := FEmployeeID;
    frmPhoneListDEF.UserID := FUserID;
    frmPhoneListDEF.ShowModal;
  finally
    frmPhoneListDEF.Release;
  end;
  GetPhoneListCount;
end;

procedure TfrmEmployee.CancelAll;
begin
  CancelEmployee;
  CancelEval;
  CancelFollowUp;
  CancelWarnings;
end;

procedure TfrmEmployee.CancelEmployee;
begin
  datEmployee.Cancel;
end;

procedure TfrmEmployee.CancelEval;
begin
  datEval.Cancel;
end;

procedure TfrmEmployee.CancelFollowUp;
begin
  datFollowUp.Cancel;
end;

procedure TfrmEmployee.CancelWarnings;
begin
  datVerbals.Cancel;
end;

procedure TfrmEmployee.ClearPhoto1Click(Sender: TObject);
begin
  btnClearPhoto.Click;
end;

procedure TfrmEmployee.datEmployeeAfterInsert(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('TerminationDate').IsNull) then
  begin
    if (MessageDlg('Create 30 Day, 90 Day & 1Year Evalutions?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      cmdCreateEvals.ParamByName('EmployeeID').Value := FEmployeeID;
      cmdCreateEvals.ParamByName('ManagerID').Value := datEmployee.FieldByName('ManagerID').AsInteger;
      cmdCreateEvals.ParamByName('HireDate').Value := datEmployee.FieldByName('HireDate').AsDateTime;
      cmdCreateEvals.ParamByName('UserID').Value := FUserID;
      cmdCreateEvals.Execute;
    end;
    GetEvaluations(FEmployeeID);
  end;
end;

procedure TfrmEmployee.datEmployeeAfterOpen(DataSet: TDataSet);
begin
  if FileExists(DataSet.FieldByName('PhotoFileName').AsString) then
  begin
    try
      edtEmployeePhoto.Picture.LoadFromFile(DataSet.FieldByName('PhotoFileName').AsString);
    except on E: Exception do
    end;
  end;

  btnPoints.Caption := 'Points ('+IntToStr(GetPointsCount(FEmployeeID))+')';
  btnVerbals.Caption := 'Verbals ('+IntToStr(GetVerbalsCount(FEmployeeID))+')';
  btnNotices.Caption := 'Notices ('+IntToStr(GetNoticesCount(FEmployeeID))+')';
  btnPremiumPay.Caption := 'Premium Pay ('+IntToStr(GetPremiumPayCount(FEmployeeID))+')';

  if DataSet.FieldByName('MainDepartmentID').IsNull then cbMainDepartmentID.Style.Color := $008080FF;
  if DataSet.FieldByName('ManagerID').IsNull then cbManagerID.Style.Color := $008080FF;
  if DataSet.FieldByName('JobTitleID').IsNull then cbJobTitleID.Style.Color := $008080FF;
  if DataSet.FieldByName('LocationID').IsNull then cbLocationID.Style.Color := $008080FF;

  qryMileStones.Close;
  qryMileStones.ParamByName('EmployeeID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  qryMileStones.Open();
end;

procedure TfrmEmployee.datEmployeeAfterPost(DataSet: TDataSet);
begin
  FEmployeeID := DataSet.FieldByName('ID').AsInteger;
  GetEmployee(FEmployeeID);
end;

procedure TfrmEmployee.datEmployeeBeforePost(DataSet: TDataSet);
var
  BadgeFound: String;
begin
  if DataSet.State = dsInsert then
  begin
    BadgeFound := BadgeNumberFound(DataSet.FieldByName('BadgeNumber').AsInteger);
    if Length(BadgeFound) > 0 then
    begin
      MessageDlg('Badge # already in use by '+BadgeFound, mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('TargetStartDate').IsNull then
    begin
      MessageDlg('Please enter a Target Start Date', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if Length(DataSet.FieldByName('FirstName').AsString) = 0 then
  begin
    MessageDlg('Please enter a First Name', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('LastName').AsString) = 0 then
  begin
    MessageDlg('Please enter a Last Name', mtError, [mbOK], 0);
    Abort;
  end;

  if not(DataSet.FieldByName('TerminationDate').IsNull) and (DataSet.FieldByName('RehireDate').IsNull) then
    DataSet.FieldByName('StatusID').AsInteger := 4;

  if not(DataSet.FieldByName('TerminationDate').IsNull) and not(DataSet.FieldByName('RehireDate').IsNull) then
  begin
    if (DataSet.FieldByName('TerminationDate').AsDateTime) >= (DataSet.FieldByName('RehireDate').AsDateTime) then
      DataSet.FieldByName('StatusID').AsInteger := 4;
  end;

//
//  if DataSet.FieldByName('DepartmentID').IsNull then
//  begin
//    MessageDlg('Please enter a Department', mtError, [mbOK], 0);
//    Abort;
//  end;
//
//  if DataSet.FieldByName('ManagerID').IsNull then
//  begin
//    MessageDlg('Please enter a Manager', mtError, [mbOK], 0);
//    Abort;
//  end;
//
//  if DataSet.FieldByName('JobTitleID').IsNull then
//  begin
//    MessageDlg('Please enter a Job Title', mtError, [mbOK], 0);
//    Abort;
//  end;
//
//  if DataSet.FieldByName('LocationID').IsNull then
//  begin
//    MessageDlg('Please enter an Office', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmEmployee.datEmployeeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CreatedBy').AsString := FUserID;
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
  DataSet.FieldByName('StatusID').AsInteger := 5;
end;

procedure TfrmEmployee.datEvalNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;

  DataSet.FieldByName('EvalBy').AsInteger := datEmployee.FieldByName('ManagerID').AsInteger;
  DataSet.FieldByName('EvalDate').AsDateTime := Now;

  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('NextEvalDate').AsDateTime :=
  IncMonth(Now,dmEmployees.qryEvalTypes.FieldByName('TimePeriod').AsInteger);
end;

procedure TfrmEmployee.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployee.datVerbalsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployee.edtAutoInsuranceExpireDateEnter(Sender: TObject);
var
  frmChangelogEmployeeAutoInsurance: TfrmChangelogEmployeeAutoInsurance;
begin
  SaveAll;

  if datEmployee.State = dsInsert then exit;

  frmChangelogEmployeeAutoInsurance := TfrmChangelogEmployeeAutoInsurance.Create(Self);
  try
    frmChangelogEmployeeAutoInsurance.UserID := FUserID;
    frmChangelogEmployeeAutoInsurance.EmployeeID := FEmployeeID;
    frmChangelogEmployeeAutoInsurance.ShowModal;
  finally
    frmChangelogEmployeeAutoInsurance.Release;
    GetEmployee(FEmployeeID);
    ActionToolBar1.SetFocus;
  end;
end;

procedure TfrmEmployee.edtAutoLicenseExpireDateEnter(Sender: TObject);
var
  frmChangelogEmployeeAutoLicense: TfrmChangelogEmployeeAutoLicense;
begin
  SaveAll;

  if datEmployee.State = dsInsert then exit;

  frmChangelogEmployeeAutoLicense := TfrmChangelogEmployeeAutoLicense.Create(Self);
  try
    frmChangelogEmployeeAutoLicense.UserID := FUserID;
    frmChangelogEmployeeAutoLicense.EmployeeID := FEmployeeID;
    frmChangelogEmployeeAutoLicense.ShowModal;
  finally
    frmChangelogEmployeeAutoLicense.Release;
    GetEmployee(FEmployeeID);
    ActionToolBar1.SetFocus;
  end;
end;

procedure TfrmEmployee.edtBadgeNumberExit(Sender: TObject);
var
  BadgeFound: String;
begin
  BadgeFound := BadgeNumberFound(Round(edtBadgeNumber.Value));
  if Length(BadgeFound) > 0 then
  begin
    MessageDlg('Badge # already in use by '+BadgeFound, mtError, [mbOK], 0);
  end;
end;

procedure TfrmEmployee.cbDepartmentIDEnter(Sender: TObject);
var
  frmChangelogEmployeeDepartment: TfrmChangelogEmployeeDepartment;
begin
//  if datEmployee.State = dsInsert then exit;

  SaveAll;
  frmChangelogEmployeeDepartment := TfrmChangelogEmployeeDepartment.Create(Self);
  try
    frmChangelogEmployeeDepartment.UserID := FUserID;
    frmChangelogEmployeeDepartment.EmployeeID := FEmployeeID;
    frmChangelogEmployeeDepartment.ShowModal;
  finally
    frmChangelogEmployeeDepartment.Release;
    GetEmployee(FEmployeeID);
    cbManagerID.SetFocus;
  end;
end;

procedure TfrmEmployee.edtEmployeePhotoDblClick(Sender: TObject);
var
  frmLargeImageHR: TfrmLargeImageHR;
begin
  frmLargeImageHR := TfrmLargeImageHR.Create(Self);
  try
    frmLargeImageHR.ID := datEmployee.FieldByName('ID').AsInteger;
    frmLargeImageHR.ShowModal;
  finally
    frmLargeImageHR.Release;
  end;
end;

procedure TfrmEmployee.edtHireDateEnter(Sender: TObject);
var
  frmChangelogEmployeeHire: TfrmChangelogEmployeeHire;
begin
  SaveAll;

  if datEmployee.State = dsInsert then exit;

  frmChangelogEmployeeHire := TfrmChangelogEmployeeHire.Create(Self);
  try
    frmChangelogEmployeeHire.UserID := FUserID;
    frmChangelogEmployeeHire.EmployeeID := FEmployeeID;
    frmChangelogEmployeeHire.ShowModal;
  finally
    frmChangelogEmployeeHire.Release;
    GetEmployee(FEmployeeID);
    edtRehireable.SetFocus;
  end;
end;

procedure TfrmEmployee.cbJobTitleIDEnter(Sender: TObject);
var
  frmChangelogEmployeeJobTitle: TfrmChangelogEmployeeJobTitle;
begin
  if datEmployee.State = dsInsert then exit;

  SaveAll;
  frmChangelogEmployeeJobTitle := TfrmChangelogEmployeeJobTitle.Create(Self);
  try
    frmChangelogEmployeeJobTitle.UserID := FUserID;
    frmChangelogEmployeeJobTitle.EmployeeID := FEmployeeID;
    frmChangelogEmployeeJobTitle.ShowModal;
  finally
    frmChangelogEmployeeJobTitle.Release;
    GetEmployee(FEmployeeID);
    cbWorkerCategoryID.SetFocus;
  end;
end;

procedure TfrmEmployee.edtMainDepartmentIDPropertiesChange(Sender: TObject);
begin
  if Length(TcxDBLookupComboBox(Sender).Text) > 0 then
    TcxDBLookupComboBox(Sender).Style.Color := clWindow
  else
    TcxDBLookupComboBox(Sender).Style.Color := $008080FF;
end;

procedure TfrmEmployee.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datEmployee.State in [dsEdit, dsInsert]) or
      (datEval.State in [dsEdit, dsInsert]) or
       (datFollowUp.State in [dsEdit, dsInsert]) or
        (datVerbals.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
      SaveAll
    else
      CancelAll;
  end;
  //Check for New Employee Request
  qryNewEmployeeRequest.Close;
  qryNewEmployeeRequest.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryNewEmployeeRequest.Open();
  if qryNewEmployeeRequest.RecordCount > 0 then
  begin
    if qryNewEmployeeRequest.FieldByName('SendToManager').AsBoolean then
    begin
      if (MessageDlg('Send Manager "New Employee Request"?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        cmdNewEmployeeRequest.ParamByName('EmployeeID').AsInteger := FEmployeeID;
        cmdNewEmployeeRequest.ParamByName('UserID').AsString := FUserID;
        cmdNewEmployeeRequest.Execute();

        spMangerNewHireRequest.ParamByName('@EMPLOYEEID').AsInteger := FEmployeeID;
        spMangerNewHireRequest.Execute();
      end;
    end;
  end;
end;

procedure TfrmEmployee.FormShow(Sender: TObject);
begin
  OpenLookups;
  GetEmployee(FEmployeeID);
  FDefaultPhotosPath := GetPhotosPath;
  OpenDialog1.InitialDir := FDefaultPhotosPath;
end;

procedure TfrmEmployee.GetEmployee(const aEmployeeID: integer);
begin
  FNewEmployee := False;
  datEmployee.Close;
  datEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  datEmployee.Open;

  if FEmployeeID = 0 then
  begin
    datEmployee.Insert;
//    edtBadgeNumber.SetFocus;
    if Length(FFirstName) > 0 then datEmployee.FieldByName('FirstName').AsString := FFirstName;
    if Length(FMiddleName) > 0 then datEmployee.FieldByName('MiddleName').AsString := FMiddleName;
    if Length(FLastName) > 0 then datEmployee.FieldByName('LastName').AsString := FLastName;
    edtPreferredFirstName.SetFocus;
    FNewEmployee := True;
  end
  else
  begin
    edtFirstName.SetFocus;
  end;

  GetEvaluations(FEmployeeID);
  GetFollowUps(FEmployeeID);
  GetVerbals(FEmployeeID);
  GetPhoneListCount;
end;

procedure TfrmEmployee.GetEvaluations(const aEmployeeID: integer);
begin
  datEval.Close;
  datEval.ParamByName('EmployeeID').Value := FEmployeeID;
  datEval.Open;
end;

procedure TfrmEmployee.GetFollowUps(const aEmployeeID: integer);
begin
  datFollowUp.Close;
  datFollowUp.ParamByName('EmployeeID').Value := FEmployeeID;
  datFollowUp.Open;
end;

function TfrmEmployee.GetNoticesCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryNotices.Close;
  qryNotices.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryNotices.Open;
  if qryNotices.RecordCount = 1 then
    Result := qryNotices.FieldByName('Notices').AsInteger;
  qryNotices.Close;
end;

procedure TfrmEmployee.GetPhoneListCount;
begin
  qryPhoneListCount.Close;
  qryPhoneListCount.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryPhoneListCount.Open();
  if qryPhoneListCount.RecordCount = 1 then
    btnPhoneList.Caption := 'Add to Phone List ('+qryPhoneListCount.FieldByName('PhoneListCount').AsString+')'
  else
    btnPhoneList.Caption := 'Add to Phone List (0)';
end;

function TfrmEmployee.GetPhotosPath: String;
begin
  Result := '';
  qryPhotosPath.Close;
  qryPhotosPath.Open();
  if qryPhotosPath.RecordCount = 1 then
    Result := qryPhotosPath.FieldByName('Value').AsString;
  qryPhotosPath.Close;
end;

function TfrmEmployee.GetPointsCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryPoints.Close;
  qryPoints.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryPoints.Open;
  if qryPoints.RecordCount = 1 then
    Result := qryPoints.FieldByName('Points').AsInteger;
  qryPoints.Close;
end;

function TfrmEmployee.GetPremiumPayCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryPremiumPays.Close;
  qryPremiumPays.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryPremiumPays.Open;

  if qryPremiumPays.RecordCount = 1 then
    Result := qryPremiumPays.FieldByName('PremiumPays').AsInteger;
  qryPremiumPays.Close;
end;

procedure TfrmEmployee.GetVerbals(const aEmployeeID: integer);
begin
  datVerbals.Close;
  datVerbals.ParamByName('EmployeeID').Value := FEmployeeID;
  datVerbals.Open;
end;

function TfrmEmployee.GetVerbalsCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryVerbals.Close;
  qryVerbals.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryVerbals.Open;

  if qryVerbals.RecordCount = 1 then
    Result := qryVerbals.FieldByName('Verbals').AsInteger;
  qryVerbals.Close;
end;

function TfrmEmployee.HasFutureEvals(const aEmployeeID: integer;
  const aTerminationDate: TDateTime): Boolean;
begin
  Result := False;
  qryFutureEvals.Close;
  qryFutureEvals.ParamByName('EmployeeID').Value := aEmployeeID;
  qryFutureEvals.ParamByName('TerminationDate').Value := aTerminationDate;
  qryFutureEvals.Open;
  if qryFutureEvals.RecordCount = 1 then
  begin
    Result := qryFutureEvals.FieldByName('HasFurureEvals').AsInteger > 0;
  end;
  qryFutureEvals.Close;
end;

procedure TfrmEmployee.LaunchBiggerMemo(aMemo: TcxDBMemo);
var
  frmMemo: TfrmMemo;
  before: TStrings;
begin
  Screen.Cursor := crHourGlass;
  frmMemo := TfrmMemo.Create(Self);
  try
    before := aMemo.Lines;
    frmMemo.Text := before;
    if frmMemo.ShowModal = mrOK then
    begin
      aMemo.Lines := frmMemo.Text;
    end
    else
    begin

    end;
  finally
    frmMemo.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployee.mNotesDblClick(Sender: TObject);
begin
  LaunchBiggerMemo((Sender as TcxDBMemo));
end;

procedure TfrmEmployee.OpenLookups;
begin
  dmEmployees.qryStatus.Close;
  dmEmployees.qryStatus.Open();

  dmEmployees.qryEvalTypes.Close;
  dmEmployees.qryEvalTypes.Open();

  dmEmployees.qryMainDepartments.Close;
  dmEmployees.qryMainDepartments.Open();

  dmEmployees.qryJobTitles.Close;
  dmEmployees.qryJobTitles.Open();

  dmEmployees.qryManagersList.Close;
  dmEmployees.qryManagersList.Open();

  dmEmployees.qryEmployees.Close;
  dmEmployees.qryEmployees.Open();

  dmEmployees.qryEEOC.Close;
  dmEmployees.qryEEOC.Open();

  dmEmployees.qryLocations.Close;
  dmEmployees.qryLocations.Open();

  dmEmployees.qryWorkerCategories.Close;
  dmEmployees.qryWorkerCategories.Open();

  dmEmployees.qryTermReason.Close;
  dmEmployees.qryTermReason.Open();

  dmEmployees.qryDeptEmployees.Close;
  dmEmployees.qryDeptEmployees.Open();

  dmEmployees.qryWarningTypes.Close;
  dmEmployees.qryWarningTypes.Open();

  dmEmployees.qryPayRate.Close;
  dmEmployees.qryPayRate.Open();

  dmEmployees.qryRefferedBy.Close;
  dmEmployees.qryRefferedBy.Open();
end;

procedure TfrmEmployee.SaveAll;
begin
  SaveEmployee;
  SaveEval;
  SaveFollowUp;
  SaveVerbals;
end;

procedure TfrmEmployee.SaveEmployee;
begin
  if datEmployee.State in [dsEdit, dsInsert] then datEmployee.Post;
  if not(datEmployee.FieldByName('TerminationDate').IsNull) then
  begin
    if HasFutureEvals(FEmployeeID,datEmployee.FieldByName('TerminationDate').AsDateTime) then
    begin
      if (MessageDlg('Remove Future Evals?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        cmdRemoveFutureEvals.ParamByName('EmployeeID').Value := FEmployeeID;
        cmdRemoveFutureEvals.ParamByName('TerminationDate').Value := datEmployee.FieldByName('TerminationDate').AsDateTime;
        cmdRemoveFutureEvals.Execute;
        GetEvaluations(FEmployeeID);
      end;
    end;
  end;
end;

procedure TfrmEmployee.SaveEval;
begin
  if datEval.State in [dsEdit, dsInsert] then datEval.Post;
end;

procedure TfrmEmployee.SaveFollowUp;
begin
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
end;

procedure TfrmEmployee.SaveVerbals;
begin
  if datVerbals.State in [dsEdit, dsInsert] then datVerbals.Post;
end;

procedure TfrmEmployee.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployee.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmEmployee.tvEvalDblClick(Sender: TObject);
var
  frmEvaluation: TfrmEvaluation;
  iRecordID : integer;
  FID: integer;
begin
  Screen.Cursor := crHourGlass;

  if tvEval.Controller.SelectedRecordCount = 0 then
  begin
    FID := 0;
  end
  else
  begin
    iRecordID := tvEval.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvEval.DataController.GetValue(iRecordID, tvEvalID.Index)),0);
  end;

  frmEvaluation := TfrmEvaluation.Create(Self);
  try
    frmEvaluation.ID := FID;
    frmEvaluation.EmployeeID := FEmployeeID;
    frmEvaluation.ManagerID := datEmployee.FieldByName('ManagerID').AsInteger;
    frmEvaluation.UserID := FUserID;
    frmEvaluation.ShowModal;
  finally
    frmEvaluation.Release;
  end;

  GetEvaluations(FEmployeeID);
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployee.tvEvalEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
   AAllow := False;
end;

procedure TfrmEmployee.tvVerbalsDblClick(Sender: TObject);
var
  frmEmployeeVerbalsDEF: TfrmEmployeeVerbalsDEF;
  iRecordID : integer;
  FID: integer;
begin
  Screen.Cursor := crHourGlass;

  if tvVerbals.Controller.SelectedRecordCount = 0 then
  begin
    FID := 0;
  end
  else
  begin
    iRecordID := tvVerbals.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvVerbals.DataController.GetValue(iRecordID, tvVerbalsID.Index)),0);
  end;

  frmEmployeeVerbalsDEF := TfrmEmployeeVerbalsDEF.Create(Self);
  try
    frmEmployeeVerbalsDEF.ID := FID;
    frmEmployeeVerbalsDEF.EmployeeID := FEmployeeID;
    frmEmployeeVerbalsDEF.UserID := FUserID;
    frmEmployeeVerbalsDEF.ShowModal;
  finally
    frmEmployeeVerbalsDEF.Release;
  end;

  GetVerbals(FEmployeeID);
  Screen.Cursor := crDefault;
end;

end.
