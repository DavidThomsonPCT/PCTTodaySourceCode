unit ufrmSuggest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, dxSkinsCore, dxSkinscxPCPainter, cxControls, cxPC,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  DB, cxDBData, cxTextEdit, cxCalendar, cxMemo, cxDropDownEdit, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxSpellChecker,
  cxGridLevel, cxGridBandedTableView, cxGridDBBandedTableView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, dxPSContainerLnk, cxImage, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.AppEvnts, Data.Win.ADODB, dxUIAClasses,
  dxPScxEditorLnks, dxPSTextLnk;

type
  TfrmSuggest = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    grdSuggest: TcxGrid;
    tvSuggest: TcxGridDBTableView;
    lvSuggest: TcxGridLevel;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    cxTabControl1: TcxTabControl;
    JvMainMenu1: TJvMainMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvSuggestID: TcxGridDBColumn;
    tvSuggestFullName: TcxGridDBColumn;
    tvSuggestSubDept: TcxGridDBColumn;
    tvSuggestPosition: TcxGridDBColumn;
    tvSuggestMainCategory: TcxGridDBColumn;
    tvSuggestSubCategory: TcxGridDBColumn;
    tvSuggestComments: TcxGridDBColumn;
    tvSuggestLoggedInDate: TcxGridDBColumn;
    tvSuggestLoggedInBy: TcxGridDBColumn;
    tvSuggestAssignedDate: TcxGridDBColumn;
    tvSuggestAssignedTo: TcxGridDBColumn;
    tvSuggestApprovedDate: TcxGridDBColumn;
    tvSuggestApprovedBy: TcxGridDBColumn;
    tvSuggestCompleteDate: TcxGridDBColumn;
    tvSuggestCompleteBy: TcxGridDBColumn;
    tvSuggestCancelDate: TcxGridDBColumn;
    tvSuggestCancelBy: TcxGridDBColumn;
    tvSuggestStage: TcxGridDBColumn;
    tvSuggestNotes: TcxGridDBColumn;
    tvSuggestImage: TcxGridDBColumn;
    qrySuggest: TADODataSet;
    dsSuggest: TDataSource;
    qrySuggestAll: TADODataSet;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure tvSuggestCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSuggestDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sEquipID : String;
  end;

var
  frmSuggest: TfrmSuggest;

implementation

uses udmSuggest, uGridOperations, ufrmSuggestDEF, ugasBinder;

{$R *.dfm}

procedure TfrmSuggest.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  Screen.Cursor := crHourglass;
  qrySuggest.Close;
  dsSuggest.DataSet := qrySuggest;

  if cxTabControl1.TabIndex = 0 then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Quality Suggestions';
    qrySuggest.Parameters.ParamByName('Category').Value := 'Quality';

    with tvSuggest.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvSuggestSubCategory, foEqual, 'Suggestion', 'Suggestion');
      Active := True;
    end;
  end
  else
  if cxTabControl1.TabIndex = 1 then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Safety Suggestions';
    qrySuggest.Parameters.ParamByName('Category').Value := 'Safety';

    with tvSuggest.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvSuggestSubCategory, foEqual, 'Suggestion', 'Suggestion');
      Active := True;
    end;
    SaveGridToRegistry(tvSuggest);
  end
  else
  if cxTabControl1.TabIndex = 2 then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'All Suggestions';
    qrySuggestAll.Close;
    qrySuggestAll.Open;
    dsSuggest.DataSet := qrySuggestAll;
    with tvSuggest.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvSuggestSubCategory, foEqual, 'Suggestion', 'Suggestion');
      Active := True;
    end;
    SaveGridToRegistry(tvSuggest);
  end
  else
  if cxTabControl1.TabIndex = 3 then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Performance';
    qrySuggest.Parameters.ParamByName('Category').Value := 'Quality';
    with tvSuggest.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvSuggestSubCategory, foEqual, 'Performance', 'Performance');
      Active := True;
    end;
  end;
  qrySuggest.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmSuggest.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmSuggest.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvSuggest);
  cxTabControl1Change(self);
end;

procedure TfrmSuggest.tvSuggestCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSuggest.tvSuggestDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSuggestDEF: TfrmSuggestDEF;
  sSuggestID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID   := tvSuggest.Controller.SelectedRecords[0].RecordIndex;
  sSuggestID  := tvSuggest.DataController.GetValue(iRecordID, tvSuggestID.Index);

  frmSuggestDEF := TfrmSuggestDEF.Create(Self);
  try
    frmSuggestDEF.SuggestID := StrToINtDef(sSuggestID,0);
    frmSuggestDEF.UserID := gasBinder.UserID;
    frmSuggestDEF.ShowModal
  finally
    frmSuggestDEF.Release;
    PCTRefreshButton1.Click;
    with tvSuggest.DataController.DataSet do
    begin
      Locate('ID', sSuggestID,[]);
    end;
  end;
  Screen.Cursor := crDefault;
end;

end.
