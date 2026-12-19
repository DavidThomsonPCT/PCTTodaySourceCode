unit ufrmSSPatternTypes;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox;

type
  TfrmSSPatternTypes = class(TForm)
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
    datPatternTypes: TFDQuery;
    dsPatternTypes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    tvLookupsWasteFactor: TcxGridDBColumn;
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
  frmSSPatternTypes: TfrmSSPatternTypes;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSPatternTypes.acCancelExecute(Sender: TObject);
begin
  datPatternTypes.Cancel;
end;

procedure TfrmSSPatternTypes.acSaveExecute(Sender: TObject);
begin
  if datPatternTypes.State in [dsEdit, dsInsert] then datPatternTypes.Post;
end;

procedure TfrmSSPatternTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datPatternTypes.Active) and (datPatternTypes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmSSPatternTypes.FormShow(Sender: TObject);
begin
  datPatternTypes.Close;
  datPatternTypes.Open();
end;

end.
