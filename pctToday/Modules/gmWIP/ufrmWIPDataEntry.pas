unit ufrmWIPDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin,
  StdCtrls, dxSkinsCore, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit, cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCalc, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTPrint,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.UITypes, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  Datasnap.DBClient, Datasnap.Provider, MidasLib, RecError, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxDBEditorLnks, dxPSTextLnk, dxUIAClasses;

type
  TfrmWIPDataEntry = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblContractor: TcxLabel;
    lblJobnum: TcxLabel;
    lblSalesRep: TcxLabel;
    lblJobName: TcxLabel;
    lblJobLocation: TcxLabel;
    lblPart: TcxLabel;
    lblFinalizedAmount: TLabel;
    lblFinalizedDate: TLabel;
    lblShipped: TLabel;
    lblWIPpercentDate: TLabel;
    Label6: TLabel;
    lblCurrentpercent: TLabel;
    edFinalizedAmount: TcxDBCurrencyEdit;
    edFinalizedDate: TcxDBDateEdit;
    lblCurrentAmount: TLabel;
    edShippedDate: TcxDBDateEdit;
    edWIPDate: TcxDBDateEdit;
    edCurrentWIPPercent: TcxDBTextEdit;
    edCurrentWIPAmount: TcxDBCurrencyEdit;
    edJobnum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    gbWIPHistory: TGroupBox;
    grdWIPCalc: TcxGrid;
    tvWIPCalc: TcxGridDBTableView;
    tvWIPCalcLoggedInDate: TcxGridDBColumn;
    tvWIPCalcLoggedInBy: TcxGridDBColumn;
    tvWIPCalcPercentDate: TcxGridDBColumn;
    tvWIPCalcCurrentPercent: TcxGridDBColumn;
    tvWIPCalcCurrentAmount: TcxGridDBColumn;
    tvWIPCalcAddedPercent: TcxGridDBColumn;
    tvWIPCalcAddedAmount: TcxGridDBColumn;
    lvWIPCalc: TcxGridLevel;
    popWIP: TJvPopupMenu;
    DeleteSelectedRecord1: TMenuItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTPrint1: TPCTPrint;
    tvWIPCalcCurrentLF: TcxGridDBColumn;
    tvWIPCalcAddedLF: TcxGridDBColumn;
    lblCurrentWIPLF: TLabel;
    Label1: TLabel;
    edFinalizedLF: TcxDBTextEdit;
    edCurrentWIPLF: TcxDBTextEdit;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datWIP: TADODataSet;
    dsWIP: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updPCJobData: TADOCommand;
    datWIPID: TAutoIncField;
    datWIPJobID: TIntegerField;
    datWIPJobnum: TFloatField;
    datWIPPart: TStringField;
    datWIPLoggedInDate: TDateTimeField;
    datWIPLoggedInBy: TStringField;
    datWIPPercentDate: TDateTimeField;
    datWIPCurrentPercent: TFloatField;
    datWIPCurrentAmount: TBCDField;
    datWIPAddedPercent: TFloatField;
    datWIPAddedAmount: TBCDField;
    datWIPCurrentLF: TFloatField;
    datWIPAddedLF: TFloatField;
    datWIPDate: TDateTimeField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvWIPCalcCurrentPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormatEditFieldAsPercent(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure tvWIPCalcCurrentPercentPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DeleteSelectedRecord1Click(Sender: TObject);
    procedure tvWIPCalcColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvWIPCalcEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWIPCalcEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvWIPCalcPercentDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datWIPBeforePost(DataSet: TDataSet);
    procedure datWIPNewRecord(DataSet: TDataSet);
    procedure datWIPAfterPost(DataSet: TDataSet);
    procedure tvWIPCalcCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvWIPCalcKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FJobID: integer;
    FUserID: String;
    FWIPDate: TDateTime;
    { Private declarations }
    function ValidateGridData: Boolean;
    function VarNullToZero(varValue: Variant):String;
    procedure SetJobID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWIP(const aJobID: integer);
    procedure SetUserID(const Value: String);
    procedure SetWIPDATE(const Value: TDateTime);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property WIPDate: TDateTime read FWIPDate write SetWIPDATE;
  end;

var
  frmWIPDataEntry: TfrmWIPDataEntry;

implementation

uses uGasBinder, udmWIP, ufrmWIP, pctUserClass;

{$R *.dfm}

procedure TfrmWIPDataEntry.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled then
  begin
    if MessageDlg(
      'You have new data that has not been posted to the database.'
        + #10 + #13 + 'Do you want to post this data now?',
          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPost.Click
    else
      btnCancel.Click;
  end;
end;

procedure TfrmWIPDataEntry.FormCreate(Sender: TObject);
begin
  pnlJobInfo.Enabled := False;
end;

procedure TfrmWIPDataEntry.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);
  GetWIP(FJobID);
end;

procedure TfrmWIPDataEntry.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmWIPDataEntry.GetWIP(const aJobID: integer);
begin
  datWIP.Close;
  datWIP.Parameters.ParamByName('JobID').Value := aJobID;
  datWIp.Open;
end;

procedure TfrmWIPDataEntry.tvWIPCalcCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmWIPDataEntry.tvWIPCalcColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmWIPDataEntry.tvWIPCalcCurrentPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) OR (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWIPDataEntry.FormatEditFieldAsPercent(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
if (Sender.AsString <> NULL) OR (Sender.AsString <> '') then
    Text := FloatToStr(Sender.AsFloat * 100) + '%';
end;

procedure TfrmWIPDataEntry.tvWIPCalcCurrentPercentPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  //validate required calculation data
  if edFinalizedAmount.Text = '' then Exit;

  // first, calculate the Current Amount from current percent entered
  tvWIPCalc.DataController.DataSet.FieldValues['CurrentPercent'] := DisplayValue;
  tvWIPCalc.DataController.DataSet.FieldValues['CurrentAmount'] := DisplayValue * edFinalizedAmount.DataBinding.Field.Value;
  tvWIPCalc.DataController.DataSet.FieldValues['CurrentLF'] := DisplayValue * VarNullToZero(edFinalizedLF.DataBinding.Field.Value);

  // now, calculate Added Percent on 1st New Record
  if (DisplayValue = '') or (VarIsNull(DisplayValue)) then // validate first!
     Exit;
  // if recordcount is zero, then added percent is 100 - current percent
  if tvWIPCalc.DataController.DataSet.RecordCount = 0 then  // if first record
    tvWIPCalc.DataController.DataSet.FieldValues['AddedPercent'] := DisplayValue
  // otherwise, calculate added percent from last WIP Entry
  else
    tvWIPCalc.DataController.DataSet.FieldValues['AddedPercent'] := DisplayValue - edCurrentWIPPercent.DataBinding.Field.Value;

  // also, calculate added amount on 1st New Record
  if tvWIPCalc.DataController.DataSet.RecordCount = 0 then
    tvWIPCalc.DataController.DataSet.FieldValues['AddedAmount'] := tvWIPCalc.DataController.DataSet.FieldValues['CurrentAmount']
  //otherwise, calculate added amount from last WIP Entry
  else
    tvWIPCalc.DataController.DataSet.FieldValues['AddedAmount'] :=
    tvWIPCalc.DataController.DataSet.FieldValues['CurrentAmount'] - edCurrentWIPAmount.DataBinding.Field.Value;

  // also, calculate added lf on 1st New Record
  if tvWIPCalc.DataController.DataSet.RecordCount = 0 then
    tvWIPCalc.DataController.DataSet.FieldValues['AddedLF'] := tvWIPCalc.DataController.DataSet.FieldValues['CurrentLF']
  //otherwise, calculate added amount from last WIP Entry
  else
    tvWIPCalc.DataController.DataSet.FieldValues['AddedLF'] :=
    tvWIPCalc.DataController.DataSet.FieldValues['CurrentLF'] - VarNullToZero(edCurrentWIPLF.DataBinding.Field.Value);

  Error := False;
end;

function TfrmWIPDataEntry.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


function TfrmWIPDataEntry.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;


procedure TfrmWIPDataEntry.tvWIPCalcEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvWIPCalc.Controller.FocusedRowIndex = -1) and
      ((UpperCase(FUserID) = 'DEBV') or (pctuser.SecLvl = 111))) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWIPDataEntry.tvWIPCalcEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWIPDataEntry.tvWIPCalcKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvWIPCalc.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmWIPDataEntry.tvWIPCalcPercentDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sDate : String;
begin
  sDate := VarToStr(DisplayValue);
  if sDate < '1/1/2014' then
  begin
    MessageDlg('Please check the WIP Date.', mtError, [mbOK], 0);
    tvWIPCalcPercentDate.DataBinding.Field.Clear;
    tvWIPCalcPercentDate.Focused;
    exit;
  end;
end;

procedure TfrmWIPDataEntry.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmWIPDataEntry.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmWIPDataEntry.SetWIPDATE(const Value: TDateTime);
begin
  FWIPDate := Value;
end;

//validate required WIP information
function TfrmWIPDataEntry.ValidateGridData: Boolean;
var
  I: Integer;
  bError: Boolean;
  lstErrors: TStringList;
  strErr: String;
begin
  // validate data entry
  lstErrors := TStringList.Create;
  bError := False;
  strErr := '';
  Result := True;    //validate success

  if tvWIPCalcPercentDate.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('WIP Date');
  end;

  if tvWIPCalcPercentDate.EditValue < '1/1/2013' then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('WIP Year');
  end;

  if tvWIPCalcCurrentPercent.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Current Percent');
  end;

  if bError then
  begin
    for I := 0 to lstErrors.Count - 1 do
      if i = 0 then
        strErr := lstErrors[i]
      else
        strErr := strErr + ', ' + lstErrors[i];
    MessageDlg('Please check the below required fields:'+#13+#10 + strErr, mtError, [mbOK], 0);
  end;
end;

procedure TfrmWIPDataEntry.acCancelExecute(Sender: TObject);
begin
  datWIP.Cancel;
end;

procedure TfrmWIPDataEntry.acSaveExecute(Sender: TObject);
begin
  if datWIP.State in [dsEdit, dsInsert] then datWIP.Post;
end;

procedure TfrmWIPDataEntry.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datWIP.Active and (datWIP.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWIPDataEntry.datWIPAfterPost(DataSet: TDataSet);
begin
  updPCJobData.Parameters.ParamByName('JobID').Value := FJobID;
  updPCJobData.Execute;
  qryJobInfo.Close;
  qryJobInfo.Open;
end;

procedure TfrmWIPDataEntry.datWIPBeforePost(DataSet: TDataSet);
begin
  if not ValidateGridData then abort;
end;

procedure TfrmWIPDataEntry.datWIPNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('JobNum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  Dataset.FieldByName('PercentDate').AsDateTime := FWIPDate;
end;

procedure TfrmWIPDataEntry.DeleteSelectedRecord1Click(Sender: TObject);
begin
  if (UpperCase(FUserID) = 'DEBV') OR (UpperCase(FUserID) = 'SANDRAR') then
  begin
    with tvWIPCalc do
    begin
      Controller.DeleteSelection;
    end;    // with
  end
  else
    MessageDlg('You do not have permisson to do this, please contact an administrator.', mtError, [mbOK],0);
end;

end.
