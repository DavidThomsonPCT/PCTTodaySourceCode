unit ufrmProjectTypes;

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
  TfrmProjectTypes = class(TForm)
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
    datProjectTypes: TFDQuery;
    dsProjectTypes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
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
  frmProjectTypes: TfrmProjectTypes;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmProjectTypes.acCancelExecute(Sender: TObject);
begin
  datProjectTypes.Cancel;
end;

procedure TfrmProjectTypes.acSaveExecute(Sender: TObject);
begin
  if datProjectTypes.State in [dsEdit, dsInsert] then datProjectTypes.Post;
end;

procedure TfrmProjectTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datProjectTypes.Active) and (datProjectTypes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmProjectTypes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProjectTypes.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProjectTypes.Post
    else
      datProjectTypes.Cancel;
  end;
end;

procedure TfrmProjectTypes.FormShow(Sender: TObject);
begin
  datProjectTypes.Close;
  datProjectTypes.Open();
end;

end.
