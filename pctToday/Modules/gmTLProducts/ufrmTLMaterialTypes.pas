unit ufrmTLMaterialTypes;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmTLMaterialTypes = class(TForm)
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
    datMaterialTypes: TFDQuery;
    dsMaterialTypes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    tvLookupsMFGProcessID: TcxGridDBColumn;
    qryMFGProcess: TFDQuery;
    dsMFGProcess: TDataSource;
    qryPriceTypes: TFDQuery;
    dsPriceTypes: TDataSource;
    tvLookupsPriceTypeID: TcxGridDBColumn;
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
  frmTLMaterialTypes: TfrmTLMaterialTypes;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLMaterialTypes.acCancelExecute(Sender: TObject);
begin
  datMaterialTypes.Cancel;
end;

procedure TfrmTLMaterialTypes.acSaveExecute(Sender: TObject);
begin
  if datMaterialTypes.State in [dsEdit, dsInsert] then datMaterialTypes.Post;
end;

procedure TfrmTLMaterialTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMaterialTypes.Active) and (datMaterialTypes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmTLMaterialTypes.FormShow(Sender: TObject);
begin
  qryMFGProcess.Close;
  qryMFGProcess.Open();

  qryPriceTypes.Close;
  qryPriceTypes.Open();

  datMaterialTypes.Close;
  datMaterialTypes.Open();
end;

end.
