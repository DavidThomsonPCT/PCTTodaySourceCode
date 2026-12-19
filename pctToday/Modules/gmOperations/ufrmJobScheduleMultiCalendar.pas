unit ufrmJobScheduleMultiCalendar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxDataUtils,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  Datasnap.DBClient, Datasnap.Provider, dxmdaset, System.DateUtils, dxScreenTip,
  dxCustomHint, cxHint, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.Types, Planner, PlannerMonthView, DBPlannerMonthView, Vcl.Grids,
  Vcl.DBGrids, cxVariants, dxBarBuiltInMenu, cxPC;

type
  TfrmJobScheduleMultiCalendar = class(TForm)
    dsJobSchedule: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    datJobSchedule: TFDQuery;
    datJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    lbljobnum: TLabel;
    lblpart: TLabel;
    edtPart: TcxDBTextEdit;
    lblcity: TLabel;
    edtJobLocation: TcxDBTextEdit;
    lblstate: TLabel;
    edState: TcxDBTextEdit;
    lblzip: TLabel;
    edZip: TcxDBTextEdit;
    lblcontractor: TLabel;
    edContractor: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryGetDate: TFDQuery;
    updJobSchedule: TFDCommand;
    Label2: TLabel;
    Label1: TLabel;
    edtStreetNum: TcxDBTextEdit;
    Label3: TLabel;
    edtStreetName: TcxDBTextEdit;
    Label4: TLabel;
    mDeliveryNotes: TcxDBMemo;
    datDelivery: TFDQuery;
    dsDelivery: TDataSource;
    Label5: TLabel;
    edtJobName: TcxDBTextEdit;
    cxHintStyleController1: TcxHintStyleController;
    btnAdmin: TToolButton;
    edtProjectID: TcxDBLookupComboBox;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    cmdChangeProject: TFDCommand;
    edtpdPlan: TcxDBTextEdit;
    Label6: TLabel;
    datJobScheduleJobID: TFMTBCDField;
    datJobScheduleProjectID: TIntegerField;
    datJobScheduleProductLineID: TIntegerField;
    datJobScheduleKeyField: TStringField;
    datJobScheduleMaterialDeliveryDate: TSQLTimeStampField;
    datJobScheduleMaterialDeliveryAdj: TIntegerField;
    datJobScheduleMaterialDeliveryActual: TSQLTimeStampField;
    datJobScheduleInstallStartDate: TSQLTimeStampField;
    datJobScheduleInstallStartAdj: TIntegerField;
    datJobScheduleInstallStartActual: TSQLTimeStampField;
    datJobScheduleInstallCompleteDate: TSQLTimeStampField;
    datJobScheduleInstallCompleteAdj: TIntegerField;
    datJobScheduleInstallCompleteActual: TSQLTimeStampField;
    datJobScheduleProductLine: TStringField;
    datJobScheduleStage: TStringField;
    datJobScheduleStageDate: TSQLTimeStampField;
    datJobScheduleMaterialDelivery: TIntegerField;
    datJobScheduleInstallStart: TIntegerField;
    datJobScheduleInstallComplete: TIntegerField;
    datJobScheduleSortOrder: TIntegerField;
    datJobScheduleMaterialDate: TDateTimeField;
    datJobScheduleStartDate: TDateTimeField;
    datJobScheduleCompleteDate: TDateTimeField;
    datJobScheduleMaterialAdj: TIntegerField;
    datJobScheduleStartAdj: TIntegerField;
    datJobScheduleCompleteAdj: TIntegerField;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    Label68: TLabel;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    datJobScheduleMaterialReceivedDate: TSQLTimeStampField;
    datJobScheduleMaterialReceivedAdj: TIntegerField;
    datJobScheduleMaterialRecAdj: TIntegerField;
    datJobScheduleMaterialReceivedActual: TSQLTimeStampField;
    datJobScheduleMaterialReceived: TIntegerField;
    datJobScheduleReceivedDate: TDateTimeField;
    qryCalSchedule: TFDQuery;
    dsCalSchedule: TDataSource;
    pnlCalendar: TPanel;
    cbProductLine: TcxComboBox;
    Label8: TLabel;
    cdsCalSchedule: TClientDataSet;
    dspCalSchedule: TDataSetProvider;
    qryValidDate: TFDQuery;
    dspNonWorkDays: TDataSetProvider;
    cdsNonWorkDays: TClientDataSet;
    qryNonWorkDays: TFDQuery;
    pnlMonth1: TPanel;
    pmvMonth1: TDBPlannerMonthView;
    pnlMonth2: TPanel;
    pmvMonth2: TDBPlannerMonthView;
    pnlMonth3: TPanel;
    pmvMonth3: TDBPlannerMonthView;
    qryJobProductLines: TFDQuery;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvScheduleCompleteAdjStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datDeliveryNewRecord(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure datJobScheduleCalcFields(DataSet: TDataSet);
    procedure edtCustomerExpectedDeliveryEnter(Sender: TObject);
    procedure pmvMonth1FieldsToItem(Sender: TObject; Fields: TFields;
      Item: TPlannerItem);
    procedure pnlJobInfoButtonClick(Sender: TObject; Button: TJvCapBtnStyle);
    procedure cxComboBox1PropertiesChange(Sender: TObject);
    procedure pmvMonth1DayDraw(Sender: TObject; Date: TDateTime;
      Canvas: TCanvas; ARect: TRect; Selected: Boolean);
  private
    FJobID: integer;
    FUserID: String;
    FProjectID: integer;
    procedure GetScheduleData;
    procedure SaveJobSchedule;
    function GetDate(const aJobID, aDays: integer): TDateTime;
    procedure GetJobInfo(const aJobID: integer);
    procedure LoadCalendar;
    procedure FilterProductLines(const aProductLine: String);
    procedure GetJobProductLines(const aJobID: integer);
//    function ValidDate(const aDate: TDateTime): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobScheduleMultiCalendar: TfrmJobScheduleMultiCalendar;

implementation

uses udmOperations, ugasBinder, ufrmCabExpectedDelvDate;

{$R *.dfm}

procedure TfrmJobScheduleMultiCalendar.acCancelExecute(Sender: TObject);
begin
  datDelivery.Cancel;
  datJobInfo.Cancel;
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  if datJobSchedule.ChangeCount > 0 then datJobSchedule.CancelUpdates;

  GetScheduleData
end;

procedure TfrmJobScheduleMultiCalendar.acSaveExecute(Sender: TObject);
begin
  if datDelivery.State in [dsEdit, dsInsert] then datDelivery.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;

  SaveJobSchedule;
  GetScheduleData;
end;

procedure TfrmJobScheduleMultiCalendar.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsCalSchedule.Active and
      ((cdsCalSchedule.State in [dsEdit, dsInsert]) or (cdsCalSchedule.ChangeCount > 0))) or
    ((datJobInfo.Active) and (datJobInfo.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobScheduleMultiCalendar.datDeliveryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmJobScheduleMultiCalendar.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FProjectID := DataSet.FieldByName('ProjectID').AsInteger;
  cmdChangeProject.ParamByName('JobID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdChangeProject.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdChangeProject.Execute();
end;

procedure TfrmJobScheduleMultiCalendar.datJobScheduleCalcFields(DataSet: TDataSet);
var
  iDuration : integer;
begin
  if (datJobInfo.FieldByName('Committed_Delivery_Date').IsNull) and
      (datJobInfo.FieldByName('Customer_Expected_Delivery').IsNull) then exit;

  DataSet.FieldByName('ReceivedDate').AsDateTime :=
    GetDate(DataSet.FieldByName('JobID').AsInteger,
      DataSet.FieldByName('MaterialReceived').AsInteger +
        DataSet.FieldByName('MaterialRecAdj').AsInteger);

  DataSet.FieldByName('MaterialDate').AsDateTime :=
    GetDate(DataSet.FieldByName('JobID').AsInteger,
      DataSet.FieldByName('MaterialReceived').AsInteger +
       DataSet.FieldByName('MaterialRecAdj').AsInteger +
        DataSet.FieldByName('MaterialDelivery').AsInteger +
         DataSet.FieldByName('MaterialAdj').AsInteger);

  DataSet.FieldByName('StartDate').AsDateTime :=
    GetDate(DataSet.FieldByName('JobID').AsInteger,
      DataSet.FieldByName('MaterialReceived').AsInteger +
       DataSet.FieldByName('MaterialRecAdj').AsInteger +
        DataSet.FieldByName('MaterialDelivery').AsInteger +
         DataSet.FieldByName('MaterialAdj').AsInteger +
          DataSet.FieldByName('InstallStart').AsInteger +
           DataSet.FieldByName('StartAdj').AsInteger);

  if (DataSet.FieldByName('InstallComplete').AsInteger +
              DataSet.FieldByName('CompleteAdj').AsInteger) > 1 then

    iDuration := (DataSet.FieldByName('InstallComplete').AsInteger +
              DataSet.FieldByName('CompleteAdj').AsInteger) - 1
  else
    iDuration := 0;

  DataSet.FieldByName('CompleteDate').AsDateTime :=
    GetDate(DataSet.FieldByName('JobID').AsInteger,
      DataSet.FieldByName('MaterialReceived').AsInteger +
       DataSet.FieldByName('MaterialRecAdj').AsInteger +
        DataSet.FieldByName('MaterialDelivery').AsInteger +
         DataSet.FieldByName('MaterialAdj').AsInteger +
          DataSet.FieldByName('InstallStart').AsInteger +
           DataSet.FieldByName('StartAdj').AsInteger +
            iDuration);
end;

procedure TfrmJobScheduleMultiCalendar.edtCustomerExpectedDeliveryEnter(Sender: TObject);
var
  frmCabExpectedDelvDate: TfrmCabExpectedDelvDate;
begin
  if (datJobInfo.State in [dsInsert, dsEdit]) then datJobInfo.Post;

  frmCabExpectedDelvDate := TfrmCabExpectedDelvDate.Create(Self);
  try
    frmCabExpectedDelvDate.JobID := FJobID;
    frmCabExpectedDelvDate.UserID := FUserID;
    frmCabExpectedDelvDate.ShowModal;
  finally
    frmCabExpectedDelvDate.Release;
    GetJobInfo(FJobID);
    GetScheduleData;
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmJobScheduleMultiCalendar.FilterProductLines(const aProductLine: String);
var
  iProductLineID: integer;
begin
  iProductLineID := 0;

  cdsCalSchedule.DisableControls;
  if aProductLine = 'All'  then
    cdsCalSchedule.Filtered := False
  else
  begin
    if (ContainsText(aProductLine, 'Cabinet')) then iProductLineID := 1;
    if (ContainsText(aProductLine, 'Appliance')) then iProductLineID := 2;
    if (ContainsText(aProductLine, 'Solid Surface')) then iProductLineID := 3;
    if (ContainsText(aProductLine, 'Tile')) then iProductLineID := 5;
    if (ContainsText(aProductLine, 'Wood')) then iProductLineID := 6;
    if (ContainsText(aProductLine, 'Carpet')) then iProductLineID := 7;
    if (ContainsText(aProductLine, 'Design')) then iProductLineID := 9;
    if (ContainsText(aProductLine, 'Window')) then iProductLineID := 8;

    cdsCalSchedule.Filter := 'ProductLineID = '+ IntToStr(iProductLineID);
    cdsCalSchedule.Filtered := True;
  end;
  cdsCalSchedule.EnableControls;
end;

procedure TfrmJobScheduleMultiCalendar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;

  if (datDelivery.State in [dsEdit,dsinsert]) or
       (datJobInfo.State in [dsEdit,dsinsert]) or
        (datJobSchedule.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datDelivery.State in [dsEdit,dsinsert] then datDelivery.Post;
      if datJobInfo.State in [dsEdit,dsinsert] then datJobInfo.Post;
      SaveJobSchedule;
    end
    else
    begin
      datDelivery.Cancel;
      datJobInfo.Cancel;
      datJobSchedule.CancelUpdates;
    end;
  end;
  dmOperations.updJobScheduleJobID.Params[1].AsInteger := FJobID;
  dmOperations.updJobScheduleJobID.ExecProc;
end;

procedure TfrmJobScheduleMultiCalendar.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := dmOperations.IsAdmin(FUserID);
  GetJobInfo(FJobID);

  qryProjects.Close;
  qryProjects.Open();

  cdsNonWorkDays.Close;
  cdsNonWorkDays.Open;

  GetJobProductLines(FJobID);

  GetScheduleData;
end;

procedure TfrmJobScheduleMultiCalendar.tvScheduleCompleteAdjStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  NewValue, OldValue: String;
  OldColumn: TcxCustomGridTableItem;
begin
  NewValue := VarToStr(ARecord.Values[AItem.Index]);
  OldColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('InstallCompleteAdj');
  OldValue := VarToStr(ARecord.Values[OldColumn.Index]);

  if NewValue <> OldValue then AStyle := dmOperations.styAdjusted;
end;

//function TfrmJobScheduleCalendar.ValidDate(const aDate: TDateTime): boolean;
//begin
//  Result := False;
//  qryValidDate.Close;
//  qryValidDate.ParamByName('Date').AsDateTime := aDate;
//  qryValidDate.Open();
//  if qryValidDate.RecordCount = 1 then
//  Result := qryValidDate.FieldByName('ValidDate').AsInteger = 1;
//  qryValidDate.Close;
//end;

function TfrmJobScheduleMultiCalendar.GetDate(const aJobID, aDays: integer): TDateTime;
begin
  Result := Now;
  qryGetDate.Close;
  qryGetDate.ParamByName('JobID').AsInteger := aJobID;
  qryGetDate.ParamByName('Days').AsInteger := aDays;
  qryGetDate.Open();
  if qryGetDate.RecordCount = 1 then
    Result := qryGetDate.Fields[0].AsDateTime;
  qryGetDate.Close;
end;

procedure TfrmJobScheduleMultiCalendar.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;
end;

procedure TfrmJobScheduleMultiCalendar.GetJobProductLines(
  const aJobID: integer);
begin
  cbProductLine.Properties.Items.Clear;
    cbProductLine.Properties.Items.Append('All');
  qryJobProductLines.Close;
  qryJobProductLines.ParamByName('JobID').AsInteger := aJobID;
  qryJobProductLines.Open();
  if qryJobProductLines.RecordCount > 0 then
  begin
    while not qryJobProductLines.eof do
    begin
      cbProductLine.Properties.Items.Append(qryJobProductLines.FieldByName('ProductLine').AsString);
      qryJobProductLines.Next;
    end;
  end;
  qryJobProductLines.Close;
  if cbProductLine.Properties.Items.Count > 0 then cbProductLine.ItemIndex := 0;
end;

procedure TfrmJobScheduleMultiCalendar.GetScheduleData;
begin
  datJobSchedule.Close;
  datJobSchedule.ParamByName('JobID').Value := FJobID;
  datJobSchedule.ParamByName('ProjectID').Value := FProjectID;
  datJobSchedule.Open;

  datDelivery.Close;
  datDelivery.ParamByName('JobID').AsInteger := FJobID;
  datDelivery.ParamByName('ProjectID').AsInteger := FProjectID;
  datDelivery.Open();

  LoadCalendar;
end;

procedure TfrmJobScheduleMultiCalendar.LoadCalendar;
begin
  cdsCalSchedule.Close;
  qryCalSchedule.ParamByName('JobID').AsInteger := FJobID;
  cdsCalSchedule.Open();

  pmvMonth1.Date := cdsCalSchedule.FieldByName('StartTime').AsDateTime;
  pmvMonth2.Date := cdsCalSchedule.FieldByName('StartTime').AsDateTime + 30;
  pmvMonth3.Date := cdsCalSchedule.FieldByName('StartTime').AsDateTime + 60;
end;

procedure TfrmJobScheduleMultiCalendar.pmvMonth1DayDraw(Sender: TObject;
  Date: TDateTime; Canvas: TCanvas; ARect: TRect; Selected: Boolean);
begin
  if cdsNonWorkDays.Locate('CalendarDays',Date,[]) then
  begin
    Canvas.TextOut(
      ARect.Left+25,
      Round((ARect.Top+ARect.Bottom) / 2)-10,
      cdsnonWorkDays.FieldByName('PDSWorkDays').AsString);
  end;
end;

procedure TfrmJobScheduleMultiCalendar.pmvMonth1FieldsToItem(Sender: TObject;
  Fields: TFields; Item: TPlannerItem);
begin
  Item.CaptionBkg := TColor(Fields.FieldByName('COLOR').AsInteger);
  Item.CaptionBkgTo := TColor(Fields.FieldByName('COLOR').AsInteger);
  Item.ColorTo := TColor(Fields.FieldByName('COLOR').AsInteger);
end;

procedure TfrmJobScheduleMultiCalendar.pnlJobInfoButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  case Button of
    capMin: begin
      pnlJobInfo.Height := 25;
    end;
    capRestore: begin
      pnlJobInfo.Height := 150;
    end;
  end;
end;

procedure TfrmJobScheduleMultiCalendar.SaveJobSchedule;
begin
  Screen.Cursor := crSQLWait;
  try
    cdsCalSchedule.DisableControls;
    cdsCalSchedule.First;
    while not cdsCalSchedule.eof do
    begin
      updJobSchedule.ParamByName('JobID').AsInteger := cdsCalSchedule.FieldByName('JobID').AsInteger;
      updJobSchedule.ParamByName('ProjectID').AsInteger := cdsCalSchedule.FieldByName('ProjectID').AsInteger;
      updJobSchedule.ParamByName('ProductLineID').AsInteger := cdsCalSchedule.FieldByName('ProductLineID').AsInteger;
      updJobSchedule.ParamByName('StartDate').AsDateTime := cdsCalSchedule.FieldByName('StartTime').AsDateTime;
      updJobSchedule.ParamByName('Subject').AsString := cdsCalSchedule.FieldByName('Subject').AsString;
      updJobSchedule.Execute();
      cdsCalSchedule.Next;
    end;

  finally
    cdsCalSchedule.CancelUpdates;
    cdsCalSchedule.First;
    cdsCalSchedule.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmJobScheduleMultiCalendar.btnAdminClick(Sender: TObject);
begin
  edtProjectID.Enabled := btnAdmin.Down;
end;

procedure TfrmJobScheduleMultiCalendar.cxComboBox1PropertiesChange(Sender: TObject);
begin
  FilterProductLines(cbProductLine.Text);
end;

end.





