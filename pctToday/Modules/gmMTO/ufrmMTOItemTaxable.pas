unit ufrmMTOItemTaxable;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxCurrencyEdit, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Datasnap.DBClient, Datasnap.Provider,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, cxDataUtils,
  dxScrollbarAnnotations, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmMTOItemTaxable = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    dsMTOItems: TDataSource;
    tvID: TcxGridDBColumn;
    tvMTO_ID: TcxGridDBColumn;
    tvPartNum: TcxGridDBColumn;
    tvPartDescription: TcxGridDBColumn;
    tvQty: TcxGridDBColumn;
    tvPOPrice: TcxGridDBColumn;
    tvSalesTax: TcxGridDBColumn;
    alTax: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tbMeeting: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    tvTaxable: TcxGridDBColumn;
    tvPreOrderedQty: TcxGridDBColumn;
    tvTaxRate: TcxGridDBColumn;
    datMTOItems: TFDQuery;
    datMTOItemsID: TFMTBCDField;
    datMTOItemsMTO_ID: TWideStringField;
    datMTOItemsPartNum: TWideStringField;
    datMTOItemsPartDescription: TWideStringField;
    datMTOItemsQty: TFloatField;
    datMTOItemsPOPrice: TCurrencyField;
    datMTOItemsTaxable: TBooleanField;
    datMTOItemsTaxRate: TFloatField;
    datMTOItemsItemSourceID: TStringField;
    datMTOItemsPreOrderedQty: TFloatField;
    datMTOItemsSalesTaxCalc: TFloatField;
    procedure alTaxUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datMTOItemsCalcFields(DataSet: TDataSet);
  private
    FMTOID: integer;
    { Private declarations }
  public
    { Public declarations }
    FIsPreOrder: Boolean;
    property MTOID: integer read FMTOID write FMTOID;
    property IsPreOrder: Boolean read FIsPreOrder write FIsPreOrder;
  end;

var
  frmMTOItemTaxable: TfrmMTOItemTaxable;

implementation

{$R *.dfm}

uses udmMTO;

procedure TfrmMTOItemTaxable.acCancelExecute(Sender: TObject);
begin
  if datMTOItems.State in [dsEdit, dsInsert] then datMTOItems.Post;
  if datMTOItems.ChangeCount > 0 then datMTOItems.CancelUpdates;
end;

procedure TfrmMTOItemTaxable.acSaveExecute(Sender: TObject);
begin
  if datMTOItems.State in [dsEdit, dsInsert] then datMTOItems.Post;
  if datMTOItems.ChangeCount > 0 then datMTOItems.ApplyUpdates(0);
end;

procedure TfrmMTOItemTaxable.alTaxUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMTOItems.Active and
      ((datMTOItems.ChangeCount > 0) or (datMTOItems.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMTOItemTaxable.datMTOItemsCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Taxable').AsBoolean then
    DataSet.FieldByName('SalesTaxCalc').AsCurrency :=
      DataSet.FieldByName('POPrice').AsCurrency *
        DataSet.FieldByName('Qty').AsInteger *
          DataSet.FieldByName('TaxRate').AsFloat;
end;

procedure TfrmMTOItemTaxable.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMTOItems.State in [dsEdit, dsInsert] then datMTOItems.Post;
  if (datMTOItems.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datMTOItems.ChangeCount > 0) then datMTOItems.ApplyUpdates(0);
    end
    else
    begin
      datMTOItems.CancelUpdates;
    end;
  end;
end;

procedure TfrmMTOItemTaxable.FormShow(Sender: TObject);
begin
  datMTOItems.Close;
  datMTOItems.ParamByName('MTOID').Value := FMTOID;
  datMTOItems.Open;

  if FIsPreOrder then
    datMTOItems.Filter := 'ItemSourceID = '+QuotedStr('Y')
  else
    datMTOItems.Filter := '(ItemSourceID <> '+QuotedStr('Y')+') or (ItemSourceID = NULL)';

  datMTOItems.Filtered := True;

  tvQty.Visible := not(FIsPreOrder);
  tvPreOrderedQty.Visible := FIsPreOrder;

  grd.Enabled := datMTOItems.RecordCount > 0;
end;

end.
