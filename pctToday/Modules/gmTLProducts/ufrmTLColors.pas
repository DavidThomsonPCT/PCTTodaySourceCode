unit ufrmTLColors;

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
  TfrmTLColors = class(TForm)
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
    datColors: TFDQuery;
    dsColors: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    qryColorTypes: TFDQuery;
    dsColorTypes: TDataSource;
    tvLookupsColorTypeID: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datColorsBeforePost(DataSet: TDataSet);
  private
    FTableName: String;
    function AlreadyExists(const aColor: String; aColorTypeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmTLColors: TfrmTLColors;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLColors.acCancelExecute(Sender: TObject);
begin
  datColors.Cancel;
end;

procedure TfrmTLColors.acSaveExecute(Sender: TObject);
begin
  if datColors.State in [dsEdit, dsInsert] then datColors.Post;
end;

procedure TfrmTLColors.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datColors.Active) and (datColors.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

function TfrmTLColors.AlreadyExists(const aColor: String;
  aColorTypeID: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Color').AsString := aColor;
  qryAlreadyExists.ParamByName('ColorTypeID').AsInteger := aColorTypeID;
  qryAlreadyExists.Open();
  Result := qryAlreadyExists.RecordCount = 1;
  qryAlreadyExists.Close;
end;

procedure TfrmTLColors.datColorsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('ColorTypeID').AsInteger) then
  begin
    MessageDlg('This combination already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLColors.FormShow(Sender: TObject);
begin
  qryColorTypes.Close;
  qryColorTypes.Open();
  datColors.Close;
  datColors.Open();
end;

end.
