unit ufrmManufRef;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, dxSkinsCore, uGridOperations,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMemo, dxSkinscxPCPainter, cxPC,
  dxPSContainerLnk, cxDropDownEdit, cxCalendar, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers;

type
  TfrmManufRef = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    gvMfgGroup: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvMfgGroupGroup_ID: TcxGridDBColumn;
    gvMfgGroupJobID: TcxGridDBColumn;
    gvMfgGroupTotalQty: TcxGridDBColumn;
    gvMfgGroupCompletedQty: TcxGridDBColumn;
    gvMfgGroupRemainingQty: TcxGridDBColumn;
    gvMfgGroupGroup_Comments: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    gvMfgCustom: TcxGridDBTableView;
    gvMfgCustomID: TcxGridDBColumn;
    gvMfgCustomJobID: TcxGridDBColumn;
    gvMfgCustomCustomItem: TcxGridDBColumn;
    gvMfgCustomTotalQty: TcxGridDBColumn;
    gvMfgCustomRemaining: TcxGridDBColumn;
    gvMfgCustomCompleted: TcxGridDBColumn;
    gvMfgCustomComments: TcxGridDBColumn;
    dxComponentPrinter1Link2: TdxCustomContainerReportLink;
    gvMfgGroupTask_ID: TcxGridDBColumn;
    gvMfgGroupNailing: TcxGridDBColumn;
    gvMfgGroupJobNum: TcxGridDBColumn;
    gvMfgGroupPart: TcxGridDBColumn;
    gvMfgGroupDepartment: TcxGridDBColumn;
    gvMfgGroupTask_Group: TcxGridDBColumn;
    gvMfgCustomSend_Nailing: TcxGridDBColumn;
    gvMfgGroupTask_Type: TcxGridDBColumn;
    gvMfgGroupLastUpdatedBy: TcxGridDBColumn;
    gvMfgGroupLastUpdated_Date: TcxGridDBColumn;
    gvMfgCustomLastUpdated_Date: TcxGridDBColumn;
    gvMfgCustomLastUpdatedBy: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvMfgCustomCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvMfgGroupCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvMfgGroupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgCustomEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgGroupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMfgGroupLastUpdated_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgGroupGroup_CommentsPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgGroupNailingPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgGroupTotalQtyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgCustomTotalQtyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgCustomSend_NailingPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgCustomCommentsPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
    var sJobID : String;
  end;

var
  frmManufRef: TfrmManufRef;

implementation
uses udmMfgQuantities, uGASBinder, udmGASBinder;

{$R *.dfm}

procedure TfrmManufRef.cxTabControl1Change(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;
  if cxTabControl1.TabIndex = 0 then begin
    cxGrid1Level1.GridView := gvMfgGroup;
    dxComponentPrinter1Link2.ReportTitle.Text := 'Mfg Group Quantities';

    gvMfgGroup.BeginUpdate;
    with dmMfgQuantities.qryMfgGroup do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM Manuf_Group_Quantities_View WHERE JobID LIKE '''+sJobID+''' ');
       Open;
    end;

    gvMfgGroup.EndUpdate;
    PCTExpandAll1.Click;
    SaveGridToRegistry(gvMfgGroup);
  end;

  if cxTabControl1.TabIndex = 1 then begin
    cxGrid1Level1.GridView := gvMfgCustom;
    dxComponentPrinter1Link2.ReportTitle.Text := 'Mfg Custom Quantities';

    gvMfgCustom.BeginUpdate;
    with dmMfgQuantities.qryMfgCustom do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM Mfg_Custom_Quantities WHERE JobID LIKE '''+sJobID+''' ');
      Open;
    end;

    gvMfgCustom.EndUpdate;
    PCTExpandAll1.Click;
    SaveGridToRegistry(gvMfgCustom);
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmManufRef.FormCreate(Sender: TObject);
begin
  FormRev := '0.0m';
  inherited;

end;

procedure TfrmManufRef.FormShow(Sender: TObject);
begin
  inherited;
  screen.Cursor := crSQLWait;
  cxTabControl1Change(Self);
  screen.Cursor := crArrow;

end;

procedure TfrmManufRef.gvMfgCustomCommentsPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvMfgCustom.DataController.DataSet.FieldValues['Comments']         := DisplayValue;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgCustom.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgCustomCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
//  if AViewInfo.Column.Filtered then
//    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufRef.gvMfgCustomEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;

  if ((AItem = gvMfgCustomTotalQty) OR (AItem = gvMfgCustomComments) OR (AItem = gvMfgCustomSend_Nailing)) then AAllow := True else AAllow := False;

end;

procedure TfrmManufRef.gvMfgCustomSend_NailingPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvMfgCustom.DataController.DataSet.FieldValues['Send_Nailing']     := DisplayValue;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgCustom.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgCustomTotalQtyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvMfgCustom.DataController.DataSet.FieldValues['TotalQty']         := DisplayValue;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgCustom.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgCustom.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgGroupCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
//  if AViewInfo.Column.Filtered then
//    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufRef.gvMfgGroupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;

  if ((gvMfgGroup.Controller.FocusedRowIndex > -1) AND (AItem = gvMfgGroupTotalQty) OR (AItem = gvMfgGroupGroup_Comments) OR (AItem = gvMfgGroupNailing)) then AAllow := True else AAllow := False;

end;

procedure TfrmManufRef.gvMfgGroupGroup_CommentsPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvMfgGroup.DataController.DataSet.FieldValues['Group_Comments']   := DisplayValue;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgGroup.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgGroupKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
    if (key = VK_DOWN) or (key = VK_UP)  then
      Abort;
end;

procedure TfrmManufRef.gvMfgGroupLastUpdated_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
//  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
//  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
//  gvMfgGroup.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgGroupNailingPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  gvMfgGroup.DataController.DataSet.FieldValues['Nailing']          := DisplayValue;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgGroup.DataController.DataSet.Post;
end;

procedure TfrmManufRef.gvMfgGroupTotalQtyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvMfgGroup.DataController.DataSet.FieldValues['TotalQty']         := DisplayValue;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdated_Date'] := Now;
  gvMfgGroup.DataController.DataSet.FieldValues['LastUpdatedBy']    := gasBinder.UserID;
  gvMfgGroup.DataController.DataSet.Post;
end;

end.
