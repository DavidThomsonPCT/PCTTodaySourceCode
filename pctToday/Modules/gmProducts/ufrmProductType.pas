unit ufrmProductType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, ActnList, DBClient, Provider,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, cxTextEdit, cxBlobEdit, cxMemo, PCTResetGrid,
  PCTRefreshButton, PCTExpandAll, PCTCollapseAll;

type
  TfrmProductType = class(TForm)
    qryProductType: TADODataSet;
    dsProductType: TDataSource;
    pnlMain: TPanel;
    grdProductType: TcxGrid;
    tvProductType: TcxGridDBTableView;
    lvProductType: TcxGridLevel;
    tvProductTypeProductTypeID: TcxGridDBColumn;
    tvProductTypeProductTypeName: TcxGridDBColumn;
    tvProductTypeProductTypeComments: TcxGridDBColumn;
    tvProductTypeMFGProcess: TcxGridDBColumn;
    tvProductTypeProductSizeType: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    btnRefresh: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnNew: TToolButton;
    tvProductTypeUOM: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvProductTypeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductTypeDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmProductType: TfrmProductType;

implementation

uses udmProducts, ufrmProductTypeDEF;

{$R *.dfm}

procedure TfrmProductType.btnNewClick(Sender: TObject);
var
  frmProductTypeDEF: TfrmProductTypeDEF;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductTypeDEF := TfrmProductTypeDEF.Create(Self);
    frmProductTypeDEF.ProductTypeID := -1;
    frmProductTypeDEF.ShowModal;
  finally
    frmProductTypeDEF.Release;
  end;
  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductType.FormShow(Sender: TObject);
begin
  qryProductType.Close;
  qryProductType.Open;
end;

procedure TfrmProductType.OpenDataSets;
begin
end;

procedure TfrmProductType.tvProductTypeDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductTypeID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProductTypeDEF: TfrmProductTypeDEF;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvProductType.Controller.SelectedRecords[0].RecordIndex;
      sProductTypeID := VarToStr(tvProductType.DataController.GetValue(iRecordID, tvProductTypeProductTypeID.Index));
      try
        frmProductTypeDEF := TfrmProductTypeDEF.Create(Self);
        frmProductTypeDEF.ProductTypeID := StrToIntDef(sProductTypeID,-1);
        frmProductTypeDEF.ShowModal;
      finally
        frmProductTypeDEF.Release;
      end;
      btnRefresh.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductType.tvProductTypeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
