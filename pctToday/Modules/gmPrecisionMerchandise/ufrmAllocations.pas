unit ufrmAllocations;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxTextEdit, cxCurrencyEdit, cxLabel, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ActnCtrls,
  cxGridBandedTableView, cxGridDBBandedTableView;

type
  TfrmAllocations = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    Panel1: TPanel;
    lvAllocations: TcxGridLevel;
    grdAllocations: TcxGrid;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtCost: TcxDBCurrencyEdit;
    edtCompleteDate: TcxDBDateEdit;
    edtReceivedDate: TcxDBDateEdit;
    edtCompleteBy: TcxDBTextEdit;
    edtReceivedBy: TcxDBTextEdit;
    datOrder: TFDQuery;
    dsOrder: TDataSource;
    datAllocations: TFDQuery;
    dsAllocations: TDataSource;
    btvAllocations: TcxGridDBBandedTableView;
    btvAllocationsOrderID: TcxGridDBBandedColumn;
    btvAllocationsSKUID: TcxGridDBBandedColumn;
    btvAllocationsProduct: TcxGridDBBandedColumn;
    btvAllocationsSize: TcxGridDBBandedColumn;
    btvAllocationsColor: TcxGridDBBandedColumn;
    btvAllocationsAccounting: TcxGridDBBandedColumn;
    btvAllocationsHR: TcxGridDBBandedColumn;
    btvAllocationsOrderedQty: TcxGridDBBandedColumn;
    datAllocationsOrderID: TIntegerField;
    datAllocationsSKUID: TIntegerField;
    datAllocationsProduct: TStringField;
    datAllocationsSize: TStringField;
    datAllocationsColor: TStringField;
    datAllocationsOrderedQty: TIntegerField;
    datAllocationsAccounting: TIntegerField;
    datAllocationsHR: TIntegerField;
    updAllocations: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btvAllocationsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtCompleteDateExit(Sender: TObject);
    procedure edtReceivedDateExit(Sender: TObject);
    procedure datOrderBeforePost(DataSet: TDataSet);
  private
    FOrderID: integer;
    FUserID: string;
    procedure SaveAllocations;
    { Private declarations }
  public
    { Public declarations }
    property OrderID: integer read FOrderID write FOrderID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmAllocations: TfrmAllocations;

implementation

{$R *.dfm}

uses udmPrecisionMerchandise;

procedure TfrmAllocations.acCancelExecute(Sender: TObject);
begin
  datOrder.Cancel;
  datAllocations.Cancel;
  datAllocations.CancelUpdates;
end;

procedure TfrmAllocations.acSaveExecute(Sender: TObject);
begin
  if datOrder.State in dsEditModes then datOrder.Post;
  SaveAllocations;
end;

procedure TfrmAllocations.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOrder.Active and (datOrder.State in dsEditModes)) or
      (datAllocations.Active and ((datAllocations.State in dsEditModes) or (datAllocations.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAllocations.btvAllocationsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = btvAllocationsAccounting) or (AItem = btvAllocationsHR) then AAllow := True;
end;

procedure TfrmAllocations.datOrderBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CompleteBy').IsNull then DataSet.FieldByName('CompleteBy').AsString := FUserID;
  if DataSet.FieldByName('ReceivedBy').IsNull then DataSet.FieldByName('ReceivedBy').AsString := FUserID;
end;

procedure TfrmAllocations.edtCompleteDateExit(Sender: TObject);
begin
  if datOrder.State in dsEditModes then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datOrder.FieldByName('CompleteBy').Clear
    else
      datOrder.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmAllocations.edtReceivedDateExit(Sender: TObject);
begin
  if datOrder.State in dsEditModes then
  begin
    if Length(edtReceivedDate.Text) = 0 then
      datOrder.FieldByName('ReceivedBy').Clear
    else
      datOrder.FieldByName('ReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmAllocations.FormShow(Sender: TObject);
begin
  datOrder.Close;
  datOrder.ParamByName('OrderID').AsInteger := FOrderID;
  datOrder.Open();

  datAllocations.Close;
  datAllocations.ParamByName('OrderID').AsInteger := FOrderID;
  datAllocations.Open();

  ActionToolBar1.SetFocus;
end;

procedure TfrmAllocations.SaveAllocations;
begin
  Screen.Cursor := crSQLWait;
  if datAllocations.State in dsEditModes then datAllocations.Post;
  datAllocations.DisableControls;
  datAllocations.First;
  while not datAllocations.eof do
  begin
    if datAllocations.FieldByName('Accounting').AsInteger <> 0 then
    begin
      updAllocations.ParamByName('SKUID').AsInteger := datAllocations.FieldByName('SKUID').AsInteger;
      updAllocations.ParamByName('LocationID').AsInteger := 1;
      updAllocations.ParamByName('Qty').AsInteger := datAllocations.FieldByName('Accounting').AsInteger;
      updAllocations.Execute();
    end;
    if datAllocations.FieldByName('HR').AsInteger <> 0 then
    begin
      updAllocations.ParamByName('SKUID').AsInteger := datAllocations.FieldByName('SKUID').AsInteger;
      updAllocations.ParamByName('LocationID').AsInteger := 2;
      updAllocations.ParamByName('Qty').AsInteger := datAllocations.FieldByName('HR').AsInteger;
      updAllocations.Execute();
    end;

    datAllocations.Next;
  end;
  datAllocations.First;
  datAllocations.EnableControls;
  datAllocations.Close;
  datAllocations.ParamByName('OrderID').AsInteger := FOrderID;
  datAllocations.Open();
  Screen.Cursor := crDefault;
end;

end.
