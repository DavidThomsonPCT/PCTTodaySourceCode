unit ufrmBusinessType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxCheckBox,
  cxImageComboBox, dxPScxDBEditorLnks, dxPSTextLnk, dxUIAClasses;

type
  TfrmBusinessType = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvBusinessType: TcxGridDBTableView;
    lvBusinessType: TcxGridLevel;
    grdBusinessType: TcxGrid;
    qryBusinessType: TADODataSet;
    dsBusinessType: TDataSource;
    tvBusinessTypeID: TcxGridDBColumn;
    tvBusinessTypeDescription: TcxGridDBColumn;
    tvBusinessTypeRequirement: TcxGridDBColumn;
    tvBusinessTypeUsed: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    tvBusinessTypeClosedBy: TcxGridDBColumn;
    tvBusinessTypeClosedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    tvBusinessTypeCalculateStatusStage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvBusinessTypeDblClick(Sender: TObject);
    procedure tvBusinessTypeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBusinessTypeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetBusinessTypeData;
  public
    { Public declarations }
  end;

var
  frmBusinessType: TfrmBusinessType;

implementation

uses uGasBinder, udmBusinessType, ufrmBusinessTypeDEF, uGridOperations;

{$R *.dfm}

procedure TfrmBusinessType.btnNewClick(Sender: TObject);
var
  frmBusinessTypeDEF : TfrmBusinessTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmBusinessTypeDEF := TfrmBusinessTypeDEF.Create(self);
  try
    frmBusinessTypeDEF.ID := 0;
    frmBusinessTypeDEF.UserID := gasBinder.UserID;
    frmBusinessTypeDEF.ShowModal;
  finally
    frmBusinessTypeDEF.Release;
    GetBusinessTypeData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBusinessType.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmBusinessType.FormShow(Sender: TObject);
begin
  inherited;

  tvBusinessType.DataController.Filter.BeginUpdate;
  try
    tvBusinessType.DataController.Filter.Root.Clear;
    tvBusinessType.DataController.Filter.Root.AddItem(tvBusinessTypeClosedDate, foLike, '', 'blank');
  finally
    tvBusinessType.DataController.Filter.Active := True;
    tvBusinessType.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvBusinessType);
  GetBusinessTypeData;
end;

procedure TfrmBusinessType.GetBusinessTypeData;
begin
  qryBusinessType.Close;
  qryBusinessType.Open;
end;

procedure TfrmBusinessType.tvBusinessTypeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBusinessType.tvBusinessTypeDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmBusinessTypeDEF : TfrmBusinessTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvBusinessType.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvBusinessType.DataController.GetValue(iRecordID, tvBusinessTypeID.Index));

  frmBusinessTypeDEF := TfrmBusinessTypeDEF.Create(self);
  try
    frmBusinessTypeDEF.ID := StrToIntDef(sID,0);
    frmBusinessTypeDEF.UserID := gasBinder.UserID;
    frmBusinessTypeDEF.ShowModal;
  finally
    frmBusinessTypeDEF.Release;
    GetBusinessTypeData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBusinessType.tvBusinessTypeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  
end;

end.


