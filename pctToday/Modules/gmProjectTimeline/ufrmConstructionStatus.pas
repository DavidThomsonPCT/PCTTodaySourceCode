unit ufrmConstructionStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmConstructionStatus = class(TForm)
    datStatus: TFDQuery;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    dsStatus: TDataSource;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConstructionStatus: TfrmConstructionStatus;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmConstructionStatus.acCancelExecute(Sender: TObject);
begin
  datStatus.Cancel;
end;

procedure TfrmConstructionStatus.acNewExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  datStatus.Insert;
end;

procedure TfrmConstructionStatus.acSaveExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
end;

procedure TfrmConstructionStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStatus.Active and (datStatus.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmConstructionStatus.FormShow(Sender: TObject);
begin
  datStatus.Close;
  datStatus.Open();
end;

end.
