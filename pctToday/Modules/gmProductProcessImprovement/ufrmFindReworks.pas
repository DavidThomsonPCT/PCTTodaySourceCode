unit ufrmFindReworks;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFindReworks = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsSearch: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    Panel1: TPanel;
    Label2: TLabel;
    edtPONum: TEdit;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    qrySearch: TFDQuery;
    tvJobID: TcxGridDBColumn;
    tvProductLineID: TcxGridDBColumn;
    tvProductLine: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvPICount: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtPONumEnter(Sender: TObject);
    procedure edtPONumExit(Sender: TObject);
    procedure edtPONumKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FJobID, FProductLineID: Integer;
    FHasPI: Boolean;
  public
    { Public declarations }
  end;

function FindReworks(AArgs: String;
  var aJobID, aProductLineID: integer;var aHasPI: boolean): Boolean;

implementation

{$R *.dfm}

uses udmProductReWorks, ugasBinder, uGridOperations;

function FindReworks(AArgs: String;
  var aJobID, aProductLineID: integer;var aHasPI: boolean): Boolean;
var
  frmFindOperationsPO: TfrmFindReworks;
begin
  Result := false;
  aJobID := 0;
  aProductLineID := 0;

  frmFindOperationsPO := TfrmFindReworks.Create(Application);
  with frmFindOperationsPO do
  begin
    edtPONum.Text := aArgs;
    try
      qrySearch.Close;
      qrySearch.ParamByName('SEARCH').Value := edtPONum.Text;
      qrySearch.Open;
      if qrySearch.RecordCount = 1 then
      begin
        aJobID := qrySearch.FieldByName('JobID').AsInteger;
        aProductLineID := qrySearch.FieldByName('ProductLineID').AsInteger;
        aHasPI := qrySearch.FieldByName('PICount').AsInteger > 0;
        Result := True;
      end
      else
      begin
        btnOK.Enabled := qrySearch.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aJobID := FJobID;
          aProductLineID := FProductLineID;
          aHasPI := FHasPI;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindReworks.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindReworks.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindReworks.tvProductLineStylesGetContentStyle(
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
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmFindReworks.edtPONumEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindReworks.edtPONumExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindReworks.edtPONumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qrySearch.Close;
    qrySearch.ParamByName('SEARCH').Value := edtPONum.Text;
    qrySearch.Open;
    if (qrySearch.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qrySearch.RecordCount > 0;
  end;
end;

procedure TfrmFindReworks.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qrySearch.Active then qrySearch.Close;
end;

procedure TfrmFindReworks.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
end;

procedure TfrmFindReworks.btnOkClick(Sender: TObject);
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
      FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
      FProductLineID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvProductLineID.Index)),0);
      FHasPI := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvPICount.Index)),0) > 0;
    end;
  end;

  ModalResult := mrOk;
end;

end.
