unit ufrmTLShapes;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, System.StrUtils,
  System.UITypes, dxUIAClasses;

type
  TfrmTLShapes = class(TForm)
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
    datShapes: TFDQuery;
    dsShapes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datShapesBeforePost(DataSet: TDataSet);
  private
    FTableName: String;
    function AlreadyExists(const aShape: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmTLShapes: TfrmTLShapes;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLShapes.acCancelExecute(Sender: TObject);
begin
  datShapes.Cancel;
end;

procedure TfrmTLShapes.acSaveExecute(Sender: TObject);
begin
  if datShapes.State in [dsEdit, dsInsert] then datShapes.Post;
end;

procedure TfrmTLShapes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datShapes.Active) and (datShapes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

function TfrmTLShapes.AlreadyExists(const aShape: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Shape').AsString := aShape;
  qryAlreadyExists.Open();
  Result := qryAlreadyExists.RecordCount = 1;
  qryAlreadyExists.Close;
end;

procedure TfrmTLShapes.datShapesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Finish already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if ContainsText(DataSet.FieldByName('Description').AsString,'Mosaic') then
  begin
    MessageDlg('Mosaic is not Shape.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLShapes.FormShow(Sender: TObject);
begin
  datShapes.Close;
  datShapes.Open();
end;

end.
