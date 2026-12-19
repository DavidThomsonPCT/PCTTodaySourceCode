unit ufrmProductMeasureIssuesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTResetGrid,
  PCTRefreshButton, ToolWin, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  dxSkinsCore, cxGraphics, cxMaskEdit, cxDropDownEdit, cxTextEdit,
  cxDBEdit, cxControls, cxContainer, cxEdit, cxLabel, cxCalendar, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, cxTimeEdit, StdCtrls, JvExStdCtrls,
  JvScrollBar, JvExForms, JvScrollBox, dxPScxCommon, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Data.Win.ADODB, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSLbxLnk, dxScrollbarAnnotations, System.UITypes, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDBLookupComboBox, System.StrUtils;

type
  TfrmProductMeasureIssuesDEF = class(TForm)
    ToolBar1: TToolBar;
    ToolButton7: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    dsJobInfo: TDataSource;
    dsMeasureIssues: TDataSource;
    dsFollowUp: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edtJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edtPart: TcxDBTextEdit;
    pnlProductMeasureIssues: TJvCaptionPanel;
    grdIssues: TcxGrid;
    tvIssues: TcxGridDBTableView;
    tvIssuesID: TcxGridDBColumn;
    tvIssuesJobID: TcxGridDBColumn;
    tvIssuesIssueLoggedInDate: TcxGridDBColumn;
    tvIssuesIssueLoggedInBy: TcxGridDBColumn;
    tvIssuesRoomNum: TcxGridDBColumn;
    tvIssuesRoomName: TcxGridDBColumn;
    tvIssuesIssueType: TcxGridDBColumn;
    tvIssuesIssueCategory: TcxGridDBColumn;
    tvIssuesDescription: TcxGridDBColumn;
    tvIssuesSolution: TcxGridDBColumn;
    tvIssuesSolutionLoggedInDate: TcxGridDBColumn;
    tvIssuesSolutionLoggedInBy: TcxGridDBColumn;
    tvIssuesSolutionImplementedBy: TcxGridDBColumn;
    tvIssuesSolutionNotes: TcxGridDBColumn;
    lvIssues: TcxGridLevel;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryMeasureTypes: TFDQuery;
    qryMeasureCategories: TFDQuery;
    dsMeasureTypes: TDataSource;
    dsMeasureCategories: TDataSource;
    datMeasureIssues: TFDQuery;
    datFollowUps: TFDQuery;
    qryJobInfo: TFDQuery;
    tvIssuesProductLineID: TcxGridDBColumn;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    IssueTypes1: TMenuItem;
    IssueCategories1: TMenuItem;
    qrySalesOperationsAdmin: TFDQuery;
    tvIssuesLocation: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    procedure tvIssuesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvIssuesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvIssuesSolutionPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure datMeasureIssuesNewRecord(DataSet: TDataSet);
    procedure datMeasureIssuesBeforePost(DataSet: TDataSet);
    procedure IssueTypes1Click(Sender: TObject);
    procedure IssueCategories1Click(Sender: TObject);
    procedure tvIssuesProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FUserID: String;
    FProductID: integer;
    FProductLineID: integer;
    FJobID: integer;
    FIsSales, FIsOperations, FIsAdmin: boolean;
    procedure SetSalesOperationsAdmin;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;

implementation

uses udmProductMeasureIssues, ufrmMeasureIssueTypes, ufrmMeasureIssueCategories, ugasBinder;

{$R *.dfm}

procedure TfrmProductMeasureIssuesDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datMeasureIssues.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmProductMeasureIssuesDEF.acSaveExecute(Sender: TObject);
begin
  if datMeasureIssues.State in [dsEdit, dsinsert] then datMeasureIssues.Post;
  if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;

  Toolbar1.SetFocus;
  tvIssues.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProductMeasureIssuesDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMeasureIssues.Active and (datMeasureIssues.State in [dsEdit, dsInsert])) or
    (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductMeasureIssuesDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmProductMeasureIssuesDEF.datMeasureIssuesBeforePost(
  DataSet: TDataSet);
begin
//  if Length(DataSet.FieldByName('RoomNum').AsString) = 0 then
//  begin
//    MessageDlg('Please fill in the ''Room #'' field.', mtError, [mbOK],0);
//    Abort;
//  end;
//
//  if Length(DataSet.FieldByName('RoomName').AsString) = 0 then
//  begin
//    MessageDlg('Please fill in the ''Room Name'' field.', mtError, [mbOK],0);
//    Abort;
//  end;

  if DataSet.FieldByName('CategoryID').IsNull then
  begin
    MessageDlg('Please fill in the ''Category'' field.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Description'' field.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmProductMeasureIssuesDEF.datMeasureIssuesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('IssueLoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('IssueLoggedInBy').AsString := FUserID;
end;

procedure TfrmProductMeasureIssuesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datMeasureIssues.State in [dsEdit, dsinsert]) or
       (datFollowUps.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMeasureIssues.State in [dsEdit, dsinsert] then datMeasureIssues.Post;
      if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;
    end;
  end;
end;

procedure TfrmProductMeasureIssuesDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryProductLine.Close;
  qryProductLine.Open();

  qryMeasureTypes.Close;
  qryMeasuretypes.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryMeasureTypes.Open();

  qryMeasureCategories.Close;
  qryMeasureCategories.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryMeasureCategories.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open;

  datMeasureIssues.Close;
  datMeasureIssues.ParamByName('ProductID').AsInteger := FProductID;
  datMeasureIssues.ParamByName('ProductLineID').AsInteger := FProductLineID;
  datMeasureIssues.Open;

  datFollowUps.Close;
  datFollowUps.ParamByName('ProductID').AsInteger := FProductID;
  datFollowUps.ParamByName('ProductLineID').AsInteger := FProductLineID;
  datFollowUps.Open;

  SetSalesOperationsAdmin;

  PCTExpandAll1.Click;

  dxComponentPrinter1Link1.ReportTitle.Text :=
    'Measure Issues for Job # ' +edtJobName.Text + '  (' +qryJobInfo.FieldByName('JobNumPart').AsString +')';

  btnAdmin.Enabled := FIsAdmin;
end;

procedure TfrmProductMeasureIssuesDEF.IssueCategories1Click(Sender: TObject);
var
  frmMeasureIssueCategories:TfrmMeasureIssueCategories;
begin
  frmMeasureIssueCategories := TfrmMeasureIssueCategories.Create(Self);
  try
    frmMeasureIssueCategories.ShowModal;
  finally
    frmMeasureIssueCategories.Release;
    qryMeasureCategories.Close;
    qryMeasureCategories.Open();
  end;
end;

procedure TfrmProductMeasureIssuesDEF.IssueTypes1Click(Sender: TObject);
var
  frmMeasureIssueTypes:TfrmMeasureIssueTypes;
begin
  frmMeasureIssueTypes := TfrmMeasureIssueTypes.Create(Self);
  try
    frmMeasureIssueTypes.ShowModal;
  finally
    frmMeasureIssueTypes.Release;
    qryMeasureTypes.Close;
    qryMeasureTypes.Open();
  end;
end;

procedure TfrmProductMeasureIssuesDEF.SetSalesOperationsAdmin;
begin
  FIsSales := False;
  FIsOperations := False;

  qrySalesOperationsAdmin.Close;
  qrySalesOperationsAdmin.ParamByName('UserID').Value := FUserID;
  qrySalesOperationsAdmin.Open;
  if qrySalesOperationsAdmin.RecordCount = 1 then
  begin
    FIsOperations := qrySalesOperationsAdmin.FieldByName('AllowOperations').AsBoolean;
    FIsSales := qrySalesOperationsAdmin.FieldByName('AllowSales').AsBoolean;
    FIsAdmin := qrySalesOperationsAdmin.FieldByName('AllowMeasureIssues').AsBoolean;
  end;
end;

procedure TfrmProductMeasureIssuesDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProductMeasureIssuesDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmProductMeasureIssuesDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
end;

procedure TfrmProductMeasureIssuesDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductMeasureIssuesDEF.tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvFollowUps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductMeasureIssuesDEF.tvIssuesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmProductMeasureIssuesDEF.tvIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductMeasureIssuesDEF.tvIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  //Resize new row for Description entries
  if (tvIssues.Controller.SelectedRecordCount = 0) and (AItem = tvIssuesDescription) then
  begin
    tvIssues.OptionsView.DataRowHeight := 75;
  end;

  AAllow := False;

  if ((AItem = tvIssuesRoomNum) and (FIsOperations)) or
      ((AItem = tvIssuesRoomName) and (FIsOperations)) or
       ((AItem = tvIssuesLocation) and (FIsOperations)) or
        ((AItem = tvIssuesIssueType) and (FIsOperations)) or
         ((AItem = tvIssuesIssueCategory) and (FIsOperations)) or
          ((AItem = tvIssuesDescription) and (FIsOperations)) then
    AAllow := True;
  if (((AItem = tvIssuesSolution) and (FIsSales)) or
      ((AItem = tvIssuesSolutionLoggedInDate) and (FIsSales))) or
        (AItem = tvIssuesSolutionNotes) then
    AAllow := True;

  if btnAdmin.Down and (AItem = tvIssuesSolution) then AAllow := True;

end;

procedure TfrmProductMeasureIssuesDEF.tvIssuesProductLineIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
end;

procedure TfrmProductMeasureIssuesDEF.tvIssuesSolutionPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  tvIssues.DataController.DataSet.FieldValues['Solution'] := DisplayValue;
  tvIssues.DataController.DataSet.FieldValues['SolutionLoggedInDate'] := Now;
  tvIssues.DataController.DataSet.FieldValues['SolutionLoggedInBy'] := FUserID;
end;

end.
