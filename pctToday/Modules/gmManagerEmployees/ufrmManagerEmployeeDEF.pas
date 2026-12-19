unit ufrmManagerEmployeeDEF;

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
  TfrmManagerEmployeeDEF = class(TForm)
    dsEmployee: TDataSource;
    ActionToolBar1: TActionToolBar;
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
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtFirstName: TcxDBTextEdit;
    edtMiddleName: TcxDBTextEdit;
    edtLastName: TcxDBTextEdit;
    edtHireDate: TcxDBDateEdit;
    mNotes: TcxDBMemo;
    cbManagerID: TcxDBLookupComboBox;
    cbJobTitleID: TcxDBLookupComboBox;
    edtBadgeNumber: TcxDBCurrencyEdit;
    edtEmployeePhoto: TcxImage;
    Label16: TLabel;
    edtWorkEmail: TcxDBTextEdit;
    Label18: TLabel;
    edtWorkPhone: TcxDBTextEdit;
    cbGender: TcxDBComboBox;
    Label20: TLabel;
    Label21: TLabel;
    cbLocationID: TcxDBLookupComboBox;
    qryEval: TFDQuery;
    datFollowUp: TFDQuery;
    qryPhotosPath: TFDQuery;
    qryFutureEvals: TFDQuery;
    datEmployee: TFDQuery;
    cmdRemoveFutureEvals: TFDCommand;
    Label13: TLabel;
    Label14: TLabel;
    cbEEOC: TcxDBLookupComboBox;
    cbFLSA: TcxDBComboBox;
    Label22: TLabel;
    cbWorkerCategoryID: TcxDBLookupComboBox;
    Label12: TLabel;
    cbMainDepartmentID: TcxDBLookupComboBox;
    btnPoints: TButton;
    qryPoints: TFDQuery;
    btnVerbals: TButton;
    qryVerbals: TFDQuery;
    edtPreferredFirstName: TcxDBTextEdit;
    Label26: TLabel;
    spHelpdeskNewUser: TFDStoredProc;
    btnNotices: TButton;
    qryNotices: TFDQuery;
    spHelpdeskTermUser: TFDStoredProc;
    edtPreferredLastName: TcxDBTextEdit;
    Label27: TLabel;
    qryBadgeFound: TFDQuery;
    btnPremiumPay: TButton;
    qryPremiumPays: TFDQuery;
    Label33: TLabel;
    edtOnLeaveDate: TcxDBDateEdit;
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
    dxComponentPrinter1: TdxComponentPrinter;
    pnlPrint: TPanel;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    acPrint: TAction;
    dsPerformance: TDataSource;
    datPerformance: TFDQuery;
    pnlEmployeePerformance: TJvCaptionPanel;
    grdPerformance: TcxGrid;
    tvPerformance: TcxGridDBTableView;
    tvPerformanceID: TcxGridDBColumn;
    tvPerformanceEmployeeID: TcxGridDBColumn;
    tvPerformanceLogInDate: TcxGridDBColumn;
    tvPerformanceLoggedInBy: TcxGridDBColumn;
    tvPerformanceDate: TcxGridDBColumn;
    tvPerformanceMainCategory: TcxGridDBColumn;
    tvPerformanceSubCategory: TcxGridDBColumn;
    tvPerformanceComments: TcxGridDBColumn;
    lvPerformance: TcxGridLevel;
    Label4: TLabel;
    edtPersonalPhone: TcxDBTextEdit;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnClearPhotoClick(Sender: TObject);
    procedure btnAssignPhotoClick(Sender: TObject);
    procedure edtEmployeePhotoDblClick(Sender: TObject);
    procedure tvEvalEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datEmployeeAfterPost(DataSet: TDataSet);
    procedure datEmployeeAfterOpen(DataSet: TDataSet);
    procedure datEmployeeNewRecord(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datEmployeeBeforePost(DataSet: TDataSet);
    procedure btnPointsClick(Sender: TObject);
    procedure btnVerbalsClick(Sender: TObject);
    procedure datVerbalsNewRecord(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure edtBadgeNumberExit(Sender: TObject);
    procedure btnPremiumPayClick(Sender: TObject);
    procedure edtMainDepartmentIDPropertiesChange(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure datPerformanceNewRecord(DataSet: TDataSet);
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
    procedure GetPerformance(const aEmployeeID: integer);
    procedure SaveAll;
    procedure CancelAll;
    procedure CancelEmployee;
    procedure CancelFollowUp;
    procedure CancelPerformance;
    procedure SaveEmployee;
    procedure SaveFollowUp;
    procedure SavePerformance;
    function GetPhotosPath(): String;
    function HasFutureEvals(const aEmployeeID: integer; const aTerminationDate: TDateTime): Boolean;
    function GetPointsCount(const aEmployeeID: integer): integer;
    function GetVerbalsCount(const aEmployeeID: integer): integer;
    function GetNoticesCount(const aEmployeeID: integer): integer;
    function GetPremiumPayCount(const aEmployeeID: integer): integer;
    function BadgeNumberFound(const aBadgeNumber: integer): String;
  public
    { Public declarations }
    FDepartmentID : integer;
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
    property FirstName: String read FFirstName write FFirstName;
    property MiddleName: String read FMiddleName write FMiddleName;
    property LastName: String read FLastName write FLastName;
  end;

var
  frmManagerEmployeeDEF: TfrmManagerEmployeeDEF;

implementation

{$R *.dfm}

uses udmManagerEmployees, ufrmLargeImageHR, ufrmEmployeePremiumPay, ufrmEmployeePremiumPayDEF,
  ufrmEmployeeVerbals, ufrmEmployeePoints, ufrmEvaluation;

//, ufrmEvaluation,
//  ufrmManagerEmployeeDEFPoints, ufrmManagerEmployeeDEFVerbals, ufrmMemo, ufrmManagerEmployeeDEFVerbalsDEF,
//  ufrmChangelogEmployeeDepartment, ufrmManagerEmployeeDEFPremiumPay,
//  ufrmChangelogEmployeeAutoInsurance, ufrmChangelogEmployeeHire,
//  ufrmChangelogEmployeeAutoLicense, ufrmChangelogEmployeeOnLeave;

{ TfrmManagerEmployeeDEF }

procedure TfrmManagerEmployeeDEF.acCancelExecute(Sender: TObject);
begin
  CancelAll;
  if FEmployeeID < 1 then Close;
end;

procedure TfrmManagerEmployeeDEF.acNewExecute(Sender: TObject);
begin
  SaveAll;
  datEmployee.Insert;
end;

procedure TfrmManagerEmployeeDEF.acPrintExecute(Sender: TObject);
begin
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmManagerEmployeeDEF.acSaveExecute(Sender: TObject);
begin
  SaveAll;
end;

procedure TfrmManagerEmployeeDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmployee.Active and (datEmployee.State in [dsEdit, dsInsert]) or
    datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;

  btnPoints.Enabled := FEmployeeID <> 0;
  btnVerbals.Enabled := FEmployeeID <> 0;
  btnNotices.Enabled := FEmployeeID <> 0;
  btnPremiumPay.Enabled := FEmployeeID <> 0;
end;

function TfrmManagerEmployeeDEF.BadgeNumberFound(const aBadgeNumber: integer): String;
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

procedure TfrmManagerEmployeeDEF.btnAssignPhotoClick(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.btnClearPhotoClick(Sender: TObject);
begin
  edtEmployeePhoto.Clear;
  if not(datEmployee.State in [dsEdit, dsinsert]) then datEmployee.Edit;
  datEmployee.FieldByName('PhotoFileName').Clear;
end;

procedure TfrmManagerEmployeeDEF.btnPointsClick(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.btnPremiumPayClick(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.btnVerbalsClick(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.Button1Click(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.CancelAll;
begin
  CancelEmployee;
  CancelFollowUp;
  CancelPerformance;
end;

procedure TfrmManagerEmployeeDEF.CancelEmployee;
begin
  datEmployee.Cancel;
end;

procedure TfrmManagerEmployeeDEF.CancelFollowUp;
begin
  datFollowUp.Cancel;
end;

procedure TfrmManagerEmployeeDEF.CancelPerformance;
begin
  datPerformance.Cancel;
end;

procedure TfrmManagerEmployeeDEF.datEmployeeAfterOpen(DataSet: TDataSet);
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

procedure TfrmManagerEmployeeDEF.datEmployeeAfterPost(DataSet: TDataSet);
begin
  FEmployeeID := DataSet.FieldByName('ID').AsInteger;
  GetEmployee(FEmployeeID);
end;

procedure TfrmManagerEmployeeDEF.datEmployeeBeforePost(DataSet: TDataSet);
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
end;

procedure TfrmManagerEmployeeDEF.datEmployeeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CreatedBy').AsString := FUserID;
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
  DataSet.FieldByName('StatusID').AsInteger := 5;
end;

procedure TfrmManagerEmployeeDEF.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmManagerEmployeeDEF.datPerformanceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('EmployeeID').AsInteger := datEmployee.FieldByName('mfgEmployeeID').AsInteger;
  DataSet.FieldByName('PerformanceDate').AsDateTime := Now;
end;

procedure TfrmManagerEmployeeDEF.datVerbalsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmManagerEmployeeDEF.edtBadgeNumberExit(Sender: TObject);
var
  BadgeFound: String;
begin
  BadgeFound := BadgeNumberFound(Round(edtBadgeNumber.Value));
  if Length(BadgeFound) > 0 then
  begin
    MessageDlg('Badge # already in use by '+BadgeFound, mtError, [mbOK], 0);
  end;
end;

procedure TfrmManagerEmployeeDEF.edtEmployeePhotoDblClick(Sender: TObject);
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

procedure TfrmManagerEmployeeDEF.edtMainDepartmentIDPropertiesChange(Sender: TObject);
begin
  if Length(TcxDBLookupComboBox(Sender).Text) > 0 then
    TcxDBLookupComboBox(Sender).Style.Color := clWindow
  else
    TcxDBLookupComboBox(Sender).Style.Color := $008080FF;
end;

procedure TfrmManagerEmployeeDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datEmployee.State in [dsEdit, dsInsert]) or
       (datFollowUp.State in [dsEdit, dsInsert]) then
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

procedure TfrmManagerEmployeeDEF.FormShow(Sender: TObject);
begin
  OpenLookups;
  GetEmployee(FEmployeeID);
  FDefaultPhotosPath := GetPhotosPath;
  OpenDialog1.InitialDir := FDefaultPhotosPath;
  ActionToolBar1.SetFocus;
end;

procedure TfrmManagerEmployeeDEF.GetEmployee(const aEmployeeID: integer);
begin
  FNewEmployee := False;
  datEmployee.Close;
  datEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  datEmployee.Open;

  GetPerformance(datEmployee.FieldByName('mfgEmployeeID').AsInteger);
  GetEvaluations(FEmployeeID);
  GetFollowUps(FEmployeeID);
end;

procedure TfrmManagerEmployeeDEF.GetEvaluations(const aEmployeeID: integer);
begin
  qryEval.Close;
  qryEval.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEval.Open;
end;

procedure TfrmManagerEmployeeDEF.GetFollowUps(const aEmployeeID: integer);
begin
  datFollowUp.Close;
  datFollowUp.ParamByName('EmployeeID').Value := FEmployeeID;
  datFollowUp.Open;
end;

function TfrmManagerEmployeeDEF.GetNoticesCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryNotices.Close;
  qryNotices.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryNotices.Open;
  if qryNotices.RecordCount = 1 then
    Result := qryNotices.FieldByName('Notices').AsInteger;
  qryNotices.Close;
end;

procedure TfrmManagerEmployeeDEF.GetPerformance(const aEmployeeID: integer);
begin
  datPerformance.Close;
  datPerformance.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  datPerformance.Open();
end;

function TfrmManagerEmployeeDEF.GetPhotosPath: String;
begin
  Result := '';
  qryPhotosPath.Close;
  qryPhotosPath.Open();
  if qryPhotosPath.RecordCount = 1 then
    Result := qryPhotosPath.FieldByName('Value').AsString;
  qryPhotosPath.Close;
end;

function TfrmManagerEmployeeDEF.GetPointsCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryPoints.Close;
  qryPoints.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryPoints.Open;
  if qryPoints.RecordCount = 1 then
    Result := qryPoints.FieldByName('Points').AsInteger;
  qryPoints.Close;
end;

function TfrmManagerEmployeeDEF.GetPremiumPayCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryPremiumPays.Close;
  qryPremiumPays.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryPremiumPays.Open;

  if qryPremiumPays.RecordCount = 1 then
    Result := qryPremiumPays.FieldByName('PremiumPays').AsInteger;
  qryPremiumPays.Close;
end;

function TfrmManagerEmployeeDEF.GetVerbalsCount(const aEmployeeID: integer): integer;
begin
  Result := 0;
  qryVerbals.Close;
  qryVerbals.ParamByName('EmployeeID').AsInteger := aEmployeeID;
  qryVerbals.Open;

  if qryVerbals.RecordCount = 1 then
    Result := qryVerbals.FieldByName('Verbals').AsInteger;
  qryVerbals.Close;
end;

function TfrmManagerEmployeeDEF.HasFutureEvals(const aEmployeeID: integer;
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

procedure TfrmManagerEmployeeDEF.OpenLookups;
begin
  dmManagerEmployees.qryStatus.Close;
  dmManagerEmployees.qryStatus.Open();

  dmManagerEmployees.qryEvalTypes.Close;
  dmManagerEmployees.qryEvalTypes.Open();

  dmManagerEmployees.qryMainDepartments.Close;
  dmManagerEmployees.qryMainDepartments.Open();

  dmManagerEmployees.qryJobTitles.Close;
  dmManagerEmployees.qryJobTitles.Open();

  dmManagerEmployees.qryManagersList.Close;
  dmManagerEmployees.qryManagersList.Open();

  dmManagerEmployees.qryEmployees.Close;
  dmManagerEmployees.qryEmployees.Open();

  dmManagerEmployees.qryEEOC.Close;
  dmManagerEmployees.qryEEOC.Open();

  dmManagerEmployees.qryLocations.Close;
  dmManagerEmployees.qryLocations.Open();

  dmManagerEmployees.qryWorkerCategories.Close;
  dmManagerEmployees.qryWorkerCategories.Open();
end;

procedure TfrmManagerEmployeeDEF.SaveAll;
begin
  SaveEmployee;
  SaveFollowUp;
  SavePerformance;
end;

procedure TfrmManagerEmployeeDEF.SaveEmployee;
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

procedure TfrmManagerEmployeeDEF.SaveFollowUp;
begin
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
end;

procedure TfrmManagerEmployeeDEF.SavePerformance;
begin
  if datPerformance.State in dsEditModes then datPerformance.Post;
end;

procedure TfrmManagerEmployeeDEF.tvEvalEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
   AAllow := False;
end;

end.
