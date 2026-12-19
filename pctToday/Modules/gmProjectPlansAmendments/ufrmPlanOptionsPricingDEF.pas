unit ufrmPlanOptionsPricingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxLabel, System.UITypes,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Menus, cxButtons;

type
  TfrmPlanOptionsPricingDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlArchitectural: TJvCaptionPanel;
    datOptionsPricing: TFDQuery;
    dsOptionsPricing: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtVersion: TcxDBCurrencyEdit;
    pnlPlanNotes: TJvCaptionPanel;
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    tvPlansID: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansOptionsPricingID: TcxGridDBColumn;
    tvPlansVersion: TcxGridDBColumn;
    tvPlansNotes: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    tvPlansSortOrder: TcxGridDBColumn;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    updProjectOptionsPricing: TFDCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogFieldMeasureBooksID: TcxGridDBColumn;
    tvChangeLogPCOStatusID: TcxGridDBColumn;
    tvChangeLogNotes: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    tvPlansPCOStatus: TcxGridDBColumn;
    tvPlansStatusNotes: TcxGridDBColumn;
    btnEditPricing: TcxButton;
    btnNew: TcxButton;
    qryNextVersion: TFDQuery;
    cmdAdd: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datOptionsPricingBeforePost(DataSet: TDataSet);
    procedure datOptionsPricingAfterPost(DataSet: TDataSet);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure btnEditPricingClick(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datOptionsPricingNewRecord(DataSet: TDataSet);
  private
    FOptionsPricingID: integer;
    FUserID: String;
    FProjectID: integer;
    function GetNextVersion(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property OptionsPricingID: integer read FOptionsPricingID write FOptionsPricingID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPlanOptionsPricingDEF: TfrmPlanOptionsPricingDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmChangeLogPCOStatus, ufrmOptionsPriceDEF;

procedure TfrmPlanOptionsPricingDEF.acCancelExecute(Sender: TObject);
begin
  datOptionsPricing.Cancel;
  datChangeLog.Cancel;
end;

procedure TfrmPlanOptionsPricingDEF.acNewExecute(Sender: TObject);
begin
  if datOptionsPricing.State in dsEditModes then datOptionsPricing.Post;
  if datChangeLog.State in dsEditModes then datChangeLog.Post;
  datOptionsPricing.Insert;
end;

procedure TfrmPlanOptionsPricingDEF.acSaveExecute(Sender: TObject);
begin
  if datOptionsPricing.State in [dsEdit, dsInsert] then datOptionsPricing.Post;
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmPlanOptionsPricingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptionsPricing.Active and (datOptionsPricing.State in dsEditModes)) or
      (datChangeLog.Active and (datChangeLog.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPlanOptionsPricingDEF.btnEditPricingClick(Sender: TObject);
var
  frmOptionsPriceDEF: TfrmOptionsPriceDEF;
begin
  frmOptionsPriceDEF := TfrmOptionsPriceDEF.Create(Self);
  try
    frmOptionsPriceDEF.ProjectID := FProjectID;
    frmOptionsPriceDEF.ProjectOptionsPricingProgramID := FOptionsPricingID;
    frmOptionsPriceDEF.UserID := FUserID;
    frmOptionsPriceDEF.ShowModal;
  finally
    frmOptionsPriceDEF.Release;

    datOptionsPricing.Close;
    datOptionsPricing.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
    datOptionsPricing.Open();

    if datOptionsPricing.RecordCount = 1 then
    begin
      qryPlans.Close;
      qryPlans.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
      qryPlans.Open();
    end;
  end;
end;

procedure TfrmPlanOptionsPricingDEF.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updProjectOptionsPricing.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  updProjectOptionsPricing.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updProjectOptionsPricing.Execute;
end;

procedure TfrmPlanOptionsPricingDEF.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmPlanOptionsPricingDEF.datOptionsPricingAfterPost(DataSet: TDataSet);
begin
  FOptionsPricingID := DataSet.FieldByName('ID').AsInteger;

  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datOptionsPricing.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
    qryPlans.Open();
  end;
end;

procedure TfrmPlanOptionsPricingDEF.datOptionsPricingBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPlanOptionsPricingDEF.datOptionsPricingNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Version').AsInteger := GetNextVersion(FProjectID);
end;

procedure TfrmPlanOptionsPricingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datOptionsPricing.State in [dsEdit, dsInsert]) or
       (datChangeLog.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOptionsPricing.State in [dsEdit, dsInsert] then datOptionsPricing.Post;
      if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
    end
    else
    begin
      datOptionsPricing.Cancel;
      datChangeLog.Cancel;
    end;
  end;
end;

procedure TfrmPlanOptionsPricingDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangeLog.Close;
  datChangeLog.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  datChangeLog.Open();

  datOptionsPricing.Close;
  datOptionsPricing.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  datOptionsPricing.Open();

  if datOptionsPricing.RecordCount = 1 then
  begin
    qryPlans.Close;
    qryPlans.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
    qryPlans.Open();
  end;
end;

function TfrmPlanOptionsPricingDEF.GetNextVersion(
  const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextVersion.Close;
  qryNextVersion.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextVersion.Open();
  if qryNextVersion.RecordCount = 1 then
  begin
    Result := qryNextVersion.FieldByName('MaxVersion').AsInteger +1;
  end;
  qryNextVersion.Close;
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPlanOptionsPricingDEF.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPlanOptionsPricingDEF.tvPlansDblClick(Sender: TObject);
var
  iRecordID: integer;
  sID, sPlan, sPlanID: String;
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;
begin
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlanID.Index));
  sPlan := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlan.Index));

  frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
  try
    frmChangeLogPCOStatus.Category := 'Options Pricing';
    frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
    frmChangeLogPCOStatus.UserID := FUserID;
    frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
    frmChangeLogPCOStatus.Plan := sPlan;
    frmChangeLogPCOStatus.ShowModal;
  finally
    frmChangeLogPCOStatus.Release;
    qryPlans.Close;
    qryPlans.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
    qryPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPlanOptionsPricingDEF.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
   AAllow := False;
end;

end.
