unit ufrmSSVendorFinishes;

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
  TfrmSSVendorFinishes = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlVendorFinishes: TJvCaptionPanel;
    datVendorFinishes: TFDQuery;
    qryVendors: TFDQuery;
    dsVendorFinishes: TDataSource;
    dsVendors: TDataSource;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    ToolButton2: TToolButton;
    acNew: TAction;
    cgFinishes: TcxCheckGroup;
    cbVendorID: TcxDBLookupComboBox;
    qryVendorFinishesList: TFDQuery;
    dsVendorFinishesList: TDataSource;
    updVendorFinishes: TFDCommand;
    cxLabel1: TcxLabel;
    qryVendor: TFDQuery;
    datVendorFinish: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure cbVendorIDPropertiesChange(Sender: TObject);
    procedure cgFinishesPropertiesEditValueChanged(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datVendorFinishesNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
  private
    FLoading : boolean;
    FVendorID : integer;
    procedure LoadFinishes;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
  end;

var
  frmSSVendorFinishes: TfrmSSVendorFinishes;

implementation

{$R *.dfm}

uses udmSSProducts, ufrmSelectVendor;

procedure TfrmSSVendorFinishes.acCancelExecute(Sender: TObject);
begin
  dsVendorFinishes.DataSet.Cancel;
  LoadFinishes;
end;

procedure TfrmSSVendorFinishes.acNewExecute(Sender: TObject);
var
  I, FTag: Integer;
  frmSelectVendor: TfrmSelectVendor;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    FTag := cgFinishes.Properties.Items[i].Tag;
    updVendorFinishes.ParamByName('VendorID').AsInteger := FVendorID;
    updVendorFinishes.ParamByName('FinishID').AsInteger := FTag;
    updVendorFinishes.ParamByName('Checked').AsBoolean := (cgFinishes.States[i] = cbsChecked);
    updVendorFinishes.Execute();
  end;
  dsVendorFinishes.DataSet.Cancel;
  frmSelectVendor := TfrmSelectVendor.Create(Self);
  try
    frmSelectVendor.ShowModal;
  finally
    frmSelectVendor.Release;
  end;
  qryVendors.Close;
  qryVendors.Open();
  dsVendorFinishes.DataSet.Close;
  dsVendorFinishes.DataSet.Open();
  LoadFinishes;
end;

procedure TfrmSSVendorFinishes.acSaveExecute(Sender: TObject);
var
  I, FTag: Integer;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    FTag := cgFinishes.Properties.Items[i].Tag;
    updVendorFinishes.ParamByName('VendorID').AsInteger := FVendorID;
    updVendorFinishes.ParamByName('FinishID').AsInteger := FTag;
    updVendorFinishes.ParamByName('Checked').AsBoolean := (cgFinishes.States[i] = cbsChecked);
    updVendorFinishes.Execute();
  end;
  dsVendorFinishes.DataSet.Cancel;
  LoadFinishes;
end;

procedure TfrmSSVendorFinishes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := dsVendorFinishes.DataSet.Active and (dsVendorFinishes.DataSet.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmSSVendorFinishes.cbVendorIDPropertiesChange(Sender: TObject);
begin
  LoadFinishes;
end;

procedure TfrmSSVendorFinishes.cgFinishesPropertiesEditValueChanged(
  Sender: TObject);
begin
  if not(FLoading) then dsVendorFinishes.DataSet.Edit;
end;

procedure TfrmSSVendorFinishes.datVendorFinishesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
end;

procedure TfrmSSVendorFinishes.FormShow(Sender: TObject);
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
  cgFinishes.Height := 50 +((cgFinishes.Properties.Items.Count - 1) * 21);

  if FVendorID = 0 then
  begin
    qryVendors.Close;
    qryVendors.Open();
    dsVendors.DataSet := qryVendors;
    datVendorFinishes.Close;
    datVendorFinishes.Open();
    dsVendorFinishes.DataSet := datVendorFinishes;
  end
  else
  begin
    qryVendor.Close;
    qryVendor.ParamByName('VendorID').AsInteger := FVendorID;
    qryVendor.Open();
    dsVendors.DataSet := qryVendor;
    datVendorFinish.Close;
    datVendorFinish.ParamByName('VendorID').AsInteger := FVendorID;
    datVendorFinish.Open();
    dsVendorFinishes.DataSet := datVendorFinish;
  end;
end;

procedure TfrmSSVendorFinishes.LoadFinishes;
var
  i: integer;
begin
  FLoading := True;

  qryVendorFinishesList.Close;
  qryVendorFinishesList.ParamByName('Vendor').AsString := cbVendorID.Text;
  qryVendorFinishesList.Open;
  FVendorID := qryVendorFinishesList.FieldByName('VendorID').AsInteger;

  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    cgFinishes.States[i] := cbsUnChecked;
  end;

  qryVendorFinishesList.First;
  while not qryVendorFinishesList.eof do
  begin
    for I := 0 to cgFinishes.Properties.Items.Count - 1 do
    begin
      if cgFinishes.Properties.Items[i].Tag = qryVendorFinishesList.FieldByName('FinishID').AsInteger then
        cgFinishes.States[i] := cbsChecked;
    end;
    qryVendorFinishesList.Next;
  end;
  qryVendorFinishesList.Close;
  FLoading := False;
end;

end.
