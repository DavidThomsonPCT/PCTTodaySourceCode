unit ufrmWDProductChoices;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCheckBox,
  System.UITypes, cxDBLookupComboBox, cxDropDownEdit;

type
  TfrmWDProductChoices = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryProduct: TFDQuery;
    datProductFinishes: TFDQuery;
    datSizes: TFDQuery;
    dsProduct: TDataSource;
    dsProductFinishes: TDataSource;
    dsSizes: TDataSource;
    Label2: TLabel;
    edtProductName: TcxDBTextEdit;
    Label1: TLabel;
    edtVendor: TcxDBTextEdit;
    grdSizes: TcxGrid;
    tvSizes: TcxGridDBTableView;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesThickness: TcxGridDBColumn;
    lvSizes: TcxGridLevel;
    tvProductFinishes: TcxGridDBTableView;
    lvProductFinishes: TcxGridLevel;
    grdProductFinishes: TcxGrid;
    tvProductFinishesFinishAttributeID: TcxGridDBColumn;
    tvProductFinishesFinish: TcxGridDBColumn;
    tvProductFinishesHasFinish: TcxGridDBColumn;
    datProductFinishesFinish: TStringField;
    datProductFinishesHasFinish: TBooleanField;
    cmdSaveProductFinishes: TFDCommand;
    qrySizeExists: TFDQuery;
    datProductFinishesFinishAttributeID: TFDAutoIncField;
    tvSizesMinLength: TcxGridDBColumn;
    tvSizesMaxLength: TcxGridDBColumn;
    tvSizesSizing: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datSizesNewRecord(DataSet: TDataSet);
  private
    FUserID: String;
    FProductID: integer;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure SaveProductFinishes;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWDProductChoices: TfrmWDProductChoices;

implementation

{$R *.dfm}

uses udmWDProducts;

{ TfrmWDProductChoices }

procedure TfrmWDProductChoices.acCancelExecute(Sender: TObject);
begin
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  datProductFinishes.CancelUpdates;

  datSizes.Cancel;
end;

procedure TfrmWDProductChoices.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  SaveProductFinishes;
end;

procedure TfrmWDProductChoices.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datSizes.Active) and (datSizes.State in [dsEdit, dsinsert])) or
    ((datProductFinishes.Active) and
      (datProductFinishes.State in [dsEdit, dsinsert]) or (datProductFinishes.ChangeCount > 0));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWDProductChoices.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmWDProductChoices.FormShow(Sender: TObject);
begin
  GetProduct(FProductID);
  GetSizes(FProductID);
  GetFinishes(FProductID);
end;

procedure TfrmWDProductChoices.GetFinishes(const aProductID: integer);
begin
  datProductFinishes.Close;
  datProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  datProductFinishes.Open();
end;

procedure TfrmWDProductChoices.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
end;

procedure TfrmWDProductChoices.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmWDProductChoices.SaveProductFinishes;
begin
  datProductFinishes.DisableControls;
  datProductFinishes.First;
  while not datProductFinishes.eof do
  begin
    cmdSaveProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    cmdSaveProductFinishes.ParamByName('FinishAttributeID').AsInteger := datProductFinishes.FieldByName('FinishAttributeID').AsInteger;
    cmdSaveProductFinishes.ParamByName('Checked').AsBoolean := datProductFinishes.FieldByName('HasFinish').AsBoolean;
    cmdSaveProductFinishes.Execute();
    datProductFinishes.Next;
  end;
  datProductFinishes.EnableControls;
  GetFinishes(FProductID)
end;

end.
