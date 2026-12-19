unit ufrmMaterialType;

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
  TfrmMaterialType = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datMaterialType: TFDQuery;
    dsMaterialType: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    qrySquareType: TFDQuery;
    dsSquareType: TDataSource;
    tvLookupsMeasureSquareTypeID: TcxGridDBColumn;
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
  frmMaterialType: TfrmMaterialType;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmMaterialType.acCancelExecute(Sender: TObject);
begin
  datMaterialType.Cancel;
end;

procedure TfrmMaterialType.acSaveExecute(Sender: TObject);
begin
  if datMaterialType.State in [dsEdit, dsInsert] then datMaterialType.Post;
end;

procedure TfrmMaterialType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMaterialType.Active) and (datMaterialType.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmMaterialType.FormShow(Sender: TObject);
begin
  qrySquareType.Close;
  qrySquareType.Open();

  datMaterialType.Close;
  datMaterialType.Open();

  tvLookups.NewItemRow.InfoText :=
    'Click here to add a new '+ StringReplace(FTableName,'MeasureSquare','',[]);

  self.Caption := StringReplace(FTableName,'MeasureSquare','',[])+' Data Entry';
end;

end.
