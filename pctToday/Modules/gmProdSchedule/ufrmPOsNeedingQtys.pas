unit ufrmPOsNeedingQtys;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData,
  cxCurrencyEdit, cxTextEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll, Vcl.ComCtrls,
  Vcl.ToolWin, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmPOsNeedingQtys = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    JvCaptionPanel1: TJvCaptionPanel;
    tvNeeded: TcxGridDBTableView;
    lvNeeded: TcxGridLevel;
    grdNeeded: TcxGrid;
    qryNeeded: TADODataSet;
    dsNeeded: TDataSource;
    tvNeededID: TcxGridDBColumn;
    tvNeededPONumber: TcxGridDBColumn;
    tvNeededJobNumPart: TcxGridDBColumn;
    tvNeededBuilder: TcxGridDBColumn;
    tvNeededProjectName: TcxGridDBColumn;
    tvNeededLotNum: TcxGridDBColumn;
    tvNeededPM: TcxGridDBColumn;
    tvNeededGreenFolderCompleted: TcxGridDBColumn;
    tvNeededStage: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvNeededCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvNeededEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvNeededDblClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPOsNeedingQtys: TfrmPOsNeedingQtys;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmCabinetPOQtys, uGridOperations;

procedure TfrmPOsNeedingQtys.FormShow(Sender: TObject);
begin
  tvNeeded.DataController.Filter.BeginUpdate;
  try
    tvNeeded.DataController.Filter.Root.Clear;
    tvNeeded.DataController.Filter.Root.AddItem
          (tvNeededStage, foEqual, '1 - PO Created' ,'1 - PO Created');
  finally
    tvNeeded.DataController.Filter.Active := True;
    tvNeeded.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvNeeded);

  qryNeeded.Close;
  qryNeeded.Open;
end;

procedure TfrmPOsNeedingQtys.tvNeededCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPOsNeedingQtys.tvNeededDblClick(Sender: TObject);
var
  iRecordID : integer;
  sHeaderID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmCabinetPOQtys: TfrmCabinetPOQtys;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvNeeded.Controller.SelectedRecords[0].RecordIndex;
      sHeaderID := VarToStr(tvNeeded.DataController.GetValue(iRecordID, tvNeededID.Index));
      frmCabinetPOQtys := TfrmCabinetPOQtys.Create(Self);
      try
        frmCabinetPOQtys.POHeaderID := StrToIntDef(sHeaderID,0);
        frmCabinetPOQtys.UserID := FUserID;
        frmCabinetPOQtys.ShowModal;
      finally
        frmCabinetPOQtys.Release;
      end;
    end;
  end;

end;

procedure TfrmPOsNeedingQtys.tvNeededEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
