unit ufrmDoorOrderingDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxMemo, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, ToolWin, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGraphics, cxHyperLinkEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTPageSetup, PCTPrintPreview, PCTPrint, dxPSCore,
  dxPSContainerLnk, StdCtrls, cxLookAndFeelPainters, cxGroupBox,
  cxRadioGroup, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxLookAndFeels,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmDoorOrderingDEF = class(TPCTSecureForm)
    pnlJobInfo: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    edJobnum: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblPONum: TcxLabel;
    edPONum: TcxDBTextEdit;
    edDoorOrderDate: TcxDBDateEdit;
    lblOrderDate: TcxLabel;
    edShipDate: TcxDBDateEdit;
    lblShipDate: TcxLabel;
    lblShipTo: TcxLabel;
    lblShipVia: TcxLabel;
    lblSpecialInstructions: TcxLabel;
    lblRush: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    memRemakeNotes: TcxDBMemo;
    lblRemakeNotes: TcxLabel;
    edOriginalPONum: TcxDBTextEdit;
    lblOriginalPO: TcxLabel;
    edDoorMaterial: TcxDBTextEdit;
    lblMaterial: TcxLabel;
    lblConstruction: TcxLabel;
    edDoorStileRailSize: TcxDBTextEdit;
    lblStileRailSize: TcxLabel;
    edDoorConstruction: TcxDBComboBox;
    edDoorOutsideEdge: TcxDBTextEdit;
    lblOutsideEdge: TcxLabel;
    edDoorInsideEdge: TcxDBTextEdit;
    lblInsideEdge: TcxLabel;
    edDoorPanelType: TcxDBTextEdit;
    lblPanelType: TcxLabel;
    cbDrawerType: TcxDBComboBox;
    lblDrawerType: TcxLabel;
    edDoorTotalQty: TcxDBTextEdit;
    lblTotalQty: TcxLabel;
    lblShop: TcxLabel;
    lblPCT: TcxLabel;
    lblContact: TcxLabel;
    lblAddress: TcxLabel;
    lblStreet: TcxLabel;
    lblOfficePhone: TcxLabel;
    lblOfficeNum: TcxLabel;
    lblEmail: TcxLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    edContact: TcxTextEdit;
    edShipTo: TcxTextEdit;
    edShipVia: TcxTextEdit;
    lblType: TcxLabel;
    edType: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edDrawerTotalQty: TcxDBTextEdit;
    edDoorDeptTotal: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvDoorReorder: TcxGridDBTableView;
    gvDoorReorderID: TcxGridDBColumn;
    gvDoorReorderDoorOrdersID: TcxGridDBColumn;
    gvDoorReorderReOrderQty: TcxGridDBColumn;
    gvDoorReorderReOrderType: TcxGridDBColumn;
    gvDoorReorderReOrderWidth: TcxGridDBColumn;
    gvDoorReorderReOrderHeight: TcxGridDBColumn;
    gvDoorReorderReOrderNotes: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvDoorReorderLoggedInDT: TcxGridDBColumn;
    gvDoorReorderLoggedInBy: TcxGridDBColumn;
    cxLabel3: TcxLabel;
    edEmail: TcxTextEdit;
    lblBwood: TcxLabel;
    memSpecialInstructions: TcxDBMemo;
    edStainShade: TcxDBTextEdit;
    lblStainShade: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbDoorNamePropertiesEditValueChanged(Sender: TObject);
    procedure cbConsTypePropertiesEditValueChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function VarNullToString(varValue: Variant):String;
    procedure memSpecialInstructionsPropertiesEditValueChanged(
      Sender: TObject);
    procedure gvDoorReorderKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvDoorReorderCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvDoorReorderColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvDoorReorderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDoorReorderEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvDoorReorderMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure edDoorStileRailSizePropertiesEditValueChanged(
      Sender: TObject);
    //procedure cbConsTypePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Var sJobID, sID, sJobNumFull, sJobNum, sPart, sContact, sEmail, sConsType, sDoorName, sShipTo, sShipVia, sInstruct, sCaller, sOrderCom,
    sDSRS, sDCon, sOutEdge, sArchType, sInEdge, sPanel, sStain, sFinishColor : String;
  end;

var
  frmDoorOrderingDEF: TfrmDoorOrderingDEF;

implementation
uses udmDoorOrderingFinish, uGasBinder, udmGasBinder;
{$R *.dfm}


procedure TfrmDoorOrderingDEF.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmDoorOrderingFinish.qryDoorOrders.Cancel;

  btnPost.Enabled      := False;
  btnCancel.Enabled    := False;

  PCTPrint1.Enabled        := True;
  PCTPrintPreview1.Enabled := True;
  PCTPageSetup1.Enabled    := True;
  Toolbar1.SetFocus;

end;

procedure TfrmDoorOrderingDEF.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  dmDoorOrderingFinish.qryPostOrders.Refresh;

  with dmDoorOrderingFinish.qryPostOrders do begin
    Edit;
    FieldValues['Special_Instructions']    := memSpecialInstructions.Text;
    FieldValues['LastUpdate_DT']           := Now;
    FieldValues['LastUpdate_By']           := gasBinder.UserID;
    FieldValues['DoorMaterial']            := edDoorMaterial.Text;
    FieldValues['DoorStain_Shade']         := edStainShade.Text;
    FieldValues['DoorStileRailSize']       := edDoorStileRailSize.Text;
    FieldValues['DoorOutsideEdge']         := edDoorOutsideEdge.Text;
    FieldValues['DoorOrderType']           := edType.Text;
    FieldValues['DoorInsideEdge']          := edDoorInsideEdge.Text;
    FieldValues['DoorPanelType']           := edDoorPanelType.Text;
    Post;
  end;



  with dmDoorOrderingFinish.qryDoorReorder do begin
    Edit;
    FieldValues['DoorOrdersID']  := sID;
    FieldValues['LoggedInBy']    := GASBinder.UserID;
    FieldValues['LoggedInDT']    := now;
    Post;
  end;

  dmDoorOrderingFinish.qryDoorInfo.Refresh;  
  dmDoorOrderingFinish.qryDoorOrders.Refresh;
//  dmDoorOrderingFinish.qryDoorOrders.Refresh;

  btnPost.Enabled    := False;
  btnCancel.Enabled  := False;

  PCTPrint1.Enabled        := True;
  PCTPrintPreview1.Enabled := True;
  PCTPageSetup1.Enabled    := True;

end;

procedure TfrmDoorOrderingDEF.cbConsTypePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled           := True;
  btnCancel.Enabled         := True;
end;

procedure TfrmDoorOrderingDEF.cbDoorNamePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled           := True;
  btnCancel.Enabled         := True;

end;

procedure TfrmDoorOrderingDEF.edDoorStileRailSizePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

end;

procedure TfrmDoorOrderingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  dmDoorOrderingFinish.qryDoorOrders.Cancel;

  end;

procedure TfrmDoorOrderingDEF.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;                                               

end;

procedure TfrmDoorOrderingDEF.FormShow(Sender: TObject);
var sDoor : String;
begin
  inherited;
  Toolbar1.SetFocus;

  // Disable print btns till post (To display correct data).
  PCTPrint1.Enabled        := False;
  PCTPrintPreview1.Enabled := False;
  PCTPageSetup1.Enabled    := False;

  dxComponentPrinter1Link1.ReportTitle.Text := 'Door Order Cover Page';
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

  edContact.Text    := sContact;
  edEmail.Text      := sEmail;
  edShipTo.Text     := sShipTo;
  edShipVia.Text    := sShipVia;

  if sCaller = 'Door Reorders' then begin
     JvCaptionPanel2.Visible   := True;
     lblRush.Visible           := True;
     lblOriginalPO.Visible     := True;
     edOriginalPONum.Visible   := True;
     frmDoorOrderingDEF.Height := frmDoorOrderingDEF.Height -0;
  end
  else begin
  if sCaller = 'Door Orders' then begin
     JvCaptionPanel2.Visible   := False;
     lblRush.Visible           := False;
     lblOriginalPO.Visible     := False;
     edOriginalPONum.Visible   := False;
     frmDoorOrderingDEF.Height := frmDoorOrderingDEF.Height -339;
     end;
  end;

  with dmDoorOrderingFinish.qryDoorJobInfo do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM PCJobData WHERE ID LIKE '''+ sJobID +''' ');
    Open;
    sJobNum := FieldValues[VarNullToString('JobNum')];
    sPart := FieldValues[VarNullToString('Part')];

  if sPart <> '' then
      sJobNumFull := sJobNum + '-' + sPart
    else
      sJobNumFull := edJobNum.Text;
  end;

  edJobNum.Text := sJobNumFull;

  with dmDoorOrderingFinish.qryDoorOrders do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorOrders WHERE ID LIKE '''+ sID +''' ');
    Open;
    sFinishColor := FieldValues[VarNullToString('Finish_Color')];
    sStain := FieldValues[VarNullToString('Finish_Type')];
  end;

  with dmDoorOrderingFinish.qryDoorInfo do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DoorStain_Shade ');
    Sql.Add('FROM DoorOrders WHERE ID LIKE '''+sID+''' ');
    Open;
  end;

  // Door name lookup
  with dmDoorOrderingFinish.qryDoorSpecs do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorSpecs ');
    Sql.Add('WHERE PCT_Name LIKE '''+sDoorName+''' AND Construction_Type LIKE '''+sDCon+''' ');
    Open;
    if RecordCount = 1 then begin
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorStileRailSize'] <> dmDoorOrderingFinish.qryDoorSpecs.FieldValues['Stile_Rail_Size'] then edDoorStileRailSize.Text := FieldValues['Stile_Rail_Size'];
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorOutsideEdge'] <> dmDoorOrderingFinish.qryDoorSpecs.FieldValues['Outside_Edge'] then edDoorOutsideEdge.Text := FieldValues['Outside_Edge'];
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorInsideEdge'] <> dmDoorOrderingFinish.qryDoorSpecs.FieldValues['Inside_Edge'] then edDoorInsideEdge.Text    := FieldValues['Inside_Edge'];
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorPanelType'] <> dmDoorOrderingFinish.qryDoorSpecs.FieldValues['Panel_Type'] then edDoorPanelType.Text     := FieldValues['Panel_Type'];
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorOrderType'] <> dmDoorOrderingFinish.qryDoorSpecs.FieldValues['Arch_Type'] then edType.Text := FieldValues['Arch_Type'];
    end
    else
    if RecordCount < 1 then begin
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues[VarNullToString('DoorStileRailSize')] = '' then edDoorStileRailSize.Text := '';
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorOutsideEdge'] = '' then edDoorOutsideEdge.Text := '';
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorInsideEdge'] = '' then edDoorInsideEdge.Text := '';
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorPanelType'] = '' then edDoorStileRailSize.Text := '';
     if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorOrderType'] = '' then edType.Text := '';
    end;
  end;

  with dmDoorOrderingFinish.qryMaterial do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Color LIKE '''+sFinishColor+''' AND Finish_Type LIKE '''+sStain+''' ');
    Open;
    if RecordCount >= 1 then begin
      if dmDoorOrderingFinish.qryDoorOrders.FieldValues['DoorStain_Shade'] <> dmDoorOrderingFinish.qryMaterial.FieldValues['Stain_Shade'] then edStainShade.Text := FieldValues[VarNullToString('Stain_Shade')];
      edStainShade.Enabled := False;
    end
  else
    if RecordCount < 1 then begin
      edStainShade.Enabled := True;
      if dmDoorOrderingFinish.qryDoorInfo.FieldValues['DoorStain_Shade'] = '' then edStainShade.Text := '';
    end;
  end;


  with dmDoorOrderingFinish.qryDoorReorder do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DoorReorders WHERE DoorOrdersID LIKE '''+ sID +''' ');
    Open;
  end;

    with dmDoorOrderingFinish.qryPostOrders do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * ');
     Sql.Add('FROM DoorOrders WHERE ID LIKE '''+ sID +''' ');
     Open;
    end;

end;

procedure TfrmDoorOrderingDEF.gvDoorReorderCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDoorOrderingDEF.gvDoorReorderColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDoorOrderingDEF.gvDoorReorderEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  if (AItem <> gvDoorReorderLoggedInDT) AND (AItem <> gvDoorReorderLoggedInBy) AND (AItem <> gvDoorReorderID) AND (AItem <> gvDoorReorderDoorOrdersID) then AAllow := True else AAllow := False;


  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then begin
    with TcxGridDBTableView(Sender).DataController.DataSet do begin
      FieldValues['DoorOrdersID']  := sID;
      FieldValues['LoggedInBy']    := GASBinder.UserID;
      FieldValues['LoggedInDT']    := now;
    end;
  end;
end;

procedure TfrmDoorOrderingDEF.gvDoorReorderEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmDoorOrderingDEF.gvDoorReorderKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvDoorReorder.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDoorOrderingDEF.gvDoorReorderMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    with dmDoorOrderingFinish.qryDoorReorder do begin
      Edit;
      FieldValues['LoggedInDT'] := Now;
      FieldValues['LoggedInBy'] := gasBinder.UserID;
    end;
end;

procedure TfrmDoorOrderingDEF.memSpecialInstructionsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled           := True;
  btnCancel.Enabled         := True;
  PCTPrint1.Enabled         := False;
  PCTPrintPreview1.Enabled  := False;
  PCTPageSetup1.Enabled     := False;
end;

function TfrmDoorOrderingDEF.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
