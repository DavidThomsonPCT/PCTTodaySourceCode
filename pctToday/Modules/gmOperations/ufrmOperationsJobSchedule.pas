unit ufrmOperationsJobSchedule;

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
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  Datasnap.DBClient, Datasnap.Provider, dxmdaset, System.DateUtils, dxScreenTip,
  dxCustomHint, cxHint, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.Types, System.ImageList, Vcl.ImgList, cxImageList, dxUIAClasses;

type
  TfrmOperationsJobSchedule = class(TForm)
    dsJobSchedule: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    qryJobSchedule: TFDQuery;
    pnlJobSchedule: TJvCaptionPanel;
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
    lvSchedule: TcxGridLevel;
    grdSchedule: TcxGrid;
    btvSchedule: TcxGridDBBandedTableView;
    btvScheduleJobID: TcxGridDBBandedColumn;
    btvScheduleProjectID: TcxGridDBBandedColumn;
    btvScheduleProductLineID: TcxGridDBBandedColumn;
    btvScheduleMaterialDeliveryDate: TcxGridDBBandedColumn;
    btvScheduleMaterialDeliveryAdj: TcxGridDBBandedColumn;
    btvScheduleMaterialDeliveryActual: TcxGridDBBandedColumn;
    btvScheduleInstallStartDate: TcxGridDBBandedColumn;
    btvScheduleInstallStartAdj: TcxGridDBBandedColumn;
    btvScheduleInstallStartActual: TcxGridDBBandedColumn;
    btvScheduleInstallCompleteDate: TcxGridDBBandedColumn;
    btvScheduleInstallCompleteAdj: TcxGridDBBandedColumn;
    btvScheduleInstallCompleteActual: TcxGridDBBandedColumn;
    btvScheduleProductLine: TcxGridDBBandedColumn;
    btvScheduleStage: TcxGridDBBandedColumn;
    btvScheduleStageDate: TcxGridDBBandedColumn;
    btvScheduleMaterialDelivery: TcxGridDBBandedColumn;
    btvScheduleInstallStart: TcxGridDBBandedColumn;
    btvScheduleInstallComplete: TcxGridDBBandedColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btvScheduleMaterialAdj: TcxGridDBBandedColumn;
    btvScheduleStartAdj: TcxGridDBBandedColumn;
    btvScheduleCompleteAdj: TcxGridDBBandedColumn;
    btvScheduleKeyField: TcxGridDBBandedColumn;
    btvScheduleMaterialDate: TcxGridDBBandedColumn;
    btvScheduleStartDate: TcxGridDBBandedColumn;
    btvScheduleCompleteDate: TcxGridDBBandedColumn;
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
    GroupBox1: TGroupBox;
    Label7: TLabel;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    Label68: TLabel;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    btvScheduleMaterialReceived: TcxGridDBBandedColumn;
    btvScheduleMaterialReceivedDate: TcxGridDBBandedColumn;
    btvScheduleReceivedDate: TcxGridDBBandedColumn;
    btvScheduleMaterialReceivedAdj: TcxGridDBBandedColumn;
    btvScheduleMaterialRecAdj: TcxGridDBBandedColumn;
    btvScheduleMaterialReceivedActual: TcxGridDBBandedColumn;
    btnCalendarView: TButton;
    cxImageList1: TcxImageList;
    Button1: TButton;
    btvSchedulecMaterialReceivedDate: TcxGridDBBandedColumn;
    btvSchedulecMaterialDeliveryDate: TcxGridDBBandedColumn;
    btvSchedulecInstallStartDate: TcxGridDBBandedColumn;
    btvSchedulecInstallCompleteDate: TcxGridDBBandedColumn;
    PopupMenu1: TPopupMenu;
    UpdateJobSchedule1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure tvScheduleProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datDeliveryNewRecord(DataSet: TDataSet);
    procedure btvScheduleMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure btnAdminClick(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure edtCustomerExpectedDeliveryEnter(Sender: TObject);
    procedure btnCalendarViewClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btvScheduleDblClick(Sender: TObject);
    procedure btvScheduleReceivedDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvScheduleMaterialDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvScheduleStartDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvScheduleCompleteDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure UpdateJobSchedule1Click(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FProjectID: integer;
    procedure GetScheduleData;
    procedure GetJobInfo(const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOperationsJobSchedule: TfrmOperationsJobSchedule;

implementation

uses udmOperations, ugasBinder, ufrmCabExpectedDelvDate, ufrmJobScheduleCalendar,
  ufrmJobScheduleMultiCalendar, ufrmJobScheduleDaysChangeLog, ufrmJobScheduleDatesChangeLog;

{$R *.dfm}

procedure TfrmOperationsJobSchedule.acCancelExecute(Sender: TObject);
begin
  datDelivery.Cancel;
  datJobInfo.Cancel;
  GetScheduleData
end;

procedure TfrmOperationsJobSchedule.acSaveExecute(Sender: TObject);
begin
  if datDelivery.State in [dsEdit, dsInsert] then datDelivery.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  GetScheduleData;
end;

procedure TfrmOperationsJobSchedule.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datDelivery.Active and (datDelivery.State in [dsEdit, dsInsert]) or (datDelivery.ChangeCount > 0)) or
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert]) or (datJobInfo.ChangeCount > 0));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOperationsJobSchedule.datDeliveryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmOperationsJobSchedule.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FProjectID := DataSet.FieldByName('ProjectID').AsInteger;
  cmdChangeProject.ParamByName('JobID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdChangeProject.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdChangeProject.Execute();
end;

procedure TfrmOperationsJobSchedule.edtCustomerExpectedDeliveryEnter(Sender: TObject);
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

procedure TfrmOperationsJobSchedule.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datDelivery.State in [dsEdit,dsinsert]) or
       (datJobInfo.State in [dsEdit,dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datDelivery.State in [dsEdit,dsinsert] then datDelivery.Post;
      if datJobInfo.State in [dsEdit,dsinsert] then datJobInfo.Post;
    end
    else
    begin
      datDelivery.Cancel;
      datJobInfo.Cancel;
    end;
  end;
end;

procedure TfrmOperationsJobSchedule.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := dmOperations.IsAdmin(FUserID);
  GetJobInfo(FJobID);

  qryProjects.Close;
  qryProjects.Open();

  GetScheduleData;
end;

procedure TfrmOperationsJobSchedule.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;
end;

procedure TfrmOperationsJobSchedule.GetScheduleData;
begin
  qryJobSchedule.Close;
  qryJobSchedule.ParamByName('JobID').Value := FJobID;
  qryJobSchedule.ParamByName('ProjectID').Value := FProjectID;
  qryJobSchedule.Open;

  datDelivery.Close;
  datDelivery.ParamByName('JobID').AsInteger := FJobID;
  datDelivery.ParamByName('ProjectID').AsInteger := FProjectID;
  datDelivery.Open();
end;

procedure TfrmOperationsJobSchedule.btnAdminClick(Sender: TObject);
begin
  edtProjectID.Enabled := btnAdmin.Down;
end;

procedure TfrmOperationsJobSchedule.btnCalendarViewClick(Sender: TObject);
var
  frmJobScheduleCalendar : TfrmJobScheduleCalendar;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmJobScheduleCalendar := TfrmJobScheduleCalendar.Create(self);
  try
    frmJobScheduleCalendar.JobID := FJobID;
    frmJobScheduleCalendar.ProjectID := FProjectID;
    frmJobScheduleCalendar.UserID := FUserID;
    frmJobScheduleCalendar.ShowModal;
  finally
    frmJobScheduleCalendar.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperationsJobSchedule.btvScheduleCompleteDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('cInstallCompleteDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  ProductLineColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('ProductLine');
  ProductLine := VarToStr(ARecord.Values[ProductLineColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (ProductLine <> 'Cabinets') and (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperationsJobSchedule.btvScheduleDblClick(Sender: TObject);
var
  iRecordID: integer;
  iJobID, iProductLineID: integer;
  frmJobScheduleDaysChangeLog: TfrmJobScheduleDaysChangeLog;
  frmJobScheduleDatesChangeLog: TfrmJobScheduleDatesChangeLog;
begin
  if btvSchedule.Controller.SelectedRecordCount < 1 then exit;

  if datDelivery.State in [dsEdit, dsInsert] then datDelivery.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;

  iRecordID := btvSchedule.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(btvSchedule.DataController.GetValue(iRecordID,btvScheduleJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(btvSchedule.DataController.GetValue(iRecordID,btvScheduleProductLineID.Index)),0);

  if iProductLineID = 1 then
  begin
    MessageDlg('Cabinets cannot be scheduled from here.', mtError, [mbOK], 0);
  end
  else
  begin
//    if (FUserID = 'JakeS') or (FUserID = 'DavidT') then
//    begin
      frmJobScheduleDatesChangeLog := TfrmJobScheduleDatesChangeLog.Create(Self);
      try
        frmJobScheduleDatesChangeLog := TfrmJobScheduleDatesChangeLog.Create(Self);
        frmJobScheduleDatesChangeLog.JobID := iJobID;
        frmJobScheduleDatesChangeLog.ProductLineID := iProductLineID;
        frmJobScheduleDatesChangeLog.UserID := FUserID;
        frmJobScheduleDatesChangeLog.ShowModal;
      finally
        frmJobScheduleDatesChangeLog.Free;
        GetScheduleData;
      end;
//    end
//    else
//    begin
//      frmJobScheduleDaysChangeLog := TfrmJobScheduleDaysChangeLog.Create(Self);
//      try
//        frmJobScheduleDaysChangeLog := TfrmJobScheduleDaysChangeLog.Create(Self);
//        frmJobScheduleDaysChangeLog.JobID := iJobID;
//        frmJobScheduleDaysChangeLog.ProductLineID := iProductLineID;
//        frmJobScheduleDaysChangeLog.UserID := FUserID;
//        frmJobScheduleDaysChangeLog.ShowModal;
//      finally
//        frmJobScheduleDaysChangeLog.Free;
//        GetScheduleData;
//      end;
//    end;
  end;
end;

procedure TfrmOperationsJobSchedule.btvScheduleEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow :=  False;
end;

procedure TfrmOperationsJobSchedule.btvScheduleMaterialDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('cMaterialDeliveryDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  ProductLineColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('ProductLine');
  ProductLine := VarToStr(ARecord.Values[ProductLineColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (ProductLine <> 'Cabinets') and (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperationsJobSchedule.btvScheduleMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
  AHint: string;
  AColumn: TcxGridColumn;
begin
  if not Assigned(Sender) then exit;
  if not (Sender is TcxGridSite) then exit;

  //determine the current mouse position
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);

  //hide displayed hint if mouse is not over a grid header
  if AHitTest.HitTestCode <> htColumnHeader then
  begin
    TcxCustomHintStyleController(cxHintStyleController1).HideHint;
    Exit;
  end;

  if AHitTest.HitTestCode = htColumnHeader then
  with TcxGridColumnHeaderHitTest(AHitTest) do
  begin
    {check the current column over which the mouse is placed}
    AColumn := Column;
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'MaterialDate' then
    begin
      AHint := 'Cabinets - Committed Delivery Date';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'MaterialDeliveryActual' then
    begin
      AHint := 'Cabinets - Shipped';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'StartDate' then
    begin
      AHint :=  'Cabinets - Planned Install Date';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'InstallStartActual' then
    begin
      AHint :=  'Cabinets - ?';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'CompleteDate' then
    begin
      AHint :=  'Cabinets - Committed CabInstall';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBBandedColumn(AColumn).DataBinding.FieldName = 'InstallCompleteActual' then
    begin
      AHint :=  'Cabinets - Closed by CabInstall';
      with btvSchedule.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
      cxHintStyleController1.HideHint;
  end;
end;

procedure TfrmOperationsJobSchedule.btvScheduleReceivedDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('cMaterialReceivedDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  ProductLineColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('ProductLine');
  ProductLine := VarToStr(ARecord.Values[ProductLineColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (ProductLine <> 'Cabinets') and (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperationsJobSchedule.btvScheduleStartDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('cInstallStartDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  ProductLineColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('ProductLine');
  ProductLine := VarToStr(ARecord.Values[ProductLineColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (ProductLine <> 'Cabinets') and (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperationsJobSchedule.Button1Click(Sender: TObject);
var
  frmJobScheduleMultiCalendar : TfrmJobScheduleMultiCalendar;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmJobScheduleMultiCalendar := TfrmJobScheduleMultiCalendar.Create(self);
  try
    frmJobScheduleMultiCalendar.JobID := FJobID;
    frmJobScheduleMultiCalendar.ProjectID := FProjectID;
    frmJobScheduleMultiCalendar.UserID := FUserID;
    frmJobScheduleMultiCalendar.ShowModal;
  finally
    frmJobScheduleMultiCalendar.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperationsJobSchedule.tvScheduleProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmOperationsJobSchedule.UpdateJobSchedule1Click(Sender: TObject);
begin
  cmdChangeProject.ParamByName('JobID').AsInteger := FJobID;
  cmdChangeProject.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdChangeProject.Execute();
end;

end.

