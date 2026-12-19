unit ufrmCrewsDEF;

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
  TfrmCrewsDEF = class(TForm)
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
    tvCrews: TcxGridDBTableView;
    lvCrews: TcxGridLevel;
    grdCrews: TcxGrid;
    datCrews: TFDQuery;
    dsCrews: TDataSource;
    qryInstallers: TFDQuery;
    dsInstallers: TDataSource;
    tvCrewsID: TcxGridDBColumn;
    tvCrewsDescription: TcxGridDBColumn;
    tvCrewsLeadBadgeNumber: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCrewsDEF: TfrmCrewsDEF;

implementation

{$R *.dfm}

uses udmInstallCrewsEmployees;

procedure TfrmCrewsDEF.acCancelExecute(Sender: TObject);
begin
  datCrews.Cancel;
end;

procedure TfrmCrewsDEF.acSaveExecute(Sender: TObject);
begin
  if datCrews.State in [dsEdit, dsInsert] then datCrews.Post;
end;

procedure TfrmCrewsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datCrews.Active) and (datCrews.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmCrewsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCrews.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCrews.Post
    else
      datCrews.Cancel;
  end;
end;

procedure TfrmCrewsDEF.FormShow(Sender: TObject);
begin
  qryInstallers.Close;
  qryInstallers.Open();

  datCrews.Close;
  datCrews.Open();
end;

end.


