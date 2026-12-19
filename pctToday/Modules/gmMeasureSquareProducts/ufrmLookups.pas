unit ufrmLookups;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit;

type
  TfrmLookups = class(TForm)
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
    datLookup: TFDQuery;
    dsLookup: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FTableName: String;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmLookups: TfrmLookups;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmLookups.acCancelExecute(Sender: TObject);
begin
  datLookup.Cancel;
end;

procedure TfrmLookups.acSaveExecute(Sender: TObject);
begin
  if datLookup.State in [dsEdit, dsInsert] then datLookup.Post;
end;

procedure TfrmLookups.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datLookup.Active) and (datLookup.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmLookups.FormShow(Sender: TObject);
var
  SQL: String;
begin
  datLookup.Close;
  SQL := datLookup.SQL.Text;
  SQL := StringReplace(SQL,'<table>',FTableName,[]);
  datLookup.SQL.Text := SQL;
  datLookup.Open();

  tvLookups.NewItemRow.InfoText :=
    'Click here to add a new '+ StringReplace(FTableName,'MeasureSquare','',[]);

  self.Caption := StringReplace(FTableName,'MeasureSquare','',[])+' Data Entry';
end;

end.
