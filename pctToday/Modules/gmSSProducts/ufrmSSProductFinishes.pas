unit ufrmSSProductFinishes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxGroupBox, cxCheckGroup, Vcl.Grids,
  Vcl.DBGrids, cxEditRepositoryItems, cxClasses, Vcl.StdCtrls, cxCheckBox,
  cxLabel, JvExControls, JvLabel, JvDBControls;

type
  TfrmSSProductFinishes = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlProductFinishes: TJvCaptionPanel;
    datProductFinishes: TFDQuery;
    qryProducts: TFDQuery;
    dsProductFinishes: TDataSource;
    dsProducts: TDataSource;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    ToolButton2: TToolButton;
    acNew: TAction;
    cgFinishes: TcxCheckGroup;
    cbProductID: TcxDBLookupComboBox;
    qryProductFinishesList: TFDQuery;
    dsProductFinishesList: TDataSource;
    updProductFinishes: TFDCommand;
    cxLabel1: TcxLabel;
    qryProduct: TFDQuery;
    datProductFinish: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure cbProductIDPropertiesChange(Sender: TObject);
    procedure cgFinishesPropertiesEditValueChanged(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datProductFinishesNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
  private
    FLoading : boolean;
    FProductID : integer;
    procedure LoadFinishes;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
  end;

var
  frmSSProductFinishes: TfrmSSProductFinishes;

implementation

{$R *.dfm}

uses udmSSProducts, ufrmSelectProduct;

procedure TfrmSSProductFinishes.acCancelExecute(Sender: TObject);
begin
  dsProductFinishes.DataSet.Cancel;
  LoadFinishes;
end;

procedure TfrmSSProductFinishes.acNewExecute(Sender: TObject);
var
  I, FTag: Integer;
  frmSelectProduct: TfrmSelectProduct;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    FTag := cgFinishes.Properties.Items[i].Tag;
    updProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    updProductFinishes.ParamByName('FinishID').AsInteger := FTag;
    updProductFinishes.ParamByName('Checked').AsBoolean := (cgFinishes.States[i] = cbsChecked);
    updProductFinishes.Execute();
  end;
  dsProductFinishes.DataSet.Cancel;
  frmSelectProduct := TfrmSelectProduct.Create(Self);
  try
    frmSelectProduct.ShowModal;
  finally
    frmSelectProduct.Release;
  end;
  qryProducts.Close;
  qryProducts.Open();
  dsProductFinishes.DataSet.Close;
  dsProductFinishes.DataSet.Open();
  LoadFinishes;
end;

procedure TfrmSSProductFinishes.acSaveExecute(Sender: TObject);
var
  I, FTag: Integer;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    FTag := cgFinishes.Properties.Items[i].Tag;
    updProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    updProductFinishes.ParamByName('FinishID').AsInteger := FTag;
    updProductFinishes.ParamByName('Checked').AsBoolean := (cgFinishes.States[i] = cbsChecked);
    updProductFinishes.Execute();
  end;
  dsProductFinishes.DataSet.Cancel;
  LoadFinishes;
end;

procedure TfrmSSProductFinishes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := dsProductFinishes.DataSet.Active and (dsProductFinishes.DataSet.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmSSProductFinishes.cbProductIDPropertiesChange(Sender: TObject);
begin
  LoadFinishes;
end;

procedure TfrmSSProductFinishes.cgFinishesPropertiesEditValueChanged(
  Sender: TObject);
begin
  if not(FLoading) then dsProductFinishes.DataSet.Edit;
end;

procedure TfrmSSProductFinishes.datProductFinishesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmSSProductFinishes.FormShow(Sender: TObject);
begin
  qryFinishes.Close;
  qryFinishes.Open();
  cgFinishes.Properties.Items.Clear;
  qryFinishes.First;
  while not qryFinishes.eof do
  begin
    with cgFinishes.Properties.Items.Add do
    begin
      Tag := qryFinishes.FieldByName('ID').AsInteger;
      Caption :=  qryFinishes.FieldByName('Description').AsString;
    end;
    qryFinishes.Next;
  end;

  if FProductID = 0 then
  begin
    qryProducts.Close;
    qryProducts.Open();
    dsProducts.DataSet := qryProducts;
    datProductFinishes.Close;
    datProductFinishes.Open();
    dsProductFinishes.DataSet := datProductFinishes;
  end
  else
  begin
    qryProduct.Close;
    qryProduct.ParamByName('ProductID').AsInteger := FProductID;
    qryProduct.Open();
    dsProducts.DataSet := qryProduct;
    datProductFinish.Close;
    datProductFinish.ParamByName('ProductID').AsInteger := FProductID;
    datProductFinish.Open();
    dsProductFinishes.DataSet := datProductFinish;
  end;
end;

procedure TfrmSSProductFinishes.LoadFinishes;
var
  i: integer;
begin
  FLoading := True;

  qryProductFinishesList.Close;
  qryProductFinishesList.ParamByName('Product').AsString := cbProductID.Text;
  qryProductFinishesList.Open;
  FProductID := qryProductFinishesList.FieldByName('ProductID').AsInteger;

  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    cgFinishes.States[i] := cbsUnChecked;
  end;

  qryProductFinishesList.First;
  while not qryProductFinishesList.eof do
  begin
    for I := 0 to cgFinishes.Properties.Items.Count - 1 do
    begin
      if cgFinishes.Properties.Items[i].Tag = qryProductFinishesList.FieldByName('FinishID').AsInteger then
        cgFinishes.States[i] := cbsChecked;
    end;
    qryProductFinishesList.Next;
  end;
  qryProductFinishesList.Close;
  FLoading := False;
end;

end.
