unit ufrmProductGFCIssuesDEF;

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
  TfrmProductGFCIssuesDEF = class(TForm)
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
    dsGFCIssues: TDataSource;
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
    pnlProductGFCIssues: TJvCaptionPanel;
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
    tvIssuesSolutionImplementedDate: TcxGridDBColumn;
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
    qryGFCTypes: TFDQuery;
    qryGFCCategories: TFDQuery;
    dsGFCTypes: TDataSource;
    dsGFCCategories: TDataSource;
    datGFCIssues: TFDQuery;
    datFollowUps: TFDQuery;
    qryJobInfo: TFDQuery;
    tvIssuesProductLineID: TcxGridDBColumn;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    IssueTypes1: TMenuItem;
    IssueCategories1: TMenuItem;
    qrySalesOperations: TFDQuery;
    procedure tvIssuesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvIssuesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvIssuesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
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
    procedure tvIssuesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvIssuesSolutionPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure datGFCIssuesNewRecord(DataSet: TDataSet);
    procedure datGFCIssuesBeforePost(DataSet: TDataSet);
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
    FIsSales, FIsOperations: boolean;
    procedure SetSalesOperations;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF;

implementation

uses udmProductGFCIssues, ufrmGFCIssueTypes, ufrmGFCIssueCategories, ugasBinder;

{$R *.dfm}

procedure TfrmProductGFCIssuesDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datGFCIssues.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmProductGFCIssuesDEF.acSaveExecute(Sender: TObject);
begin
  if datGFCIssues.State in [dsEdit, dsinsert] then datGFCIssues.Post;
  if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;

  Toolbar1.SetFocus;
  tvIssues.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProductGFCIssuesDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datGFCIssues.Active and (datGFCIssues.State in [dsEdit, dsInsert])) or
    (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductGFCIssuesDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmProductGFCIssuesDEF.datGFCIssuesBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('RoomNum').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Room #'' field.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('RoomName').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Room Name'' field.', mtError, [mbOK],0);
    Abort;
  end;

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

procedure TfrmProductGFCIssuesDEF.datGFCIssuesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('IssueLoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('IssueLoggedInBy').AsString := FUserID;
end;

procedure TfrmProductGFCIssuesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datGFCIssues.State in [dsEdit, dsinsert]) or
       (datFollowUps.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datGFCIssues.State in [dsEdit, dsinsert] then datGFCIssues.Post;
      if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;
    end;
  end;
end;

procedure TfrmProductGFCIssuesDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryProductLine.Close;
  qryProductLine.Open();

  qryGFCTypes.Close;
  qryGFCtypes.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryGFCTypes.Open();

  qryGFCCategories.Close;
  qryGFCCategories.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryGFCCategories.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open;

  datGFCIssues.Close;
  datGFCIssues.ParamByName('ProductID').AsInteger := FProductID;
  datGFCIssues.ParamByName('ProductLineID').AsInteger := FProductLineID;
  datGFCIssues.Open;

  datFollowUps.Close;
  datFollowUps.ParamByName('ProductID').AsInteger := FProductID;
  datFollowUps.ParamByName('ProductLineID').AsInteger := FProductLineID;
  datFollowUps.Open;

  SetSalesOperations;

  PCTExpandAll1.Click;

  dxComponentPrinter1Link1.ReportTitle.Text :=
    'GFC Issues for Job # ' +edtJobName.Text + '  (' +qryJobInfo.FieldByName('JobNumPart').AsString +')';
end;

procedure TfrmProductGFCIssuesDEF.IssueCategories1Click(Sender: TObject);
var
  frmGFCIssueCategories:TfrmGFCIssueCategories;
begin
  frmGFCIssueCategories := TfrmGFCIssueCategories.Create(Self);
  try
    frmGFCIssueCategories.ShowModal;
  finally
    frmGFCIssueCategories.Release;
    qryGFCCategories.Close;
    qryGFCCategories.Open();
  end;
end;

procedure TfrmProductGFCIssuesDEF.IssueTypes1Click(Sender: TObject);
var
  frmGFCIssueTypes:TfrmGFCIssueTypes;
begin
  frmGFCIssueTypes := TfrmGFCIssueTypes.Create(Self);
  try
    frmGFCIssueTypes.ShowModal;
  finally
    frmGFCIssueTypes.Release;
    qryGFCTypes.Close;
    qryGFCTypes.Open();
  end;
end;

procedure TfrmProductGFCIssuesDEF.SetSalesOperations;
begin
  FIsSales := False;
  FIsOperations := False;

  qrySalesOperations.Close;
  qrySalesOperations.ParamByName('UserID').Value := FUserID;
  qrySalesOperations.Open;
  if qrySalesOperations.RecordCount = 1 then
  begin
    FIsOperations := qrySalesOperations.FieldByName('AllowOperations').AsBoolean;
    FIsSales := qrySalesOperations.FieldByName('AllowSales').AsBoolean;
  end;
end;

procedure TfrmProductGFCIssuesDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProductGFCIssuesDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
end;

procedure TfrmProductGFCIssuesDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvFollowUps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
//  if (Sender.Controller.SelectedRecordCount <> 0) then AAllow := True;
//  if (Sender.Controller.SelectedRecordCount = 0) then AAllow := True;
//
//  if (Sender.Controller.SelectedRecordCount <> 0) and
//      (AItem = tvIssuesSolutionLoggedInDate) then AAllow := True;

  //Resize new row for Description entries
  if (tvIssues.Controller.SelectedRecordCount = 0) and (AItem = tvIssuesDescription) then
  begin
    tvIssues.OptionsView.DataRowHeight := 75;
  end;

  AAllow := False;
  begin
    if ((AItem = tvIssuesRoomNum) and (FIsOperations)) or
        ((AItem = tvIssuesRoomName) and (FIsOperations)) or
         ((AItem = tvIssuesIssueType) and (FIsOperations)) or
          ((AItem = tvIssuesIssueCategory) and (FIsOperations)) or
           ((AItem = tvIssuesDescription) and (FIsOperations)) then
    AAllow := True;
    if ((AItem = tvIssuesSolution) and (FIsSales)) or
        ((AItem = tvIssuesSolutionLoggedInDate) and (FIsSales)) or
         ((AItem = tvIssuesSolutionImplementedDate) and (FIsSales)) or
          ((AItem = tvIssuesSolutionNotes) and (FIsSales)) then
    AAllow := True;
  end;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvIssues.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmProductGFCIssuesDEF.tvIssuesProductLineIDStylesGetContentStyle(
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

procedure TfrmProductGFCIssuesDEF.tvIssuesSolutionPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  tvIssues.DataController.DataSet.FieldValues['Solution'] := DisplayValue;
  tvIssues.DataController.DataSet.FieldValues['SolutionLoggedInDate'] := Now;
  tvIssues.DataController.DataSet.FieldValues['SolutionLoggedInBy'] := FUserID;
end;

end.
