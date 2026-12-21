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
  cxDataControllerConditionalFormattingRulesManagerDialog, dxUIAClasses,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmRemakeDoorOrderingFinish = class(TPCTSecureForm)
    JvCaptionPanel2: TJvCaptionPanel;
    tvRemakeDoor: TcxGridDBTableView;
    lvRemakeDoor: TcxGridLevel;
    grdDoor: TcxGrid;
    tvRemakeDoorID: TcxGridDBColumn;
    tvRemakeDoorJobID: TcxGridDBColumn;
    tvRemakeDoorWood: TcxGridDBColumn;
    tvRemakeDoorFinish_Type: TcxGridDBColumn;
    tvRemakeDoorDoorReceiving_TotalQty: TcxGridDBColumn;
    tvRemakeDoorDoorBoring_TotalQty: TcxGridDBColumn;
    tvRemakeDoorDoorSanding_TotalQty: TcxGridDBColumn;
    tvRemakeDoorDDP: TcxGridDBColumn;
    tvRemakeDoorFinish_Color: TcxGridDBColumn;
    tvRemakeDoorDoor_PONum: TcxGridDBColumn;
    tvRemakeDoorDoor_Ordered_Date: TcxGridDBColumn;
    tvRemakeDoorDoor_Received_Date: TcxGridDBColumn;
    tvRemakeDoorDoor_Scheduled_Date: TcxGridDBColumn;
    tvRemakeDoorDoor_Vendor: TcxGridDBColumn;
    tvRemakeDoorLoggedInBy: TcxGridDBColumn;
    tvRemakeDoorLoggedInDate: TcxGridDBColumn;
    tvRemakeDoorRemake: TcxGridDBColumn;
    tvRemakeDoorRemake_Reason: TcxGridDBColumn;
    tvRemakeDoorRemake_Resp_Company: TcxGridDBColumn;
    tvRemakeDoorRemake_Resp_Dept: TcxGridDBColumn;
    tvRemakeDoorRemake_Identified_During: TcxGridDBColumn;
    tvRemakeDoorRemake_OriginalPO: TcxGridDBColumn;
    tvRemakeDoorRemake_CabNum: TcxGridDBColumn;
    tvRemakeDoorRemake_WO: TcxGridDBColumn;
    tvRemakeDoorStyle: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    grdDovetail: TcxGrid;
    tvRemakeDovetail: TcxGridDBTableView;
    tvRemakeDovetailDovetails_ID: TcxGridDBColumn;
    tvRemakeDovetailDovetails_JobID: TcxGridDBColumn;
    tvRemakeDovetailDovetails_Style: TcxGridDBColumn;
    tvRemakeDovetailDovetails_Material: TcxGridDBColumn;
    tvRemakeDovetailDovetails_FinishType: TcxGridDBColumn;
    tvRemakeDovetailDovetails_Notching: TcxGridDBColumn;
    tvRemakeDovetailDovetails_TopEdge: TcxGridDBColumn;
    tvRemakeDovetailDovetails_TotalQty: TcxGridDBColumn;
    tvRemakeDovetailDovetails_PONum: TcxGridDBColumn;
    tvRemakeDovetailDovetails_OrderedDate: TcxGridDBColumn;
    tvRemakeDovetailDovetails_ExpectedDate: TcxGridDBColumn;
    tvRemakeDovetailDovetails_LoggedInBy: TcxGridDBColumn;
    tvRemakeDovetailDovetails_LoggedInDate: TcxGridDBColumn;
    tvRemakeDovetailDovetails_Vendor: TcxGridDBColumn;
    lvRemakeDovetail: TcxGridLevel;
    tvRemakeDovetailRemake_Reason: TcxGridDBColumn;
    tvRemakeDovetailRemake_Resp_Company: TcxGridDBColumn;
    tvRemakeDovetailRemake_Resp_Dept: TcxGridDBColumn;
    tvRemakeDovetailRemake_Identified_During: TcxGridDBColumn;
    tvRemakeDovetailRemake_OriginalPO: TcxGridDBColumn;
    tvRemakeDovetailRemake_CabNum: TcxGridDBColumn;
    tvRemakeDovetailRemake_WO: TcxGridDBColumn;
    tvRemakeDovetailRemake: TcxGridDBColumn;
    tvRemakeDoorDoor_Confirmed_Box: TcxGridDBColumn;
    tvRemakeDoorDoor_Received_Box: TcxGridDBColumn;
    tvRemakeDovetailDoor_Confirmed_Box: TcxGridDBColumn;
    tvRemakeDovetailDoor_Received_Box: TcxGridDBColumn;
    tvRemakeDoorDoorConstruction: TcxGridDBColumn;
    tvRemakeDoorDoorConstruction_Type: TcxGridDBColumn;
    tvRemakeDoorDrawerType: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    ToolButton4: TToolButton;
    btnReorders: TToolButton;
    ToolButton7: TToolButton;
    edConstructionType: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRemakeDoorDDPGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvDoorOrderingFinishWoodPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDoorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvRemakeDoorColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvRemakeDoorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRemakeDoorEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderingFinishFinish_TypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure tvRemakeDoorCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure tvRemakeDoorMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvRemakeDoorDoorReceiving_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvRemakeDoorDoorBoring_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvRemakeDoorDoorSanding_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvRemakeDovetailKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvRemakeDovetailMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvRemakeDovetailEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRemakeDovetailColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvRemakeDovetailCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvRemakeDovetailEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure tvRemakeDovetailDoor_Confirmed_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDovetailDoor_Received_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure tvRemakeDoorDoor_Ordered_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDovetailDovetails_OrderedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDoorDoor_Scheduled_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDovetailDovetails_ExpectedDatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnReordersClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure tvRemakeDoorRemake_Resp_DeptPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvRemakeDoorRemake_Identified_DuringPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    sFinishingType : string;
  public
    { Public declarations }
    sJobID, sNextPONum, sDoorOrder, sDoorDue, sDoorVendor, sDoorID, sWood, sFinishType, sFinishColor, sOrigPO, sVendor,
    sStyle, sNotching, sTopEdge, sType, sCaller, sWoNum, sDoorName, sDCon, sID, sAction, sErrorSub, sErrorStep : string;
    
  end;

var
  frmRemakeDoorOrderingFinish: TfrmRemakeDoorOrderingFinish;

implementation

uses
  udmDoorOrderReport, ufrmDoorOrderReport, ufrmDoorOrderingDEF, uGasBinder,
  uAssocExec, ShellAPI;

{$R *.dfm}

procedure TfrmRemakeDoorOrderingFinish.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmDoorOrderReport.qryRemakeDoorOrderingFinish.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRemakeDoorOrderingFinish.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  if (dmDoorOrderReport.qryRemakeDoorOrderingFinish.State in dsEditModes) then
  begin
    dmDoorOrderReport.qryRemakeDoorOrderingFinish.Edit;
    dmDoorOrderReport.qryRemakeDoorOrderingFinish.FieldValues['JobID'] := sJobID;
    dmDoorOrderReport.qryRemakeDoorOrderingFinish.Post;
  end;

  if (dmDoorOrderReport.qryDovetailRemake.State in dsEditModes) then
  begin
    dmDoorOrderReport.qryDovetailRemake.Edit;
    dmDoorOrderReport.qryDovetailRemake.FieldValues['JobID'] := sJobID;
    dmDoorOrderReport.qryDovetailRemake.Post;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRemakeDoorOrderingFinish.btnReordersClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID : String;
begin
  inherited;
  try

    //check for Cabinet Construction field
    with tvRemakeDoor.DataController do
    begin
      if VarToStr(GetValue(0, tvRemakeDoorDoorConstruction_Type.Index)) = '' then
      begin
        MessageDlg('Please fill in the "Cabinet Construction" field'+#13+#10+'             before proceeding.', mtError, [mbOK], 0);
        exit;
      end
      else
      if VarToStr(GetValue(0, tvRemakeDoorDoorConstruction.Index)) = '' then
      begin
        MessageDlg('Please fill in the "Door Construction Type" field'+#13+#10+'               before proceeding', mtError, [mbOK], 0);
        exit;
      end;
    end;

    if frmDoorOrderingDEF = nil then Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);

    iRecordID := tvRemakeDoor.Controller.SelectedRecords[0].RecordIndex;
    sDoorName   := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorStyle.Index);
    sDCon       := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorDoorConstruction_Type.Index);
    sID         := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorID.Index);

    with frmDoorOrderingDEF do
    begin
      sDoorName   := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorStyle.Index);
      sDCon       := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorDoorConstruction_Type.Index);
      sID         := tvRemakeDoor.DataController.GetValue(iRecordID, tvRemakeDoorID.Index);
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
  FormRev := '1.4c';
  inherited;
end;

procedure TfrmRemakeDoorOrderingFinish.FormShow(Sender: TObject);
begin
  inherited;

  //Get Door Info
  with dmDoorOrderReport.qryRemakeDoorOrderingFinish do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Remake = 1) and (Dovetails_TotalQty is null)) ');
    Open;
  end;
  //Get Dovetail Info
  with dmDoorOrderReport.qryDovetailRemake do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ((JobID LIKE '''+sJobID+''') AND (Remake = 1) and (Dovetails_TotalQty > 0)) ');
    Open;
  end;
  if sCaller = 'WO' then
  begin
    tvRemakeDoorRemake_WO.Visible := True;
    tvRemakeDovetailRemake_WO.Visible := True;
  end;

//Get Construction Type
  with dmDoorOrderReport.qryDoorReordering do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Construction_Type ');
    Sql.Add('FROM PCJobData WHERE (ID LIKE '''+sJobID+''')  ');
    Open;
//    edConstructionType.Text := FieldValues[VarNullToString('Construction_Type')];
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
  dmDoorOrderReport.qryDRWStyle.Open;
  dmDoorOrderReport.qryErrorSubDept.Open;
  dmDoorOrderReport.qryErrorStep.Open;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  ToolBar1.Setfocus;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDDPGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
var sDoorReceive, sDoorBoring, sDoorSanding : string;
begin
  inherited;
  sDoorReceive := frmDoorOrderReport.VarNullToZero(tvRemakeDoor.DataController.GetValue(ARecordIndex, tvRemakeDoorDoorReceiving_TotalQty.Index));
  sDoorBoring  := frmDoorOrderReport.VarNullToZero(tvRemakeDoor.DataController.GetValue(ARecordIndex, tvRemakeDoorDoorBoring_TotalQty.Index));
  sDoorSanding := frmDoorOrderReport.VarNullToZero(tvRemakeDoor.DataController.GetValue(ARecordIndex, tvRemakeDoorDoorSanding_TotalQty.Index));

  AText := FloatToStr(StrToFloat(sDoorReceive) + StrToFloat(sDoorBoring) + StrToFloat(sDoorSanding));

end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDoorBoring_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((tvRemakeDoor.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDoorReceiving_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((tvRemakeDoor.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDoorSanding_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if ((tvRemakeDoor.Controller.FocusedRowIndex = -1) AND (AText = '')) then AText := '0';
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDoor_Ordered_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorDoor_Scheduled_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
  begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  //Find the index of selected record
//  I := tvRemakeDoor.Controller.SelectedRecords[0].RecordIndex;
  AAllow := True;
  //Allow editing if blank
//  if ((AItem = tvRemakeDoorDoor_Confirmed_Box) AND (tvRemakeDoor.DataController.GetValue(I, tvRemakeDoorDoor_Confirmed_Box.Index) <> 'True')) then AAllow := True else AAllow := False;;
//  if ((AItem = tvRemakeDoorDoor_Received_Box) AND (tvRemakeDoor.DataController.GetValue(I, tvRemakeDoorDoor_Received_Box.Index) <> 'True')) then AAllow := True else AAllow := False;
  if ((AItem = tvRemakeDoorDDP)) then AAllow := False;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorEditKeyDown(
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
  with dmDoorOrderReport.qryFinishColorLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvRemakeDoor.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if tvRemakeDoor.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderReport.qryRemakeDoorOrderingFinish do begin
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

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorRemake_Identified_DuringPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sErrorStep := DisplayValue;

//  with dmDoorOrderReport.qryErrorStep do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT DISTINCT ProcessStep ');
//    Sql.Add('FROM ErrorsProcessSteps ');
//    Sql.Add('WHERE SubDept = '''+sErrorSub+''' ');
//    Open;
//  end;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDoorRemake_Resp_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sErrorSub := DisplayValue;

  with dmDoorOrderReport.qryErrorStep do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT ProcessStep ');
    Sql.Add('FROM ErrorsProcessSteps ');
    Sql.Add('WHERE SubDept = '''+sErrorSub+''' ');
    Open;
  end;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailDoor_Confirmed_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Confirmed_Box']  := 'True';
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Confirmed_Date'] := Now;
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
//  tvRemakeDovetail.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailDoor_Received_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  //CALCULATE COMPLETED QTY
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Received_Box']  := 'True';
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Received_Date'] := Now;
  tvRemakeDovetail.DataController.DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
//  tvRemakeDovetail.DataController.DataSet.Post;
//  gvDoorOrderReport.DataController.DataSet.Refresh;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailDovetails_ExpectedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorDue := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailDovetails_OrderedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDoorOrder := DisplayValue;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
  begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  AAllow := True;
//  Find the index of selected record
  //I := tvRemakeDovetail.Controller.SelectedRecords[0].RecordIndex;
////  Allow editing if blank
//  if ((AItem = tvRemakeDovetailDoor_Confirmed_Box) AND (tvRemakeDovetail.DataController.GetValue(I, tvRemakeDovetailDoor_Confirmed_Box.Index) = 'True')) then AAllow := False;;
//  if ((AItem = tvRemakeDovetailDoor_Received_Box) AND (tvRemakeDovetail.DataController.GetValue(I, tvRemakeDovetailDoor_Received_Box.Index) = 'True')) then AAllow := False;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvRemakeDovetail.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRemakeDoorOrderingFinish.tvRemakeDovetailMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if tvRemakeDovetail.Controller.FocusedRowIndex = -1 then begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderReport.qryDovetailRemake do begin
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

procedure TfrmRemakeDoorOrderingFinish.ToolButton5Click(Sender: TObject);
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

procedure TfrmRemakeDoorOrderingFinish.gvDoorOrderingFinishWoodPropertiesValidate(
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

function TfrmRemakeDoorOrderingFinish.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
