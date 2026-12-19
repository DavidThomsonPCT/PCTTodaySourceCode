unit ufrmDoorOrderDaysOut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, Vcl.StdCtrls, System.UITypes;

type
  TfrmDoorOrderDaysOut = class(TForm)
    datDaysOut: TADODataSet;
    dsDaysOut: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    Label1: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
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
  frmDoorOrderDaysOut: TfrmDoorOrderDaysOut;

implementation

{$R *.dfm}

uses udmCalendar;

procedure TfrmDoorOrderDaysOut.acCancelExecute(Sender: TObject);
begin
  datDaysOut.Cancel;
end;

procedure TfrmDoorOrderDaysOut.acSaveExecute(Sender: TObject);
begin
  if datDaysOut.State in [dsEdit, dsInsert] then datDaysOut.Post;
end;

procedure TfrmDoorOrderDaysOut.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDaysOut.Active and (datDaysOut.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDoorOrderDaysOut.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datDaysOut.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDaysOut.Post
    else
      datDaysOut.Cancel;
  end;
end;

procedure TfrmDoorOrderDaysOut.FormShow(Sender: TObject);
begin
  datDaysOut.Close;
  datDaysOut.Open;

  toolBar1.SetFocus;
end;

end.
