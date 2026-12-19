unit ufrmFindOperationsPOs;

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
  TfrmFindOperationsPOs = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsPO: TDataSource;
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
    qryPO: TFDQuery;
    tvPOID: TcxGridDBColumn;
    tvPONumMain: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvProductLineID: TcxGridDBColumn;
    tvProductLine: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvStage: TcxGridDBColumn;
    tvStageDate: TcxGridDBColumn;
    tvAmount: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvSplitNumber: TcxGridDBColumn;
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
    FPOID, FPONumMain, FJobID, FProductLineID: Integer;
  public
    { Public declarations }
  end;

function FindOperationsPO(AArgs: String;
  var aPOID, aPONumMain, aJobID, aProductLineID: integer): Boolean;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder, uGridOperations;

function FindOperationsPO(AArgs: String;
  var aPOID, aPONumMain, aJobID, aProductLineID: integer): Boolean;
var
  frmFindOperationsPO: TfrmFindOperationsPOs;
begin
  Result := false;
  aPOID := 0;
  aPONumMain := 0;
  aJobID := 0;
  aProductLineID := 0;

  frmFindOperationsPO := TfrmFindOperationsPOs.Create(Application);
  with frmFindOperationsPO do
  begin
    edtPONum.Text := aArgs;
    try
      qryPO.Close;
      qryPO.ParamByName('SEARCH').Value := edtPONum.Text;
      qryPO.Open;
      if qryPO.RecordCount = 1 then
      begin
        aPOID := qryPO.FieldByName('POID').AsInteger;
        aPONumMain := qryPO.FieldByName('PONumMain').AsInteger;
        aJobID := qryPO.FieldByName('JobID').AsInteger;
        aProductLineID := qryPO.FieldByName('ProductLineID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryPO.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aPOID := FPOID;
          aPONumMain := FPONumMain;
          aJobID := FJobID;
          aProductLineID := FProductLineID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindOperationsPOs.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindOperationsPOs.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindOperationsPOs.tvProductLineStylesGetContentStyle(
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

procedure TfrmFindOperationsPOs.edtPONumEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindOperationsPOs.edtPONumExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindOperationsPOs.edtPONumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryPO.Close;
    qryPO.ParamByName('SEARCH').Value := edtPONum.Text;
    qryPO.Open;
    if (qryPO.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryPO.RecordCount > 0;
  end;
end;

procedure TfrmFindOperationsPOs.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryPO.Active then qryPO.Close;
end;

procedure TfrmFindOperationsPOs.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
end;

procedure TfrmFindOperationsPOs.btnOkClick(Sender: TObject);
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
      FPOID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvPOID.Index)),0);
      FPONumMain := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvPONumMain.Index)),0);
      FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);
      FProductLineID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvProductLineID.Index)),0);
    end;
  end;

  ModalResult := mrOk;
end;

end.
