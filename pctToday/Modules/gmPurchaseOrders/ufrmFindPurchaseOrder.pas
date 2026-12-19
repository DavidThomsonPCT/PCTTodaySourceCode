unit ufrmFindPurchaseOrder;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, ExtCtrls, Buttons, System.StrUtils,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData, cxFindPanel,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit;

type
  TfrmFindPurchaseOrder = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    qryPO: TADODataSet;
    dsPO: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJobNumPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtPO: TEdit;
    Label1: TLabel;
    tvPO_Num: TcxGridDBColumn;
    tvProductLine: TcxGridDBColumn;
    tvVendor: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvPOType: TcxGridDBColumn;
    tvOrderReference: TcxGridDBColumn;
    tvJobFolderLink: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    tvProductLineID: TcxGridDBColumn;
    tvPONumMain: TcxGridDBColumn;
    tvSplitNumber: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtPOEnter(Sender: TObject);
    procedure edtPOExit(Sender: TObject);
    procedure edtPOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    { Private declarations }
    FPONum, FProductLineID, FJobID: Integer;
  public
    { Public declarations }
  end;

function FindPurchaseOrder(AArgs: String;
  var aPONum, aProductLineID, aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmPurchaseOrders;

function FindPurchaseOrder(AArgs: String;
  var aPONum, aProductLineID, aJobID: Integer): Boolean;
var
  frmFindPurchaseOrder: TfrmFindPurchaseOrder;
begin
  Result := false;
  aPONum := 0;
  aProductLineID := 0;

  frmFindPurchaseOrder := TfrmFindPurchaseOrder.Create(Application);
  with frmFindPurchaseOrder do
  begin
    edtPO.Text := aArgs;
    try
      qryPO.Close;
      qryPO.Parameters.ParamByName('SEARCH').Value := edtPO.Text;
      qryPO.Open;
      if qryPO.RecordCount = 1 then
      begin
        aPONum := qryPO.FieldByName('PO_Num').AsInteger;
        aProductLineID := qryPO.FieldByName('ProductLineID').AsInteger;
        aJobID := qryPO.FieldByName('JobID').AsInteger;
        Result := true;
      end
      else
      begin
        tv.DataController.FindCriteria.Text := aArgs;
        tv.Controller.ShowFindPanel;

        btnOK.Enabled := qryPO.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aPONum := FPONum;
          aProductLineID := FProductLineID;
          aJobID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindPurchaseOrder.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindPurchaseOrder.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobFolderLink then AAllow := True;

end;

procedure TfrmFindPurchaseOrder.tvProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Design')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Window')) then aStyle := styWindow;
end;

procedure TfrmFindPurchaseOrder.edtPOEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindPurchaseOrder.edtPOExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindPurchaseOrder.edtPOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryPO.Close;
    qryPO.Parameters.ParamByName('SEARCH').Value := edtPO.Text;
    qryPO.Open;
    if (qryPO.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryPO.RecordCount > 0;
  end;
end;

procedure TfrmFindPurchaseOrder.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryPO.Active then qryPO.Close;
end;

procedure TfrmFindPurchaseOrder.btnOkClick(Sender: TObject);
begin
  FPONum := qryPO.FieldByName('PO_Num').AsInteger;
  FProductLineID := qryPO.FieldByName('ProductLineID').AsInteger;
  FJobID := qryPO.FieldByName('JobID').AsInteger;
  ModalResult := mrOk;
end;

end.
