unit ufrmSSProductChoices;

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
  System.UITypes;

type
  TfrmSSProductChoices = class(TForm)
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
    Label3: TLabel;
    edtMaterialType: TcxDBTextEdit;
    Label4: TLabel;
    edtPatternType: TcxDBTextEdit;
    Label5: TLabel;
    edtBookMatch: TcxDBTextEdit;
    Label6: TLabel;
    edtDimension: TcxDBTextEdit;
    grdSizes: TcxGrid;
    tvSizes: TcxGridDBTableView;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesThickness: TcxGridDBColumn;
    lvSizes: TcxGridLevel;
    qryFinishes: TFDQuery;
    qryFinishTypes: TFDQuery;
    dsFinishes: TDataSource;
    dsFinishTypes: TDataSource;
    tvProductFinishes: TcxGridDBTableView;
    lvProductFinishes: TcxGridLevel;
    grdProductFinishes: TcxGrid;
    tvProductFinishesFinishID: TcxGridDBColumn;
    tvProductFinishesFinishTypeID: TcxGridDBColumn;
    tvProductFinishesFinishType: TcxGridDBColumn;
    tvProductFinishesFinish: TcxGridDBColumn;
    tvProductFinishesHasFinish: TcxGridDBColumn;
    datProductFinishesFinishID: TFDAutoIncField;
    datProductFinishesFinishTypeID: TFDAutoIncField;
    datProductFinishesFinishType: TStringField;
    datProductFinishesFinish: TStringField;
    datProductFinishesHasFinish: TBooleanField;
    cmdSaveProductFinishes: TFDCommand;
    qrySizeExists: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datSizesNewRecord(DataSet: TDataSet);
    procedure datSizesBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    FProductID: integer;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure SaveProductFinishes;
    function SizeAlreadyExists(const aProductID: integer; aLength,
      aWidth: real; aThickness: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSSProductChoices: TfrmSSProductChoices;

implementation

{$R *.dfm}

uses udmSSProducts;

{ TfrmSSProductChoices }

procedure TfrmSSProductChoices.acCancelExecute(Sender: TObject);
begin
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  datProductFinishes.CancelUpdates;
  datSizes.Cancel;
end;

procedure TfrmSSProductChoices.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  SaveProductFinishes;
end;

procedure TfrmSSProductChoices.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datSizes.Active) and (datSizes.State in [dsEdit, dsinsert])) or
    ((datProductFinishes.Active) and
      (datProductFinishes.State in [dsEdit, dsinsert]) or (datProductFinishes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSSProductChoices.datSizesBeforePost(DataSet: TDataSet);
begin
  if SizeAlreadyExists(
    DataSet.FieldByName('ProductID').AsInteger,
      Dataset.FieldByName('Length').AsFloat,
        DataSet.FieldByName('Width').AsFloat,
          DataSet.FieldByName('Thickness').AsString) then
  begin
    MessageDlg('These Dimensions already exist.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Length').IsNull) and
      (DataSet.FieldByName('Width').IsNull) and
       (DataSet.FieldByName('Thickness').IsNull) then
  begin
    MessageDlg('Dimensions cannot be Empty.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSSProductChoices.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmSSProductChoices.FormShow(Sender: TObject);
begin
  GetProduct(FProductID);
  GetSizes(FProductID);
  GetFinishes(FProductID);
end;

procedure TfrmSSProductChoices.GetFinishes(const aProductID: integer);
begin
  datProductFinishes.Close;
  datProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  datProductFinishes.Open();
end;

procedure TfrmSSProductChoices.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
end;

procedure TfrmSSProductChoices.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmSSProductChoices.SaveProductFinishes;
begin
  datProductFinishes.DisableControls;
  datProductFinishes.First;
  while not datProductFinishes.eof do
  begin
    cmdSaveProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    cmdSaveProductFinishes.ParamByName('FinishID').AsInteger := datProductFinishes.FieldByName('FinishID').AsInteger;
    cmdSaveProductFinishes.ParamByName('Checked').AsBoolean := datProductFinishes.FieldByName('HasFinish').AsBoolean;
    cmdSaveProductFinishes.Execute();
    datProductFinishes.Next;
  end;
  datProductFinishes.EnableControls;
  GetFinishes(FProductID)
end;

function TfrmSSProductChoices.SizeAlreadyExists(const aProductID: integer;
  aLength, aWidth: real; aThickness: String): boolean;
begin
  Result := False;
  qrySizeExists.Close;
  qrySizeExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySizeExists.ParamByName('Length').AsFloat := aLength;
  qrySizeExists.ParamByName('Width').AsFloat := aWidth;
  qrySizeExists.ParamByName('Thickness').AsString := aThickness;
  qrySizeExists.Open();
  Result :=
    (qrySizeExists.RecordCount > 0) and
      (qrySizeExists.FieldByName('AlreadyExists').AsInteger > 0);
  begin

  end;
  qrySizeExists.Close;
end;

end.
