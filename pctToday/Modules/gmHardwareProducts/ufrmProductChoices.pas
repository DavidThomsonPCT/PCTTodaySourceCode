unit ufrmProductChoices;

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
  System.UITypes, cxDBLookupComboBox;

type
  TfrmProductChoices = class(TForm)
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
    datProductChoices: TFDQuery;
    dsProduct: TDataSource;
    dsProductChoices: TDataSource;
    Label2: TLabel;
    edtProductName: TcxDBTextEdit;
    Label1: TLabel;
    edtVendor: TcxDBTextEdit;
    grdChoices: TcxGrid;
    tvChoices: TcxGridDBTableView;
    tvChoicesHardwareSizeID: TcxGridDBColumn;
    tvChoicesProductID: TcxGridDBColumn;
    tvChoicesCenterToCenter: TcxGridDBColumn;
    tvChoicesOverall: TcxGridDBColumn;
    tvChoicesHardwareType: TcxGridDBColumn;
    lvChoices: TcxGridLevel;
    cmdSaveProductFinishes: TFDCommand;
    qrySizeExists: TFDQuery;
    datProductFinishes: TFDQuery;
    dsProductFinishes: TDataSource;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    grdProductFinishes: TcxGrid;
    tvProductFinishes: TcxGridDBTableView;
    tvProductFinishesFinishID: TcxGridDBColumn;
    tvProductFinishesFinish: TcxGridDBColumn;
    tvProductFinishesHasFinish: TcxGridDBColumn;
    lvProductFinishes: TcxGridLevel;
    datProductFinishesFinishID: TFDAutoIncField;
    datProductFinishesFinish: TStringField;
    datProductFinishesHasFinish: TBooleanField;
    datProductChoicesID: TFDAutoIncField;
    datProductChoicesProductID: TIntegerField;
    qryHardwareTypes: TFDQuery;
    dsHardwareTypes: TDataSource;
    datProductChoicesHardwareTypeID: TIntegerField;
    datProductChoicesCenterToCenter: TFloatField;
    datProductChoicesOverall: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datProductChoicesNewRecord(DataSet: TDataSet);
  private
    FUserID: String;
    FProductID: integer;
    procedure GetProduct(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure GetChoices(const aProductID: integer);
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
  frmProductChoices: TfrmProductChoices;

implementation

{$R *.dfm}

uses udmHardwareProducts;

{ TfrmProductChoices }

procedure TfrmProductChoices.acCancelExecute(Sender: TObject);
begin
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  datProductFinishes.CancelUpdates;
  datProductChoices.Cancel;
end;

procedure TfrmProductChoices.acSaveExecute(Sender: TObject);
begin
  if datProductChoices.State in [dsEdit, dsInsert] then datProductChoices.Post;
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  SaveProductFinishes;
end;

procedure TfrmProductChoices.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datProductChoices.Active) and (datProductChoices.State in [dsEdit, dsinsert])) or
    ((datProductFinishes.Active) and
      (datProductFinishes.State in [dsEdit, dsinsert]) or (datProductFinishes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductChoices.datProductChoicesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductChoices.FormShow(Sender: TObject);
begin
  qryHardwareTypes.Close;
  qryHardwareTypes.Open();

  GetProduct(FProductID);
  GetChoices(FProductID);
  GetFinishes(FProductID);
end;

procedure TfrmProductChoices.GetChoices(const aProductID: integer);
begin
  datProductChoices.Close;
  datProductChoices.ParamByName('ProductID').AsInteger := aProductID;
  datProductChoices.Open();
end;

procedure TfrmProductChoices.GetFinishes(const aProductID: integer);
begin
  datProductFinishes.Close;
  datProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  datProductFinishes.Open();
end;

procedure TfrmProductChoices.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
end;

procedure TfrmProductChoices.SaveProductFinishes;
begin
  datProductFinishes.DisableControls;
  datProductFinishes.First;
  while not datProductFinishes.eof do
  begin
    cmdSaveProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    cmdSaveProductFinishes.ParamByName('HardwareFinishID').AsInteger := datProductFinishes.FieldByName('FinishID').AsInteger;
    cmdSaveProductFinishes.ParamByName('Checked').AsBoolean := datProductFinishes.FieldByName('HasFinish').AsBoolean;
    cmdSaveProductFinishes.Execute();
    datProductFinishes.Next;
  end;
  datProductFinishes.EnableControls;
  GetFinishes(FProductID)
end;

function TfrmProductChoices.SizeAlreadyExists(const aProductID: integer;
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
