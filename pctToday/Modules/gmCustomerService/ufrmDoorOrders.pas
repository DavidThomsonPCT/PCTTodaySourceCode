unit ufrmDoorOrders;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxLabel, cxDBEdit,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin,
  cxDBLookupComboBox, dxSkinscxPCPainter, cxCheckBox;

type
  TfrmDoorOrders = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    JvCaptionPanel2: TJvCaptionPanel;
    gvRemakeDoorOrderingFinish: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvRemakeDoorOrderingFinishID: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishJobID: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishWood: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishFinish_Type: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorReceiving_TotalQty: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorBoring_TotalQty: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorSanding_TotalQty: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDDP: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishFinish_Color: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_PONum: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Ordered_Date: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Received_Date: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Scheduled_Date: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Vendor: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishLoggedInBy: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishLoggedInDate: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_Reason: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_Resp_Company: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_Resp_Dept: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_Identified_During: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_OriginalPO: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_CabNum: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishRemake_WO: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishStyle: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvRemakeDovetailOrdering: TcxGridDBTableView;
    gvRemakeDovetailOrderingDovetails_ID: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_JobID: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_Style: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_Material: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_FinishType: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_Notching: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_TopEdge: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_TotalQty: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_PONum: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_OrderedDate: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_ExpectedDate: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_LoggedInBy: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_LoggedInDate: TcxGridDBColumn;
    gvRemakeDovetailOrderingDovetails_Vendor: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    gvRemakeDovetailOrderingRemake_Reason: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_Resp_Company: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_Resp_Dept: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_Identified_During: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_OriginalPO: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_CabNum: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake_WO: TcxGridDBColumn;
    gvRemakeDovetailOrderingRemake: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Confirmed_Box: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoor_Received_Box: TcxGridDBColumn;
    gvRemakeDovetailOrderingDoor_Confirmed_Box: TcxGridDBColumn;
    gvRemakeDovetailOrderingDoor_Received_Box: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorConstruction: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDrawerType: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvRemakeDoorOrderingFinishKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRemakeDoorOrderingFinishColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvRemakeDoorOrderingFinishEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderingFinishFinish_TypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDoorOrderingFinishCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvRemakeDovetailOrderingKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRemakeDovetailOrderingColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvRemakeDovetailOrderingCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvRemakeDovetailOrderingEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure gvRemakeDoorOrderingFinishDoor_Ordered_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDovetailOrderingDovetails_OrderedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
    sFinishingType : string;
  public
    { Public declarations }
    sJobID, sNextPONum, sDoorOrder, sDoorDue, sDoorVendor, sDoorID, sWood, sFinishType, sFinishColor, sOrigPO, sVendor,
    sStyle, sNotching, sTopEdge, sType, sCaller, sWoNum, sDoorName, sDCon, sID, sAction : string;
    
  end;

var
  frmDoorOrders: TfrmDoorOrders;

implementation
uses udmShippedReport, udmDoorOrders, uGasBinder, AssocExec, ShellAPI;

{$R *.dfm}

procedure TfrmDoorOrders.FormCreate(Sender: TObject);
begin
  FormRev := '1.3a';
  inherited;
end;

procedure TfrmDoorOrders.FormShow(Sender: TObject);
begin
  inherited;

  //Get Door Info
  with dmDoorOrderReport.qryRemakeDoorOrderingFinish do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Dovetails_TotalQty is null)) ');
    Open;
  end;
  //Get Dovetail Info
  with dmDoorOrderReport.qryDovetailRemake do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Dovetails_TotalQty > 0)) ');
    Open;
  end;



  //Open lookup datasets
  dmDoorOrderReport.qryDSpecs.Open;
  dmDoorOrderReport.qryCabCon.Open;
  dmDoorOrderReport.qryWoodLookup.Open;
  dmDoorOrderReport.qryFinishTypeLookup.Open;
  dmDoorOrderReport.qryFinishColorLookup.Open;
  dmDoorOrderReport.qryVendorLookup.Open;
  dmDoorOrderReport.qryStyleLookup.Open;
  dmDoorOrderReport.qryDefectLookup.Open;
  ToolBar1.Setfocus;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  gvRemakeDoorOrderingFinish.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishDoor_Ordered_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrders.gvDoorOrderingFinishFinish_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishingType := DisplayValue;
  with dmDoorOrderReport.qryFinishColorLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;

procedure TfrmDoorOrders.gvRemakeDoorOrderingFinishKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingDovetails_OrderedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrders.gvRemakeDovetailOrderingKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvRemakeDovetailOrdering.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrders.ToolButton3Click(Sender: TObject);
var oldCurs: TCursor;
    AssExc: TAssocExec;
    handle: HWND;
begin
  inherited;
  oldCurs := screen.Cursor;
  screen.Cursor := crHourGlass;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Cal Door Reorders.pdf'), nil, nil, SW_SHOW);
  screen.cursor := oldCurs;
end;

procedure TfrmDoorOrders.ToolButton5Click(Sender: TObject);
var oldCurs: TCursor;
    AssExc: TAssocExec;
    handle: HWND;
begin
  inherited;
  oldCurs := screen.Cursor;
  screen.Cursor := crHourGlass;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Decore-Ative Dovetails.pdf'), nil, nil, SW_SHOW);
  screen.cursor := oldCurs;
end;

function TfrmDoorOrders.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
