unit ufrmSSMaterialTypes;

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
  TfrmSSMaterialTypes = class(TForm)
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
    tvLookupsDimensionID: TcxGridDBColumn;
    qryDimensions: TFDQuery;
    dsDimensions: TDataSource;
    qryPriceTypes: TFDQuery;
    dsPriceTypes: TDataSource;
    tvLookupsPriceTypeID: TcxGridDBColumn;
    qryBookMatch: TFDQuery;
    dsBookMatch: TDataSource;
    tvLookupsBookMatchID: TcxGridDBColumn;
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
  frmSSMaterialTypes: TfrmSSMaterialTypes;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSMaterialTypes.acCancelExecute(Sender: TObject);
begin
  datMaterialTypes.Cancel;
end;

procedure TfrmSSMaterialTypes.acSaveExecute(Sender: TObject);
begin
  if datMaterialTypes.State in [dsEdit, dsInsert] then datMaterialTypes.Post;
end;

procedure TfrmSSMaterialTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datMaterialTypes.Active) and (datMaterialTypes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmSSMaterialTypes.FormShow(Sender: TObject);
begin
  qryMFGProcess.Close;
  qryMFGProcess.Open();

  qryDimensions.Close;
  qryDimensions.Open();

  qryPriceTypes.Close;
  qryPriceTypes.Open();

  qryBookMatch.Close;
  qryBookMatch.Open();

  datMaterialTypes.Close;
  datMaterialTypes.Open();
end;

end.
