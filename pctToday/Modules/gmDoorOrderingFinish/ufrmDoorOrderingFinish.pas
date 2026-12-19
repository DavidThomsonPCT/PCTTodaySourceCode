unit ufrmDoorOrderingFinish;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.UITypes,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxLabel, cxDBEdit,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin,
  cxDBLookupComboBox, dxSkinscxPCPainter, cxCheckBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.AppEvnts,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDoorOrderingFinish = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label1: TLabel;
    dbDoorOrderDate: TcxDBDateEdit;
    Label2: TLabel;
    dbDoorDueDate: TcxDBDateEdit;
    Label3: TLabel;
    edDoorVendor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    gvDoorOrderingFinish: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvDoorOrderingFinishID: TcxGridDBColumn;
    gvDoorOrderingFinishJobID: TcxGridDBColumn;
    gvDoorOrderingFinishWood: TcxGridDBColumn;
    gvDoorOrderingFinishFinish_Type: TcxGridDBColumn;
    gvDoorOrderingFinishDoorReceiving_TotalQty: TcxGridDBColumn;
    gvDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn;
    gvDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn;
    gvDoorOrderingFinishDDP: TcxGridDBColumn;
    gvDoorOrderingFinishFinish_Color: TcxGridDBColumn;
    gvDoorOrderingFinishDoor_PONum: TcxGridDBColumn;
    gvDoorOrderingFinishDoor_Ordered_Date: TcxGridDBColumn;
    gvDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn;
    gvDoorOrderingFinishDoor_Vendor: TcxGridDBColumn;
    gvDoorOrderingFinishLoggedInBy: TcxGridDBColumn;
    gvDoorOrderingFinishLoggedInDate: TcxGridDBColumn;
    btnRemake: TToolButton;
    ToolButton4: TToolButton;
    gvDoorOrderingFinishStyle: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvDovetailOrdering: TcxGridDBTableView;
    gvDovetailOrderingDovetails_ID: TcxGridDBColumn;
    gvDovetailOrderingDovetails_JobID: TcxGridDBColumn;
    gvDovetailOrderingDovetails_Style: TcxGridDBColumn;
    gvDovetailOrderingDovetails_Material: TcxGridDBColumn;
    gvDovetailOrderingDovetails_FinishType: TcxGridDBColumn;
    gvDovetailOrderingDovetails_TotalQty: TcxGridDBColumn;
    gvDovetailOrderingDovetails_PONum: TcxGridDBColumn;
    gvDovetailOrderingDovetails_OrderedDate: TcxGridDBColumn;
    gvDovetailOrderingDovetails_ExpectedDate: TcxGridDBColumn;
    gvDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn;
    gvDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn;
    gvDovetailOrderingDovetails_Vendor: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    gvDovetailOrderingDovetails_Notching: TcxGridDBColumn;
    gvDovetailOrderingDovetails_TopEdge: TcxGridDBColumn;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dvDovetailOrder: TcxDBDateEdit;
    dbDovetailsDue: TcxDBDateEdit;
    edDovetailsVendor: TcxDBTextEdit;
    gvDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn;
    gvDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn;
    gvDovetailOrderingDoor_Confirmed_Box: TcxGridDBColumn;
    gvDovetailOrderingDoor_Received_Box: TcxGridDBColumn;
    gvDoorOrderingFinishRemake_WO: TcxGridDBColumn;
    gvDovetailOrderingRemake_WO: TcxGridDBColumn;
    btnDoorCoverPage: TToolButton;
    btnDovetailCoverPage: TToolButton;
    ToolButton6: TToolButton;
    gvDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn;
    btnCalDoorFrm: TToolButton;
    ToolButton5: TToolButton;
    gvDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn;
    gvDoorOrderingFinishDoorConstruction: TcxGridDBColumn;
    gvDoorOrderingFinishDrawerType: TcxGridDBColumn;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acRemake: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvDoorOrderingFinishDDPGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvDoorOrderingFinishKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvDoorOrderingFinishColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvDoorOrderingFinishEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDoorOrderingFinishEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderingFinishFinish_TypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorOrderingFinishCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvDoorOrderingFinishMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure dbDoorOrderDatePropertiesEditValueChanged(Sender: TObject);
    procedure dbDoorDueDatePropertiesEditValueChanged(Sender: TObject);
    procedure edDoorVendorPropertiesEditValueChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvDoorOrderingFinishStylePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvDovetailOrderingDovetails_FinishTypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorOrderingFinishWoodPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvDovetailOrderingKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvDovetailOrderingMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvDovetailOrderingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure dvDovetailOrderPropertiesEditValueChanged(Sender: TObject);
    procedure dbDovetailsDuePropertiesEditValueChanged(Sender: TObject);
    procedure edDovetailsVendorPropertiesEditValueChanged(Sender: TObject);
    procedure gvDovetailOrderingDovetails_MaterialPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnDoorCoverPageClick(Sender: TObject);
    procedure btnDovetailCoverPageClick(Sender: TObject);
    procedure gvDoorOrderingFinishDoor_Ordered_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDovetailOrderingDovetails_OrderedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnCalDoorFrmClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acRemakeExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    sFinishingType : string;
    function VarNullToString(varValue: Variant):String;
    function VarNullToZero(varValue: Variant):String;
    { Private declarations }
  public
    { Public declarations }
    sJobID, sNextPONum, sDoorOrder, sDoorDue, sDoorVendor, sDoorID : string;
    sWood, sFinishType, sFinishColor, sOrigPO, sVendor, sStyle: string;
    sConsType, sDoorName, sInstruct, sType, sNotching, sTopEdge: string;
    sDovetailOrder, sDovetailDue, sDovetailVendor, sCaller, sWoNum : string;
    sAction, sEmail, sPONum, sContact, sID, sShipTo, sShipVia, sDCon : string;
  end;

var
  frmDoorOrderingFinish: TfrmDoorOrderingFinish;

implementation

uses
  udmDoorOrderingFinish, ufrmDoorOrderingDEF, uGasBinder,
  ufrmRemakeDoorOrderingFinish, uAssocExec, ShellAPI;

{$R *.dfm}

procedure TfrmDoorOrderingFinish.btnDoorCoverPageClick(Sender: TObject);
begin
  inherited;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Cal Door.pdf'), nil, nil, SW_SHOW);
end;

procedure TfrmDoorOrderingFinish.btnDovetailCoverPageClick(Sender: TObject);
begin
  inherited;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Decore-Ative Dovetails.pdf'), nil, nil, SW_SHOW);
end;

procedure TfrmDoorOrderingFinish.dbDoorDueDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorDue := dbDoorDueDate.Text;
end;

procedure TfrmDoorOrderingFinish.dbDoorOrderDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorOrder := dbDoorOrderDate.Text;
end;

procedure TfrmDoorOrderingFinish.dbDovetailsDuePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailDue := dbDovetailsDue.Text;
end;

procedure TfrmDoorOrderingFinish.dvDovetailOrderPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailOrder  := dvDovetailOrder.Text;
end;

procedure TfrmDoorOrderingFinish.edDoorVendorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorVendor := edDoorVendor.Text;
end;

procedure TfrmDoorOrderingFinish.edDovetailsVendorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailVendor := edDoorVendor.Text;
end;

procedure TfrmDoorOrderingFinish.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (dmDoorOrderingFinish.qryDovetailOrdering.State in [dsEdit, dsinsert]) or
      (dmDoorOrderingFinish.qryDoorOrderingFinish.State in [dsEdit, dsinsert]) or
       (dmDoorOrderingFinish.qryDoorOrdering.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (dmDoorOrderingFinish.qryDovetailOrdering.State in [dsEdit, dsinsert]) then
        dmDoorOrderingFinish.qryDovetailOrdering.Post;

      if (dmDoorOrderingFinish.qryDoorOrderingFinish.State in [dsEdit, dsinsert]) then
        dmDoorOrderingFinish.qryDoorOrderingFinish.Post;

      if (dmDoorOrderingFinish.qryDoorOrdering.State in [dsEdit, dsinsert]) then
        dmDoorOrderingFinish.qryDoorOrdering.Post;
    end
    else
    begin
      dmDoorOrderingFinish.qryDovetailOrdering.Cancel;
      dmDoorOrderingFinish.qryDoorOrderingFinish.Cancel;
      dmDoorOrderingFinish.qryDovetailOrdering.Cancel;
    end;
  end;
end;

procedure TfrmDoorOrderingFinish.FormCreate(Sender: TObject);
var
  I: integer;
begin
  FormRev := '1.5e';
  inherited;

  for I := 1 to System.ParamCount do
  begin
    if Pos('jobid',lowerCase(ParamStr(i))) > 0 then
    begin
      sJobID := Copy(ParamStr(I),7,Length(ParamStr(i)) - 6);
    end;
  end;
end;

procedure TfrmDoorOrderingFinish.FormShow(Sender: TObject);
begin
  inherited;
  //Get job info
  with dmDoorOrderingFinish.qryDoorOrdering do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM PcJobData WHERE ID LIKE '''+sJobID+''' ');
    Open;
  end;

  //Get Door Info
  with dmDoorOrderingFinish.qryDoorOrderingFinish do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND ((Remake IS NULL) OR (Remake = 0)) AND (Dovetails_TotalQty IS NULL)) ');
    Open;
  end;
  //Get Drawer Info
  with dmDoorOrderingFinish.qryDovetailOrdering do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND ((Remake IS NULL) OR (Remake = 0)) AND (Dovetails_TotalQty IS NOT NULL)) ');
    Open;
  end;

  if sCaller = 'WO' then
  begin
    gvDoorOrderingFinishRemake_WO.Visible := True;
    gvDovetailOrderingRemake_WO.Visible := True;
  end;

  //Open lookup datasets
  dmDoorOrderingFinish.qryDStyle.Open;
  dmDoorOrderingFinish.qryCabCon.Open;
  dmDoorOrderingFinish.qryWoodLookup.Open;
  dmDoorOrderingFinish.qryFinishTypeLookup.Open;
  dmDoorOrderingFinish.qryFinishColorLookup.Open;
  dmDoorOrderingFinish.qryDrawerTypeLookup.Open;
  dmDoorOrderingFinish.qryVendorLookup.Open;
  dmDoorOrderingFinish.qryStyleLookup.Open;
  dmDoorOrderingFinish.qryDefectLookup.Open;
  dmDoorOrderingFinish.qryDRWStyle.Open;

  sDoorOrder      := dbDoorOrderDate.Text;
  sDoorDue        := dbDoorDueDate.Text;
  sDoorVendor     := edDoorVendor.Text;
  sDovetailOrder  := dvDovetailOrder.Text;
  sDovetailDue    := dbDovetailsDue.Text;
  sDovetailVendor := edDovetailsVendor.Text;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  ToolBar1.Setfocus;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDDPGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
var sDoorReceive, sDoorBoring, sDoorSanding : string;
begin
  inherited;
  sDoorReceive := VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorReceiving_TotalQty.Index));
  sDoorBoring  := VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorBoring_TotalQty.Index));
  sDoorSanding := VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorSanding_TotalQty.Index));

  AText := FloatToStr(StrToFloat(sDoorReceive) + StrToFloat(sDoorBoring) + StrToFloat(sDoorSanding));

end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((AText = '')) then AText := '0';
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((AText = '')) then AText := '0';
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((AText = '')) then AText := '0';
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoor_Ordered_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  sType := 'Door';
  AAllow := True;
  if ((AItem = gvDoorOrderingFinishDDP)) then AAllow := False;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishFinish_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishingType := DisplayValue;
  with dmDoorOrderingFinish.qryFinishColorLookup do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvDoorOrderingFinish.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvDoorOrderingFinish.Controller.FocusedRowIndex = -1 then
  begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderingFinish.qryDoorOrderingFinish do
    begin
      Edit;
      FieldValues['LoggedInDate'] := Now;
      FieldValues['LoggedInBy']:= gasBinder.UserID;
      if (sDoorOrder <> '') then FieldValues['Door_Ordered_Date'] := sDoorOrder;
      if (sDoorDue <> '') then FieldValues['Door_Scheduled_Date'] := sDoorDue;
      if (sDoorVendor <> '') then FieldValues['Door_Vendor'] := sDoorVendor;
      if sCaller = 'WO' then FieldValues['Remake_WO'] := sWoNum;
      end;
    end;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishStylePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sStyle := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishWoodPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sWood := DisplayValue;
  with dmDoorOrderingFinish.qryFinishTypeLookup do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Type) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Wood_Type = ''' + sWood + ''' ');
    Open;
  end;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDovetails_FinishTypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishingType := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDovetails_MaterialPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sWood := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDovetails_OrderedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  sType := 'Dovetail';
  AAllow := True;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvDovetailOrdering.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvDovetailOrdering.Controller.FocusedRowIndex = -1 then
  begin
    with dmDoorOrderingFinish.qryDovetailOrdering do
    begin
      Edit;
      FieldValues['LoggedInDate'] := Now;
      FieldValues['LoggedInBy']:= gasBinder.UserID;
      if (sDovetailOrder <> '') then FieldValues['Door_Ordered_Date'] := sDovetailOrder;
      if (sDovetailDue <> '') then FieldValues['Door_Scheduled_Date'] := sDovetailDue;
      if (sDovetailVendor <> '') then FieldValues['Door_Vendor'] := sDovetailVendor;
      if sCaller = 'WO' then FieldValues['Remake_WO'] := sWoNum;
      end;
    end;
end;

function TfrmDoorOrderingFinish.VarNullToString(varValue: Variant): String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmDoorOrderingFinish.VarNullToZero(varValue: Variant): String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

procedure TfrmDoorOrderingFinish.acCancelExecute(Sender: TObject);
begin
  inherited;
  dmDoorOrderingFinish.qryDovetailOrdering.Cancel;
  dmDoorOrderingFinish.qryDoorOrderingFinish.Cancel;
  dmDoorOrderingFinish.qryDoorOrdering.Cancel;
end;

procedure TfrmDoorOrderingFinish.acRemakeExecute(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  screen.cursor := crSQLWait;

  if sType = 'Door' then
  begin
    iRecordID   := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
    sJobID      := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishJobID.Index);
    sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
    sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);
    sWood       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishWood.Index);
    sFinishType := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishFinish_Type.Index);
    sFinishColor:= gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishFinish_Color.Index);
    sOrigPO     := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoor_PONum.Index);
    sVendor     := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoor_Vendor.Index);
    sStyle      := frmDoorOrderingFinish.VarNullToString(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index));
    try
      if frmRemakeDoorOrderingFinish = nil then
         Application.CreateForm(TfrmRemakeDoorOrderingFinish, frmRemakeDoorOrderingFinish);

       frmRemakeDoorOrderingFinish.sJobID       := self.sJobID;
       frmRemakeDoorOrderingFinish.sWood        := self.sWood;
       frmRemakeDoorOrderingFinish.sFinishType  := self.sFinishType;
       frmRemakeDoorOrderingFinish.sFinishColor := self.sFinishColor;
       frmRemakeDoorOrderingFinish.sOrigPO      := self.sOrigPO;
       frmRemakeDoorOrderingFinish.sVendor      := self.sVendor;
       frmRemakeDoorOrderingFinish.sStyle       := self.sStyle;
       frmRemakeDoorOrderingFinish.sType        := self.sType;
       sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
       sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);
       frmRemakeDoorOrderingFinish.ShowModal;
    finally
      FreeAndNil(frmRemakeDoorOrderingFinish);
    end;
   end;

  if sType = 'Dovetail' then
  begin
    iRecordID   := gvDovetailOrdering.Controller.SelectedRecords[0].RecordIndex;
    sJobID      := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_JobID.Index);
    sWood       := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Material.Index);
    sFinishType := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_FinishType.Index);
    sNotching   := frmDoorOrderingFinish.VarNullToString(gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Notching.Index));
    sTopEdge    := frmDoorOrderingFinish.VarNullToString(gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_TopEdge.Index));
    sOrigPO     := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_PONum.Index);
    sVendor     := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Vendor.Index);
    sStyle      := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Style.Index);
    try
      if frmRemakeDoorOrderingFinish = nil then
         Application.CreateForm(TfrmRemakeDoorOrderingFinish, frmRemakeDoorOrderingFinish);

      frmRemakeDoorOrderingFinish.sJobID       := self.sJobID;
      frmRemakeDoorOrderingFinish.sWood        := self.sWood;
      frmRemakeDoorOrderingFinish.sFinishType  := self.sFinishType;
      frmRemakeDoorOrderingFinish.sNotching    := self.sNotching;
      frmRemakeDoorOrderingFinish.sTopEdge     := self.sTopEdge;
      frmRemakeDoorOrderingFinish.sOrigPO      := self.sOrigPO;
      frmRemakeDoorOrderingFinish.sVendor      := self.sVendor;
      frmRemakeDoorOrderingFinish.sStyle       := self.sStyle;
      frmRemakeDoorOrderingFinish.sType        := self.sType;
      frmRemakeDoorOrderingFinish.ShowModal;
    finally
      FreeAndNil(frmRemakeDoorOrderingFinish);
    end;
   end;
  Screen.Cursor := crDefault;

end;

procedure TfrmDoorOrderingFinish.acSaveExecute(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if (dmDoorOrderingFinish.qryDoorOrderingFinish.State in dsEditModes) then
  begin
    dmDoorOrderingFinish.qryDoorOrderingFinish.FieldValues['JobID'] := sJobID;
    dmDoorOrderingFinish.qryDoorOrderingFinish.Post;
  end;

  if (dmDoorOrderingFinish.qryDovetailOrdering.State in dsEditModes) then
  begin
    dmDoorOrderingFinish.qryDovetailOrdering.FieldValues['JobID'] := sJobID;
    dmDoorOrderingFinish.qryDovetailOrdering.Post;
  end;

  if (dmDoorOrderingFinish.qryDoorOrdering.State in dsEditModes) then
    dmDoorOrderingFinish.qryDoorOrdering.Post;
end;

procedure TfrmDoorOrderingFinish.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (dmDoorOrderingFinish.qryDovetailOrdering.Active and (dmDoorOrderingFinish.qryDovetailOrdering.State in dsEditModes)) or
    (dmDoorOrderingFinish.qryDoorOrderingFinish.Active and (dmDoorOrderingFinish.qryDoorOrderingFinish.State in dsEditModes)) or
    (dmDoorOrderingFinish.qryDoorOrdering.Active and (dmDoorOrderingFinish.qryDoorOrdering.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
  acRemake.Enabled := acSave.Enabled;
end;

procedure TfrmDoorOrderingFinish.btnCalDoorFrmClick(Sender: TObject);
begin
  inherited;
  if gvDoorOrderingFinish.DataController.RecordCount > 0 then
  begin
    try
      //CHECK REQUIRED FIELDS
      //check for Cabinet Construction field
      with gvDoorOrderingFinish.DataController do
      begin
        if VarToStr(GetValue(0, gvDoorOrderingFinishDoorConstruction_Type.Index)) = '' then
        begin
          MessageDlg('Please fill in the "Cabinet Construction" field'+#13+#10+'             before proceeding.', mtError, [mbOK], 0);
          exit;
        end
        else
        if VarToStr(GetValue(0, gvDoorOrderingFinishDoorConstruction.Index)) = '' then
        begin
          MessageDlg('Please fill in the "Door Construction Type" field'+#13+#10+'               before proceeding', mtError, [mbOK], 0);
          exit;
        end;
      end;

      if frmDoorOrderingDEF = nil then
        Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);

        var iRecordID   := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
        sDoorName   := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index);
        sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
        sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);

      with frmDoorOrderingDEF do
      begin
        sDoorName   := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index);
        sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
        sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);
        sJobID      := self.sJobID;
        sCaller     := 'Door Orders';
        sContact    := 'Peter Frankel';
        sEmail      := 'doororders@precisioncabinets.com';
        sShipTo     := 'LV5';
        sShipVia    := 'Cal Door Truck';
        //sInstruct   := ('Any Non-Standard or Wainscot Panels Must Be Accompanied By A Drawing.');
        sOrderCom   := '';
        sAction     := 'EDIT';
        frmDoorOrderingDEF.ShowModal;
      end;
    finally
      FreeAndNil(frmDoorOrderingDEF);
    end;
  end;
end;

end.
