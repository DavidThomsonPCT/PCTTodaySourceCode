unit ufrmTLFinishes;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, System.UITypes,
  dxUIAClasses;

type
  TfrmTLFinishes = class(TForm)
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
    datFinishes: TFDQuery;
    dsFinishes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datFinishesBeforePost(DataSet: TDataSet);
  private
    FTableName: String;
    function AlreadyExists(const aFinish: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmTLFinishes: TfrmTLFinishes;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLFinishes.acCancelExecute(Sender: TObject);
begin
  datFinishes.Cancel;
end;

procedure TfrmTLFinishes.acSaveExecute(Sender: TObject);
begin
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
end;

procedure TfrmTLFinishes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datFinishes.Active) and (datFinishes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

function TfrmTLFinishes.AlreadyExists(const aFinish: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Finish').AsString := aFinish;
  qryAlreadyExists.Open();
  Result := qryAlreadyExists.RecordCount = 1;
  qryAlreadyExists.Close;
end;

procedure TfrmTLFinishes.datFinishesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Finish already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLFinishes.FormShow(Sender: TObject);
begin
  datFinishes.Close;
  datFinishes.Open();
end;

end.
