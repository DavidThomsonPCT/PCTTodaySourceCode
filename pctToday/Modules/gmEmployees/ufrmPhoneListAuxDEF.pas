unit ufrmPhoneListAuxDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.UITypes;

type
  TfrmPhoneListAuxDEF = class(TForm)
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
    datAux: TFDQuery;
    dsAux: TDataSource;
    tvAux: TcxGridDBTableView;
    lvAux: TcxGridLevel;
    grdAux: TcxGrid;
    tvAuxID: TcxGridDBColumn;
    tvAuxDescription: TcxGridDBColumn;
    tvAuxExtension: TcxGridDBColumn;
    tvAuxPhone: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPhoneListAuxDEF: TfrmPhoneListAuxDEF;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmPhoneListAuxDEF.acCancelExecute(Sender: TObject);
begin
  datAux.Cancel;
end;

procedure TfrmPhoneListAuxDEF.acSaveExecute(Sender: TObject);
begin
  if datAux.State in [dsEdit, dsinsert] then datAux.Post;
end;

procedure TfrmPhoneListAuxDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datAux.Active and (datAux.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPhoneListAuxDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datAux.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datAux.Post
    else
      datAux.Cancel;
  end;
end;

procedure TfrmPhoneListAuxDEF.FormShow(Sender: TObject);
begin
  datAux.Close;
  datAux.Open();
end;

end.
