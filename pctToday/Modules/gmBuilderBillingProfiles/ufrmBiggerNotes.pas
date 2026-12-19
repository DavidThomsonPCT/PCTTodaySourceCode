unit ufrmBiggerNotes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, udmBuilderBillingProfiles,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMemo, cxDBEdit,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions,
  Vcl.ActnList, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, System.UITypes;

type
  TfrmBiggerNotes = class(TForm)
    mNotes: TcxDBMemo;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datNotes: TFDQuery;
    dsNotes: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    FUserID: String;
    FID: integer;
    FColumnName: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
    property ColumnName: String read FColumnName write FColumnName;
  end;

var
  frmBiggerNotes: TfrmBiggerNotes;

implementation

{$R *.dfm}

procedure TfrmBiggerNotes.acCancelExecute(Sender: TObject);
begin
  datNotes.Cancel;
end;

procedure TfrmBiggerNotes.acSaveExecute(Sender: TObject);
begin
  if datNotes.State in [dsEdit, dsInsert] then datNotes.Post;
end;

procedure TfrmBiggerNotes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datNotes.Active and (datNotes.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBiggerNotes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datNotes.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datNotes.Post
    else
      datNotes.Cancel;
  end;
end;

procedure TfrmBiggerNotes.FormShow(Sender: TObject);
begin
  mNotes.DataBinding.DataField := FColumnName;
  Self.Caption := FColumnName+' Notes';

  datNotes.Close;
  datNotes.ParamByName('ID').AsInteger := FID;
  datNotes.Open;
end;

end.
