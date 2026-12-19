unit ufrmManufacturer;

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
  dxScrollbarAnnotations, cxTextEdit, cxCurrencyEdit;

type
  TfrmManufacturer = class(TForm)
    qryManufacturer: TADODataSet;
    dsManufacturer: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    pnlMain: TPanel;
    grdManufacturer: TcxGrid;
    tvManufacturer: TcxGridDBTableView;
    tvManufacturerManufacturerName: TcxGridDBColumn;
    lvManufacturer: TcxGridLevel;
    tvManufacturerManufacturerID: TcxGridDBColumn;
    tvManufacturerCollectionCount: TcxGridDBColumn;
    tvManufacturerGroupCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvManufacturerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvManufacturerDblClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManufacturer: TfrmManufacturer;

implementation

uses udmProducts, ufrmManufacturerDEF;

{$R *.dfm}

procedure TfrmManufacturer.btnSaveClick(Sender: TObject);
var
  frmManufacturerDEF: TfrmManufacturerDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmManufacturerDEF := TfrmManufacturerDEF.Create(Self);
    frmManufacturerDEF.ManufacturerID := -1;
    frmManufacturerDEF.ShowModal;
  finally
    frmManufacturerDEF.Release;
    qryManufacturer.Close;
    qryManufacturer.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmManufacturer.FormShow(Sender: TObject);
begin
  qryManufacturer.Close;
  qryManufacturer.Open;
end;

procedure TfrmManufacturer.tvManufacturerDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmManufacturerDEF: TfrmManufacturerDEF;
  sManufacturerID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvManufacturer.Controller.SelectedRecords[0].RecordIndex;
      sManufacturerID := VarToStr(tvManufacturer.DataController.GetValue(iRecordID, tvManufacturerManufacturerID.Index));
      try
        frmManufacturerDEF := TfrmManufacturerDEF.Create(Self);
        frmManufacturerDEF.ManufacturerID := StrToIntDef(sManufacturerID,-1);
        frmManufacturerDEF.ShowModal;
      finally
        frmManufacturerDEF.Release;
        qryManufacturer.Close;
        qryManufacturer.Open;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmManufacturer.tvManufacturerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
