unit ufrmSSEdges;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxCalendar;

type
  TfrmSSEdges = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datEdges: TFDQuery;
    dsEdges: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    tvLookupsPriceGroupID: TcxGridDBColumn;
    tvLookupsCost: TcxGridDBColumn;
    tvLookupsLoggedBy: TcxGridDBColumn;
    tvLookupsLoggedDate: TcxGridDBColumn;
    qryPriceGroup: TFDQuery;
    dsPriceGroup: TDataSource;
    tvLookupsPDSCost: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datEdgesNewRecord(DataSet: TDataSet);
    procedure tvLookupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSSEdges: TfrmSSEdges;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSEdges.acCancelExecute(Sender: TObject);
begin
  datEdges.Cancel;
end;

procedure TfrmSSEdges.acSaveExecute(Sender: TObject);
begin
  if datEdges.State in [dsEdit, dsInsert] then datEdges.Post;
end;

procedure TfrmSSEdges.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datEdges.Active) and (datEdges.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmSSEdges.datEdgesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmSSEdges.FormShow(Sender: TObject);
begin
  qryPriceGroup.Close;
  qryPriceGroup.Open();

  datEdges.Close;
  datEdges.Open();
end;

procedure TfrmSSEdges.tvLookupsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvLookupsLoggedBy) or (AItem = tvLookupsLoggedDate) then AAllow := False;
end;

end.
