unit ufrmProductName;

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
  dxScrollbarAnnotations, cxTextEdit, cxDBLookupComboBox, cxHyperLinkEdit,
  cxButtonEdit, PCTCollapseAll, PCTExpandAll;

type
  TfrmProductName = class(TForm)
    qryProductName: TADODataSet;
    dsProductName: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnNew: TToolButton;
    grdProductName: TcxGrid;
    tvProductName: TcxGridDBTableView;
    tvProductNameProductNameID: TcxGridDBColumn;
    tvProductNameProductTypeID: TcxGridDBColumn;
    tvProductNameProductTypeName: TcxGridDBColumn;
    tvProductNameProductName: TcxGridDBColumn;
    tvProductNameBrochure: TcxGridDBColumn;
    tvProductNameWebSite: TcxGridDBColumn;
    lvProductName: TcxGridLevel;
    btnExpand: TPCTExpandAll;
    btnCollpase: TPCTCollapseAll;
    procedure FormShow(Sender: TObject);
    procedure tvProductNameEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductNameDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProductName: TfrmProductName;

implementation

uses udmProducts, ufrmProductNameDef;

{$R *.dfm}

procedure TfrmProductName.btnNewClick(Sender: TObject);
var
  frmProductNameDEF : TfrmProductNameDEF;
begin
  inherited;
  frmProductNameDEF := TfrmProductNameDEF.Create(Self);
  try
    frmProductNameDEF.UserID := FUserID;
    frmProductNameDEF.ProductNameID := -1;
    frmProductNameDEF.ShowModal;
  finally
    frmProductNameDEF.Release;
    OpenDataSets;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductName.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmProductName.OpenDataSets;
begin
  qryProductName.Close;
  qryProductName.Open;
end;

procedure TfrmProductName.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProductName.tvProductNameDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductNameID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProductNameDEF : TfrmProductNameDEF;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvProductName.Controller.SelectedRecords[0].RecordIndex;
      sProductNameID := VarToStr(tvProductName.DataController.GetValue(iRecordID, tvProductNameProductNameID.Index));
      frmProductNameDEF := TfrmProductNameDEF.Create(Self);
      try
        frmProductNameDEF.UserID := FUserID;
        frmProductNameDEF.ProductNameID := StrToIntDef(sProductNameID,0);
        frmProductNameDEF.ShowModal;
      finally
        frmProductNameDEF.Release;
        OpenDataSets;
        Screen.Cursor := crDefault;
      end;
    end;
  end;
end;

procedure TfrmProductName.tvProductNameEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if (AItem = tvProductNameBrochure) or (AItem = tvProductNameWebSite) then
    AAllow := True;
end;

end.
