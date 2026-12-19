unit ufrmRemakeDoorOrderingFinish;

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
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.AppEvnts;

type
  TfrmRemakeDoorOrderingFinish = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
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
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    Label1: TLabel;
    btnReorders: TToolButton;
    ToolButton7: TToolButton;
    gvRemakeDoorOrderingFinishDoorConstruction: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDoorConstruction_Type: TcxGridDBColumn;
    gvRemakeDoorOrderingFinishDrawerType: TcxGridDBColumn;
    edConstructionType: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvRemakeDoorOrderingFinishDDPGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvDoorOrderingFinishWoodPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDoorOrderingFinishKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRemakeDoorOrderingFinishColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvRemakeDoorOrderingFinishEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvRemakeDoorOrderingFinishEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderingFinishFinish_TypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure gvRemakeDoorOrderingFinishCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure gvRemakeDoorOrderingFinishMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
    procedure gvRemakeDovetailOrderingMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure gvRemakeDovetailOrderingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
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
    procedure gvRemakeDoorOrderingFinishDoor_Received_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDovetailOrderingDoor_Confirmed_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDovetailOrderingDoor_Received_BoxPropertiesValidate(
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
    procedure gvRemakeDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnReordersClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure gvRemakeDoorOrderingFinishRemake_Resp_DeptPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvRemakeDoorOrderingFinishRemake_Identified_DuringPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    sFinishingType : string;
    function VarNullToZero(varValue: Variant):String;
  public
    { Public declarations }
    sJobID, sNextPONum, sDoorOrder, sDoorDue, sDoorVendor, sDoorID, sWood, sFinishType, sFinishColor, sOrigPO, sVendor,
    sStyle, sNotching, sTopEdge, sType, sCaller, sWoNum, sDoorName, sDCon, sID, sAction, sErrorSub, sErrorStep : string;
    
  end;

var
  frmRemakeDoorOrderingFinish: TfrmRemakeDoorOrderingFinish;

implementation

uses
  udmDoorOrderingFinish, ufrmDoorOrderingFinish, ufrmDoorOrderingDEF, uGasBinder,
  uAssocExec, ShellAPI;

{$R *.dfm}

procedure TfrmRemakeDoorOrderingFinish.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRemakeDoorOrderingFinish.btnPostClick(Sender: TObject);
var iRecordID, I : integer;
    sDDPTotal, sMfgFinishID, sManufFinishID, sDoors, sDrawerFaces, sPullouts, sWoodType, sFinishType, sFinishColor,sTaskID, sTaskGroup, sSql, sOldTaskID, sNewTaskID : string;
begin
  inherited;
  Toolbar1.SetFocus;
//  dmMfgQuantities.qryDoorOrdering.Edit;
//  dmMfgQuantities.qryDoorOrdering.Post;

//  if (dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.State in [dsBrowse]) then abort;
  if ((dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.State in [dsInsert]) OR (dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.State in [dsEdit])) then begin
    dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.Edit;
    dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.FieldValues['JobID'] := sJobID;
    dmDoorOrderingFinish.qryRemakeDoorOrderingFinish.Post;
  end;

  if ((dmDoorOrderingFinish.qryDovetailRemake.State in [dsInsert]) OR (dmDoorOrderingFinish.qryDovetailRemake.State in [dsEdit])) then begin
    dmDoorOrderingFinish.qryDovetailRemake.Edit;
    dmDoorOrderingFinish.qryDovetailRemake.FieldValues['JobID'] := sJobID;
    dmDoorOrderingFinish.qryDovetailRemake.Post;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRemakeDoorOrderingFinish.btnReordersClick(Sender: TObject);
var
  AssExc : TAssocExec;
  handle : HWND;
  iRecordID : Integer;
  sJobID : String;
begin
  inherited;
  try
      //check for Cabinet Construction field
    with gvRemakeDoorOrderingFinish.DataController do
    begin
      if VarToStr(GetValue(0, gvRemakeDoorOrderingFinishDoorConstruction_Type.Index)) = '' then
      begin
        MessageDlg('Please fill in the "Cabinet Construction" field'+#13+#10+'             before proceeding.', mtError, [mbOK], 0);
        exit;
      end
      else
      if VarToStr(GetValue(0, gvRemakeDoorOrderingFinishDoorConstruction.Index)) = '' then
      begin
        MessageDlg('Please fill in the "Door Construction Type" field'+#13+#10+'               before proceeding', mtError, [mbOK], 0);
        exit;
      end;
    end;

    if frmDoorOrderingDEF = nil then
        Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);

    iRecordID := gvRemakeDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
    sDoorName   := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishStyle.Index);
    sDCon       := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishDoorConstruction_Type.Index);
    sID         := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishID.Index);

    with frmDoorOrderingDEF do
    begin
      sDoorName   := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishStyle.Index);
      sDCon       := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishDoorConstruction_Type.Index);
      sID         := gvRemakeDoorOrderingFinish.DataController.GetValue(iRecordID, gvRemakeDoorOrderingFinishID.Index);
      sJobID      := self.sJobID;
      sCaller     := 'Door Reorders';
      sContact    := 'Peter Frankel';
      sEmail      := 'doororders@precisioncabinets.com';
      sShipTo     := 'LV5';
      sShipVia    := 'Cal Door Truck';
      sInstruct   := ('Any Non-Standard or Wainscot Panels Must Be Accompanied By A Drawing.');
      sOrderCom   := 'RUSH!';
      sAction     := 'EDIT';
      frmDoorOrderingDEF.ShowModal;
    end;
  finally
   FreeAndNil(frmDoorOrderingDEF);
  end;
end;

procedure TfrmRemakeDoorOrderingFinish.FormClose(Sender: TObject;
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

procedure TfrmRemakeDoorOrderingFinish.FormCreate(Sender: TObject);
begin
  FormRev := '1.4b';
  inherited;
end;

procedure TfrmRemakeDoorOrderingFinish.FormShow(Sender: TObject);
begin
  inherited;

  //Get Door Info
  with dmDoorOrderingFinish.qryRemakeDoorOrderingFinish do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Remake = 1) and (Dovetails_TotalQty is null)) ');
    Open;
  end;
  //Get Dovetail Info
  with dmDoorOrderingFinish.qryDovetailRemake do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Remake = 1) and (Dovetails_TotalQty > 0)) ');
    Open;
  end;
  if sCaller = 'WO' then begin
    gvRemakeDoorOrderingFinishRemake_WO.Visible := True;
    gvRemakeDovetailOrderingRemake_WO.Visible := True;
  end;

//Get Construction Type
  with dmDoorOrderingFinish.qryDoorReordering do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Construction_Type ');
    Sql.Add('FROM PCJobData WHERE (ID LIKE '''+sJobID+''')  ');
    Open;
//    edConstructionType.Text := FieldValues[VarNullToString('Construction_Type')];
  end;

  //Open lookup datasets
  dmDoorOrderingFinish.qryDSpecs.Open;
  dmDoorOrderingFinish.qryCabCon.Open;
  dmDoorOrderingFinish.qryWoodLookup.Open;
  dmDoorOrderingFinish.qryFinishTypeLookup.Open;
  dmDoorOrderingFinish.qryFinishColorLookup.Open;
  dmDoorOrderingFinish.qryVendorLookup.Open;
  dmDoorOrderingFinish.qryStyleLookup.Open;
  dmDoorOrderingFinish.qryDefectLookup.Open;
  dmDoorOrderingFinish.qryDRWStyle.Open;
  dmDoorOrderingFinish.qryErrorSubDept.Open;
  dmDoorOrderingFinish.qryErrorStep.Open;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  ToolBar1.Setfocus;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDDPGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
var sDoorReceive, sDoorBoring, sDoorSanding : string;
begin
  inherited;
  sDoorReceive := VarNullToZero(gvRemakeDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvRemakeDoorOrderingFinishDoorReceiving_TotalQty.Index));
  sDoorBoring  := VarNullToZero(gvRemakeDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvRemakeDoorOrderingFinishDoorBoring_TotalQty.Index));
  sDoorSanding := VarNullToZero(gvRemakeDoorOrderingFinish.DataController.GetValue(ARecordIndex, gvRemakeDoorOrderingFinishDoorSanding_TotalQty.Index));

  AText := FloatToStr(StrToFloat(sDoorReceive) + StrToFloat(sDoorBoring) + StrToFloat(sDoorSanding));

end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoorBoring_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoorReceiving_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoorSanding_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  gvRemakeDoorOrderingFinish.DataController.DataSet.Post;
//  gvDoorOrderingFinish.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoor_Ordered_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoor_Received_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Received_Box']  := 'True';
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Received_Date'] := Now;
  gvRemakeDoorOrderingFinish.DataController.DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
//  gvRemakeDoorOrderingFinish.DataController.DataSet.Post;
//  gvDoorOrderingFinish.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishDoor_Scheduled_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
  begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  //Find the index of selected record
//  I := gvRemakeDoorOrderingFinish.Controller.SelectedRecords[0].RecordIndex;
  AAllow := True;
  //Allow editing if blank
//  if ((AItem = gvRemakeDoorOrderingFinishDoor_Confirmed_Box) AND (gvRemakeDoorOrderingFinish.DataController.GetValue(I, gvRemakeDoorOrderingFinishDoor_Confirmed_Box.Index) <> 'True')) then AAllow := True else AAllow := False;;
//  if ((AItem = gvRemakeDoorOrderingFinishDoor_Received_Box) AND (gvRemakeDoorOrderingFinish.DataController.GetValue(I, gvRemakeDoorOrderingFinishDoor_Received_Box.Index) <> 'True')) then AAllow := True else AAllow := False;
  if ((AItem = gvRemakeDoorOrderingFinishDDP)) then AAllow := False;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvDoorOrderingFinishFinish_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishingType := DisplayValue;
  with dmDoorOrderingFinish.qryFinishColorLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvRemakeDoorOrderingFinish.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderingFinish.qryRemakeDoorOrderingFinish do begin
      Edit;
      FieldValues['Remake']               := 'True';
      FieldValues['JobID']                := sJobID;
      FieldValues['LoggedInDate']         := Now;
      FieldValues['LoggedInBy']           := gasBinder.UserID;
      FieldValues['Door_Ordered_Date']    := Now;
      if (sWood <> '') then FieldValues['Wood'] := sWood;
      if (sFinishType <> '') then FieldValues['Finish_Type'] := sFinishType;
      if (sFinishColor <> '') then FieldValues['Finish_Color'] := sFinishColor;
      if (sOrigPO <> '') then FieldValues['Remake_OriginalPO'] := sOrigPO;
      if (sVendor <> '') then FieldValues['Door_Vendor'] := sVendor;
      if (sStyle <> '') then FieldValues['Style'] := sStyle;
      if sCaller = 'WO' then FieldValues['Remake_WO'] := sWoNum;
      end;
    end;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishRemake_Identified_DuringPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sErrorStep := DisplayValue;

//  with dmDoorOrderingFinish.qryErrorStep do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT DISTINCT ProcessStep ');
//    Sql.Add('FROM ErrorsProcessSteps ');
//    Sql.Add('WHERE SubDept = '''+sErrorSub+''' ');
//    Open;
//  end;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDoorOrderingFinishRemake_Resp_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sErrorSub := DisplayValue;

  with dmDoorOrderingFinish.qryErrorStep do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT ProcessStep ');
    Sql.Add('FROM ErrorsProcessSteps ');
    Sql.Add('WHERE SubDept = '''+sErrorSub+''' ');
    Open;
  end;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  gvRemakeDovetailOrdering.DataController.DataSet.Post;
//  gvDoorOrderingFinish.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingDoor_Received_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_Box']  := 'True';
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_Date'] := Now;
  gvRemakeDovetailOrdering.DataController.DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
//  gvRemakeDovetailOrdering.DataController.DataSet.Post;
//  gvDoorOrderingFinish.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingDovetails_ExpectedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingDovetails_OrderedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
  begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  AAllow := True;
//  Find the index of selected record
  //I := gvRemakeDovetailOrdering.Controller.SelectedRecords[0].RecordIndex;
////  Allow editing if blank
//  if ((AItem = gvRemakeDovetailOrderingDoor_Confirmed_Box) AND (gvRemakeDovetailOrdering.DataController.GetValue(I, gvRemakeDovetailOrderingDoor_Confirmed_Box.Index) = 'True')) then AAllow := False;;
//  if ((AItem = gvRemakeDovetailOrderingDoor_Received_Box) AND (gvRemakeDovetailOrdering.DataController.GetValue(I, gvRemakeDovetailOrderingDoor_Received_Box.Index) = 'True')) then AAllow := False;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvRemakeDovetailOrdering.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.gvRemakeDovetailOrderingMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvRemakeDovetailOrdering.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderingFinish.qryDovetailRemake do begin
      Edit;
      FieldValues['Remake']               := 'True';
      FieldValues['JobID']                := sJobID;
      FieldValues['LoggedInDate']         := Now;
      FieldValues['LoggedInBy']           := gasBinder.UserID;
      FieldValues['Door_Ordered_Date']    := Now;
      if (sWood <> '') then FieldValues['Wood'] := sWood;
      if (sFinishType <> '') then FieldValues['Finish_Type'] := sFinishType;
      if (sOrigPO <> '') then FieldValues['Remake_OriginalPO'] := sOrigPO;
      if (sVendor <> '') then FieldValues['Door_Vendor'] := sVendor;
      if (sStyle <> '') then FieldValues['Style'] := sStyle;
      if (sNotching <> '') then FieldValues['Dovetails_Notching'] := 'True';
      if (sTopEdge <> '') then FieldValues['Dovetails_TopEdge'] := 'True';
      if sCaller = 'WO' then FieldValues['Remake_WO'] := sWoNum;
      end;
    end;
end;

procedure TfrmRemakeDoorOrderingFinish.ToolButton3Click(Sender: TObject);
begin
  inherited;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Cal Door Reorders.pdf'), nil, nil, SW_SHOW);
end;

procedure TfrmRemakeDoorOrderingFinish.ToolButton5Click(Sender: TObject);
begin
  inherited;
  ShellEXECUTE(Handle, 'open', Pchar('P:\Manufacturing Engineering\Department Forms\Decore-Ative Dovetails.pdf'), nil, nil, SW_SHOW);
end;

procedure TfrmRemakeDoorOrderingFinish.gvDoorOrderingFinishWoodPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sWood := DisplayValue;
  with dmDoorOrderingFinish.qryFinishTypeLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Type) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Wood_Type = ''' + sWood + ''' ');
    Open;
  end;
end;

function TfrmRemakeDoorOrderingFinish.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmRemakeDoorOrderingFinish.VarNullToZero(varValue: Variant): String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

end.
