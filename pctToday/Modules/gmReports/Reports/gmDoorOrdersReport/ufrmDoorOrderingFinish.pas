unit ufrmDoorOrderingFinish;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxLabel, cxDBEdit,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin,
  cxDBLookupComboBox, dxSkinscxPCPainter, cxCheckBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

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
    procedure btnPostClick(Sender: TObject);
    procedure gvDoorOrderingFinishCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvDoorOrderingFinishMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure dbDoorOrderDatePropertiesEditValueChanged(Sender: TObject);
    procedure dbDoorDueDatePropertiesEditValueChanged(Sender: TObject);
    procedure edDoorVendorPropertiesEditValueChanged(Sender: TObject);
    procedure dbDrawerOrderDatePropertiesEditValueChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnRemakeClick(Sender: TObject);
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
    procedure gvDovetailOrderingDovetails_StylePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDovetailOrderingDovetails_MaterialPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDovetailOrderingDoor_Confirmed_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDovetailOrderingDoor_Received_BoxPropertiesValidate(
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
//    procedure btnReordersClick(Sender: TObject);
  private
    { Private declarations }
    sFinishingType : string;
  public
    { Public declarations }
    sJobID, sNextPONum, sDoorOrder, sDoorDue, sDoorVendor, sDoorID, sWood, sFinishType, sFinishColor, sOrigPO, sVendor, sStyle, sConsType, sDoorName, sInstruct,
    sType, sNotching, sTopEdge, sDovetailOrder, sDovetailDue, sDovetailVendor, sCaller, sWoNum, sAction, sEmail, sPONum, sContact, sID, sShipTo, sShipVia, sDCon : string;
    
  end;

var
  frmDoorOrderingFinish: TfrmDoorOrderingFinish;

implementation

uses
  udmDoorOrderReport, ufrmDoorOrderReport, ufrmDoorOrderingDEF, uGasBinder,
  ufrmRemakeDoorOrderingFinish, uAssocExec, ShellAPI;

{$R *.dfm}

procedure TfrmDoorOrderingFinish.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmDoorOrderReport.qryDoorOrderingFinish.Cancel;
  dmDoorOrderReport.qryDovetailOrdering.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmDoorOrderingFinish.btnDoorCoverPageClick(Sender: TObject);
var oldCurs : TCursor;
     AssExc : TAssocExec;
     handle : HWND;
  iRecordID : Integer;
     sJobID : String;
begin
  inherited;
  oldCurs := screen.Cursor;
//  screen.Cursor := crHourGlass;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Cal Door.pdf'), nil, nil, SW_SHOW);
  screen.cursor := oldCurs;

end;

procedure TfrmDoorOrderingFinish.btnDovetailCoverPageClick(Sender: TObject);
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

procedure TfrmDoorOrderingFinish.btnPostClick(Sender: TObject);
var iRecordID, I : integer;
    sDDPTotal, sMfgFinishID, sManufFinishID, sDoors, sDrawerFaces, sPullouts, sWoodType, sFinishType, sFinishColor,sTaskID,
    sTaskGroup, sSql, sOldTaskID, sNewTaskID, sDSRS, sOutEdge, sInEdge, sPanel, sArchType, sArched : string;
begin
  inherited;
  if (dmDoorOrderReport.qryDoorOrderingFinish.State in dsEditModes) then
  begin
    dmDoorOrderReport.qryDoorOrderingFinish.Post;
    dmDoorOrderReport.qryDoorOrderingFinish.Edit;
    dmDoorOrderReport.qryDoorOrderingFinish.FieldValues['JobID'] := sJobID;
    dmDoorOrderReport.qryDoorOrderingFinish.Post;
  end;

  if (dmDoorOrderReport.qryDovetailOrdering.State in dsEditModes) then
  begin
    dmDoorOrderReport.qryDovetailOrdering.Post;
    dmDoorOrderReport.qryDovetailOrdering.Edit;
    dmDoorOrderReport.qryDovetailOrdering.FieldValues['JobID'] := sJobID;
    dmDoorOrderReport.qryDovetailOrdering.Post;
  end;

  if (dmDoorOrderReport.qryDoorOrdering.State in dsEditModes) then
  begin
    dmDoorOrderReport.qryDoorOrdering.Post;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmDoorOrderingFinish.dbDoorDueDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorDue    := dbDoorDueDate.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.dbDoorOrderDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorOrder  := dbDoorOrderDate.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.dbDovetailsDuePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailDue    := dbDovetailsDue.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.dbDrawerOrderDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.dvDovetailOrderPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailOrder  := dvDovetailOrder.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.edDoorVendorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDoorVendor := edDoorVendor.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.edDovetailsVendorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  sDovetailVendor := edDoorVendor.Text;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrderingFinish.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
    if btnPost.Enabled then begin
      if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
     end;
end;

procedure TfrmDoorOrderingFinish.FormCreate(Sender: TObject);
begin
  FormRev := '1.5a';
  inherited;
end;

procedure TfrmDoorOrderingFinish.FormShow(Sender: TObject);
begin
  inherited;
  //Get job info
  with dmDoorOrderReport.qryDoorOrdering do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM PcJobData WHERE ID LIKE '''+sJobID+''' ');
    Open;
  end;
  //Get Door Info
  with dmDoorOrderReport.qryDoorOrderingFinish do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND ((Remake IS NULL) OR (Remake = 0)) AND (Dovetails_TotalQty IS NULL)) ');
    Open;
  end;
  //Get Drawer Info
  with dmDoorOrderReport.qryDovetailOrdering do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND ((Remake IS NULL) OR (Remake = 0)) AND (Dovetails_TotalQty IS NOT NULL)) ');
    Open;
  end;

  if sCaller = 'WO' then begin
    gvDoorOrderingFinishRemake_WO.Visible := True;
    gvDovetailOrderingRemake_WO.Visible := True;
  end;


  //Open lookup datasets
  dmDoorOrderReport.qryDStyle.Open;
  dmDoorOrderReport.qryCabCon.Open;
  dmDoorOrderReport.qryWoodLookup.Open;
  dmDoorOrderReport.qryFinishTypeLookup.Open;
  dmDoorOrderReport.qryFinishColorLookup.Open;
  dmDoorOrderReport.qryDrawerTypeLookup.Open;
  dmDoorOrderReport.qryVendorLookup.Open;
  dmDoorOrderReport.qryStyleLookup.Open;
  dmDoorOrderReport.qryDefectLookup.Open;
  dmDoorOrderReport.qryDRWStyle.Open;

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
  sDoorReceive := frmDoorOrderReport.VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorReceiving_TotalQty.Index));
  sDoorBoring  := frmDoorOrderReport.VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorBoring_TotalQty.Index));
  sDoorSanding := frmDoorOrderReport.VarNullToZero(gvDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvDoorOrderingFinishDoorSanding_TotalQty.Index));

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

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;

  //CALCULATE COMPLETED QTY
  gvDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  gvDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  gvDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  gvDoorOrderingFinish.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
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
var I : Integer;
  begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  btnRemake.Enabled := True;  
  sType             := 'Door';
  AAllow := True;
//  Find the index of selected record
//  I := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
////  Allow editing if blank
//  if ((AItem = gvDoorOrderingFinishDoor_Confirmed_Box) AND (gvDoorOrderingFinish.DataController.GetValue(I, gvDoorOrderingFinishDoor_Confirmed_Box.Index) = 'True')) then AAllow := False;;
//  if ((AItem = gvDoorOrderingFinishDoor_Received_Box) AND (gvDoorOrderingFinish.DataController.GetValue(I, gvDoorOrderingFinishDoor_Received_Box.Index) = 'True')) then AAllow := False;
  if ((AItem = gvDoorOrderingFinishDDP)) then AAllow := False;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmDoorOrderingFinish.gvDoorOrderingFinishFinish_TypePropertiesValidate(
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
  if gvDoorOrderingFinish.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderReport.qryDoorOrderingFinish do begin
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
  with dmDoorOrderReport.qryFinishTypeLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Type) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Wood_Type = ''' + sWood + ''' ');
    Open;
  end;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  gvDovetailOrdering.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDoor_Received_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_Box']  := 'True';
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_Date'] := Now;
  gvDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
//  gvDovetailOrdering.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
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

procedure TfrmDoorOrderingFinish.gvDovetailOrderingDovetails_StylePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
//  sStyle := DisplayValue;
end;

procedure TfrmDoorOrderingFinish.gvDovetailOrderingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  btnRemake.Enabled := True;  
  sType             := 'Dovetail';
  AAllow := True;
//  Find the index of selected record
//  I := gvDovetailOrdering.Controller.SelectedRecords[0].RecordIndex;
////  Allow editing if blank
//  if ((AItem = gvDovetailOrderingDoor_Confirmed_Box) AND (gvDovetailOrdering.DataController.GetValue(I, gvDovetailOrderingDoor_Confirmed_Box.Index) = 'True')) then AAllow := False;;
//  if ((AItem = gvDovetailOrderingDoor_Received_Box) AND (gvDovetailOrdering.DataController.GetValue(I, gvDovetailOrderingDoor_Received_Box.Index) = 'True')) then AAllow := False;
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
  if gvDovetailOrdering.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderReport.qryDovetailOrdering do begin
      Edit;
      FieldValues['LoggedInDate'] := Now;
      FieldValues['LoggedInBy']:= gasBinder.UserID;
//      FieldValues['Style']:= '613';
      if (sDovetailOrder <> '') then FieldValues['Door_Ordered_Date'] := sDovetailOrder;
      if (sDovetailDue <> '') then FieldValues['Door_Scheduled_Date'] := sDovetailDue;
      if (sDovetailVendor <> '') then FieldValues['Door_Vendor'] := sDovetailVendor;
      if sCaller = 'WO' then FieldValues['Remake_WO'] := sWoNum;
      end;
    end;
end;

//procedure TfrmDoorOrderingFinish.btnReordersClick(Sender: TObject);
//var oldCurs : TCursor;
//     AssExc : TAssocExec;
//     handle : HWND;
//  iRecordID : Integer;
//     sJobID : String;
//begin
//  inherited;
//  try
//
//  if frmDoorOrderingDEF = nil then
//      Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);
//
//      iRecordID   := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
//      sDoorName   := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index);
//      sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
//      sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);
//
//    with frmDoorOrderingDEF do begin
//      sDoorName   := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index);
//      sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
//      sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);
//      sJobID      := self.sJobID;
//      sCaller     := 'Door Reorders';
//      sContact    := 'Peter Frankel';
//      sEmail      := 'doororders@precisioncabinets.com';
//      sShipTo     := 'LV5';
//      sShipVia    := 'Cal Door Truck';
//      sInstruct   := ('Any Non-Standard or Wainscot Panels Must Be Accompanied By A Drawing.');
//      sOrderCom   := 'RUSH!';
//      sAction     := 'EDIT';
//      frmDoorOrderingDEF.ShowModal;
//    end;
//   finally
//    FreeAndNil(frmDoorOrderingDEF);
//   end;
//end;

procedure TfrmDoorOrderingFinish.btnCalDoorFrmClick(Sender: TObject);
var oldCurs : TCursor;
     AssExc : TAssocExec;
     handle : HWND;
  iRecordID : Integer;
     sJobID : String;
begin
  inherited;
  try

    //CHECK REQUIRED FIELDS
//  with dmDoorOrderReport.qryMaterial do begin

    //check for Cabinet Construction field
      with gvDoorOrderingFinish.DataController do begin
        if VarToStr(GetValue(0, gvDoorOrderingFinishDoorConstruction_Type.Index)) = '' then begin
          MessageDlg('Please fill in the "Cabinet Construction" field'+#13+#10+'             before proceeding.', mtError, [mbOK], 0);
          exit;
      end else
        if VarToStr(GetValue(0, gvDoorOrderingFinishDoorConstruction.Index)) = '' then begin
          MessageDlg('Please fill in the "Door Construction Type" field'+#13+#10+'               before proceeding', mtError, [mbOK], 0);
          exit;
      end;
//      end;

  end;

    if frmDoorOrderingDEF = nil then
      Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);

      iRecordID   := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
      sDoorName   := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index);
      sDCon       := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index);
      sID         := gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index);

    with frmDoorOrderingDEF do begin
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

procedure TfrmDoorOrderingFinish.btnRemakeClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  screen.cursor := crSQLWait;

  if sType = 'Door' then begin
  iRecordID   := gvDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishJobID.Index));
  sDCon       := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoorConstruction_Type.Index));
  sID         := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishID.Index));
  sWood       := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishWood.Index));
  sFinishType := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishFinish_Type.Index));
  sFinishColor:= VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishFinish_Color.Index));
  sOrigPO     := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoor_PONum.Index));
  sVendor     := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishDoor_Vendor.Index));
  sStyle      := VarToStr(gvDoorOrderingFinish.DataController.GetValue(iRecordID, gvDoorOrderingFinishStyle.Index));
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

  if sType = 'Dovetail' then begin
  iRecordID   := gvDovetailOrdering.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_JobID.Index);
  sWood       := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Material.Index);
  sFinishType := gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_FinishType.Index);
  sNotching   := frmDoorOrderReport.VarNullToString(gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_Notching.Index));
  sTopEdge    := frmDoorOrderReport.VarNullToString(gvDovetailOrdering.DataController.GetValue(iRecordID, gvDovetailOrderingDovetails_TopEdge.Index));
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


  screen.cursor := crArrow;
end;

end.
