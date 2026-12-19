unit ufrmPaymentInfoActionsDEF;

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
  TfrmPaymentInfoActionsDEF = class(TForm)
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
    dat: TFDQuery;
    ds: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPaymentInfoActionsDEF: TfrmPaymentInfoActionsDEF;

implementation

{$R *.dfm}

uses udmBuilderBillingProfiles;

procedure TfrmPaymentInfoActionsDEF.acCancelExecute(Sender: TObject);
begin
  dat.Cancel;
end;

procedure TfrmPaymentInfoActionsDEF.acSaveExecute(Sender: TObject);
begin
  if dat.State in [dsEdit, dsInsert] then dat.Post;
end;

procedure TfrmPaymentInfoActionsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((dat.Active) and (dat.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmPaymentInfoActionsDEF.FormShow(Sender: TObject);
begin
  dat.Close;
  dat.Open();
end;

end.


