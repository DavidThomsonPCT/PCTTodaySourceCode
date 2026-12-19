unit ufrmMaintRequestHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxDropDownEdit, cxMemo,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ToolWin,
  PCTExpandAll, PCTCollapseAll, cxContainer, cxMaskEdit, cxDBEdit, StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxImage, cxHyperLinkEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.UITypes, cxBlobEdit;

type
  TfrmMaintRequestHistory = class(TForm)
    pnlEquipment: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    pnlHistory: TJvCaptionPanel;
    grdHistory: TcxGrid;
    tvHistory: TcxGridDBTableView;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryDept: TcxGridDBColumn;
    tvHistoryEquipment: TcxGridDBColumn;
    tvHistoryRequestedBy: TcxGridDBColumn;
    tvHistoryRequestedDate: TcxGridDBColumn;
    tvHistoryComments: TcxGridDBColumn;
    tvHistoryStage: TcxGridDBColumn;
    lvHostory: TcxGridLevel;
    tvHistoryTotalTime: TcxGridDBColumn;
    tvHistoryStageDate: TcxGridDBColumn;
    imgProduct: TcxImage;
    lblVendor: TLabel;
    ebtModel: TcxDBTextEdit;
    Label2: TLabel;
    Label5: TLabel;
    ebtSerial: TcxDBTextEdit;
    Label6: TLabel;
    edtAssetTag: TcxDBTextEdit;
    Label7: TLabel;
    cbStatus: TcxDBComboBox;
    tbHistory: TToolBar;
    ToolButton1: TToolButton;
    btnNewRequest: TToolButton;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    ToolBar2: TToolBar;
    ToolButton4: TToolButton;
    btnMainPost: TToolButton;
    btnMainCancel: TToolButton;
    ToolButton7: TToolButton;
    lblAddress: TLabel;
    lblPhone: TLabel;
    lblEMail: TLabel;
    lblWebsite: TLabel;
    pnlParts: TJvCaptionPanel;
    grdParts: TcxGrid;
    lvParts: TcxGridLevel;
    tvParts: TcxGridDBTableView;
    tvPartsID: TcxGridDBColumn;
    tvPartsPart_Name: TcxGridDBColumn;
    tvPartsPart_Number: TcxGridDBColumn;
    tvPartsStock: TcxGridDBColumn;
    tvPartsNotes: TcxGridDBColumn;
    tvPartsEquipment_ID: TcxGridDBColumn;
    tvPartsLoggedInBy: TcxGridDBColumn;
    tvPartsLoggedInDate: TcxGridDBColumn;
    tvPartsVendor_Name: TcxGridDBColumn;
    tvPartsVendor_Number: TcxGridDBColumn;
    tvPartsVendor_Address: TcxGridDBColumn;
    tvPartsManufacturer: TcxGridDBColumn;
    tvPartsPart_Price: TcxGridDBColumn;
    edtVendor: TcxDBTextEdit;
    edtVendorAddress: TcxDBTextEdit;
    edtVendorPhone: TcxDBTextEdit;
    edtVendorEmail: TcxDBHyperLinkEdit;
    datMaintenance: TADODataSet;
    dsMaintenance: TDataSource;
    edtVendorWebsite: TcxDBHyperLinkEdit;
    alEquipment: TActionList;
    qryHistory: TADODataSet;
    datParts: TADODataSet;
    dsHistory: TDataSource;
    dsParts: TDataSource;
    acMainSave: TAction;
    acMainCancel: TAction;
    alParts: TActionList;
    acPartsSave: TAction;
    acPartsCancel: TAction;
    qryDept: TADODataSet;
    dsDept: TDataSource;
    cbDept: TcxDBLookupComboBox;
    edtName: TcxDBTextEdit;
    tbParts: TToolBar;
    ToolButton6: TToolButton;
    btnPartsPost: TToolButton;
    btnPartsCancel: TToolButton;
    ToolButton8: TToolButton;
    tvHistoryRequestID: TcxGridDBColumn;
    tvHistoryEquipID: TcxGridDBColumn;
    pnlSchedule: TJvCaptionPanel;
    tbSchedule: TToolBar;
    ToolButton5: TToolButton;
    tvMaintenanceItems: TcxGridDBTableView;
    lvMaintenanceItems: TcxGridLevel;
    grdMaintenanceItems: TcxGrid;
    qryMaintenanceItems: TADODataSet;
    dsMaintenanceItems: TDataSource;
    tvMaintenanceItemsID: TcxGridDBColumn;
    tvMaintenanceItemsEquipmentID: TcxGridDBColumn;
    tvMaintenanceItemsFrequency: TcxGridDBColumn;
    tvMaintenanceItemsScheduledDate: TcxGridDBColumn;
    tvMaintenanceItemsStartDate: TcxGridDBColumn;
    tvMaintenanceItemsCompleteDate: TcxGridDBColumn;
    tvMaintenanceItemsCompleteBy: TcxGridDBColumn;
    tvMaintenanceItemsTimeTaken: TcxGridDBColumn;
    tvMaintenanceItemsNotes: TcxGridDBColumn;
    tvMaintenanceItemsComments: TcxGridDBColumn;
    tvMaintenanceItemsTask: TcxGridDBColumn;
    btnNewSchedule: TToolButton;
    ToolButton13: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton9: TToolButton;
    tvMaintenanceItemsNextScheduledDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnNewRequestClick(Sender: TObject);
    procedure tvHistoryDblClick(Sender: TObject);
    procedure tvHistoryTotalTimeGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvPartsEditing(Sender: TcxCustomGridTableView;
           AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPartsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure alEquipmentUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure alPartsUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acMainSaveExecute(Sender: TObject);
    procedure acMainCancelExecute(Sender: TObject);
    procedure acPartsSaveExecute(Sender: TObject);
    procedure acPartsCancelExecute(Sender: TObject);
    procedure datPartsNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNewScheduleClick(Sender: TObject);
    procedure tvMaintenanceItemsDblClick(Sender: TObject);

  private
    FEquipID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property EquipID: integer read FEquipID write FEquipID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMaintRequestHistory: TfrmMaintRequestHistory;

implementation

uses udmMaintenance, ufrmMaintenance, ufrmMaintForm, ugasBinder, ufrmScheduleDEF;

{$R *.dfm}

procedure TfrmMaintRequestHistory.acMainCancelExecute(Sender: TObject);
begin
  inherited;
  datMaintenance.Cancel;
end;

procedure TfrmMaintRequestHistory.acMainSaveExecute(Sender: TObject);
begin
  inherited;
  if datMaintenance.State in [dsEdit, dsInsert] then datMaintenance.Post;
end;

procedure TfrmMaintRequestHistory.acPartsSaveExecute(Sender: TObject);
begin
  inherited;
  if datParts.State in [dsEdit, dsInsert] then datParts.Post;
end;

procedure TfrmMaintRequestHistory.acPartsCancelExecute(Sender: TObject);
begin
  inherited;
  datParts.Cancel;
end;

procedure TfrmMaintRequestHistory.alEquipmentUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acMainSave.Enabled :=
    datMaintenance.Active and (datMaintenance.State in [dsEdit, dsInsert]);
  acMainCancel.Enabled := acMainSave.Enabled;
  btnNewRequest.Enabled := not(acMainSave.Enabled);
end;

procedure TfrmMaintRequestHistory.alPartsUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acPartsSave.Enabled :=
    datParts.Active and (datParts.State in [dsEdit, dsInsert]);
  acPartsCancel.Enabled := acPartsSave.Enabled;
end;

procedure TfrmMaintRequestHistory.btnNewRequestClick(Sender: TObject);
var
  frmMaintForm: TfrmMaintForm;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMaintForm := TfrmMaintForm.Create(Self);
  try
    frmMaintForm.RequestID  := 0;
    frmMaintForm.EquipID := FEquipID;
    frmMaintForm.Dept := cbDept.Text;
    frmMaintForm.Equipment := edtName.Text;
    frmMaintForm.UserID := FUserID;
    frmMaintForm.ShowModal;
  finally
    frmMaintForm.Release;

    qryHistory.Close;
    qryHistory.Parameters.ParamByName('EquipID').Value := FEquipID;
    qryHistory.Open;
    PCTExpandAll1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintRequestHistory.btnNewScheduleClick(Sender: TObject);
var
  frmScheduleDEF: TfrmScheduleDEF;
begin
  Screen.Cursor := crSQLWait;
  frmScheduleDEF := TfrmScheduleDEF.Create(Self);
  try
    frmScheduleDEF.EquipmentID := FEquipID;
    frmScheduleDEF.ItemID := 0;
    frmScheduleDEF.UserID := FUserID;
    frmScheduleDEF.ShowModal;
  finally
    frmScheduleDEF.Release;
    qryMaintenanceItems.Close;
    qryMaintenanceItems.Parameters.ParamByName('EquipmentID').Value := FEquipID;
    qryMaintenanceItems.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintRequestHistory.datPartsNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Equipment_ID').AsInteger := FEquipID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmMaintRequestHistory.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datMaintenance.State in [dsinsert, dsEdit]) or
        (datParts.State in [dsinsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datMaintenance.State in [dsinsert, dsEdit]) then datMaintenance.Post;
      if (datParts.State in [dsinsert, dsEdit]) then datParts.Post;
    end;
  end;
end;

procedure TfrmMaintRequestHistory.FormShow(Sender: TObject);
var
  sAppServer, sFilePath, sAssetTag: String;
begin
  inherited;
  Toolbar2.SetFocus;

  qryDept.Close;
  qryDept.Open;

  datMaintenance.Close;
  datMaintenance.Parameters.ParamByName('ID').Value := FEquipID;
  datMaintenance.Open;

  qryHistory.Close;
  qryHistory.Parameters.ParamByName('EquipID').Value := FEquipID;
  qryHistory.Open;

  datParts.Close;
  datParts.Parameters.ParamByName('ID').Value := FEquipID;
  datParts.Open;

  qryMaintenanceItems.Close;
  qryMaintenanceItems.Parameters.ParamByName('EquipmentID').Value := FEquipID;
  qryMaintenanceItems.Open;

  sAssetTag := edtAssetTag.Text;

  sAppServer := gasBinder.sAppServerName;
  sFilePath := '\\'+sAppServer+'\Manufacturing Share\Equipment Photos\' +sAssetTag + '.jpg';

  PCTExpandAll1.Click;
end;

procedure TfrmMaintRequestHistory.tvHistoryDblClick(
  Sender: TObject);
var
  iRecordID, iRequestID : Integer;
  frmMaintForm: TfrmMaintForm;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvHistory.Controller.SelectedRecords[0].RecordIndex;
  iRequestID := StrToIntDef(VarToStr(tvHistory.DataController.GetValue(iRecordID, tvHistoryID.Index)),0);
  frmMaintForm := TfrmMaintForm.Create(Self);
  try
    frmMaintForm.RequestID := iRequestID;
    frmMaintForm.EquipID := FEquipID;
    frmMaintForm.UserID := FUserID;
    frmMaintForm.ShowModal;
  finally
    frmMaintForm.Release;

    qryHistory.Close;
    qryHistory.Parameters.ParamByName('EquipID').Value := FEquipID;
    qryHistory.Open;

    PCTExpandAll1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMaintRequestHistory.tvHistoryTotalTimeGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmMaintRequestHistory.tvPartsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmMaintRequestHistory.tvPartsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmMaintRequestHistory.tvPartsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMaintRequestHistory.tvPartsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((tvParts.Controller.FocusedRowIndex = -1) AND
        ((AItem <> tvPartsLoggedInDate) AND
          (AItem <> tvPartsLoggedInBy))) then
    AAllow := True
  else
    AAllow := True;
end;

procedure TfrmMaintRequestHistory.tvPartsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmMaintRequestHistory.tvPartsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvParts.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmMaintRequestHistory.tvMaintenanceItemsDblClick(Sender: TObject);
var
  frmScheduleDEF: TfrmScheduleDEF;
  iRecordID, iItemID: integer;
begin
  Screen.Cursor := crSQLWait;
  if tvMaintenanceItems.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMaintenanceItems.Controller.SelectedRecords[0].RecordIndex;
  iItemID := StrToIntDef(VarToStr(tvMaintenanceItems.DataController.GetValue(iRecordID, tvMaintenanceItemsID.Index)),0);

  frmScheduleDEF := TfrmScheduleDEF.Create(Self);
  try
    frmScheduleDEF.EquipmentID := FEquipID;
    frmScheduleDEF.ItemID := iItemID;
    frmScheduleDEF.UserID := FUserID;
    frmScheduleDEF.ShowModal;
  finally
    frmScheduleDEF.Release;
    qryMaintenanceItems.Close;
    qryMaintenanceItems.Parameters.ParamByName('EquipmentID').Value := FEquipID;
    qryMaintenanceItems.Open;
  end;
  Screen.Cursor := crDefault;
end;

end.


