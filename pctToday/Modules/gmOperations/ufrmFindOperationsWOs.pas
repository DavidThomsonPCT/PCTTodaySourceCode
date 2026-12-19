unit ufrmFindOperationsWOs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit, cxMemo,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmFindOperationsWOs = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsWO: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtSearch: TEdit;
    tvProductLine: TcxGridDBColumn;
    tvProductLineID: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvStage: TcxGridDBColumn;
    tvStageDate: TcxGridDBColumn;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvAmount: TcxGridDBColumn;
    qryWO: TFDQuery;
    tvID: TcxGridDBColumn;
    tvProductID: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtSearchEnter(Sender: TObject);
    procedure edtSearchExit(Sender: TObject);
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FWOID, FJobID, FProductID, FProductLineID: Integer;
  public
    { Public declarations }
  end;

function FindOperationsWO(AArgs: String;
  var aWOID, aJobID, aProductID, aProductLineID: integer): Boolean;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder, uGridOperations;

function FindOperationsWO(AArgs: String;
  var aWOID, aJobID, aProductID, aProductLineID: integer): Boolean;
var
  frmFindOperationsWO: TfrmFindOperationsWOs;
begin
  Result := false;
  aWOID := 0;
  aJobID := 0;
  aProductID := 0;
  aProductLineID := 0;

  frmFindOperationsWO := TfrmFindOperationsWOs.Create(Application);
  with frmFindOperationsWO do
  begin
    edtSearch.Text := aArgs;
    try
      qryWO.Close;
      qryWO.ParamByName('SEARCH').Value := edtSearch.Text;
      qryWO.Open;
      if qryWO.RecordCount = 1 then
      begin
        aWOID := qryWO.FieldByName('ID').AsInteger;
        aJobID := qryWO.FieldByName('JobID').AsInteger;
        aProductID := qryWO.FieldByName('ProductID').AsInteger;
        aProductLineID := qryWO.FieldByName('ProductLineID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryWO.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aWOID := FWOID;
          aJobID := FJobID;
          aProductID := FProductID;
          aProductLineID := FProductLineID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindOperationsWOs.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindOperationsWOs.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindOperationsWOs.tvProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmFindOperationsWOs.edtSearchEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindOperationsWOs.edtSearchExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindOperationsWOs.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryWO.Close;
    qryWO.ParamByName('SEARCH').Value := edtSearch.Text;
    qryWO.Open;
    if (qryWO.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryWO.RecordCount > 0;
  end;
end;

procedure TfrmFindOperationsWOs.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryWO.Active then qryWO.Close;
end;

procedure TfrmFindOperationsWOs.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
end;

procedure TfrmFindOperationsWOs.btnOkClick(Sender: TObject);
var
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
      FWOID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvID.Index)),0);
      FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
      FProductID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvProductID.Index)),0);
      FProductLineID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvProductLineID.Index)),0);
    end;
  end;

  ModalResult := mrOk;
end;

end.
