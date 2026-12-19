unit ufrmFinalizeCabinetJobsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFinalizeCabinetJobsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ds: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlFinalizeCabinetJobs: TJvCaptionPanel;
    dat: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmFinalizeCabinetJobsDEF: TfrmFinalizeCabinetJobsDEF;

implementation

uses udmFinalizeCabinetJobs;

{$R *.dfm}

procedure TfrmFinalizeCabinetJobsDEF.acCancelExecute(Sender: TObject);
begin
  dat.Cancel;
end;

procedure TfrmFinalizeCabinetJobsDEF.acNewExecute(Sender: TObject);
begin
  if dat.State in [dsEdit, dsInsert] then dat.Post;
  dat.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmFinalizeCabinetJobsDEF.acSaveExecute(Sender: TObject);
begin
  if dat.State in [dsEdit, dsInsert] then dat.Post;
end;

procedure TfrmFinalizeCabinetJobsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := dat.Active and (dat.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmFinalizeCabinetJobsDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmFinalizeCabinetJobsDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
//  if Length(edtDate.Text) = 0 then
//    edtClosedBy.Clear
//  else
//    edtClosedBy.Text := FUserID;
end;

procedure TfrmFinalizeCabinetJobsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dat.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      dat.Post
    else
      dat.Cancel;
  end;
end;

procedure TfrmFinalizeCabinetJobsDEF.FormShow(Sender: TObject);
begin
  dat.Close;
  dat.ParamByName('ID').AsInteger := FID;
  dat.Open;

  if FID = 0 then dat.Insert;
end;

procedure TfrmFinalizeCabinetJobsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmFinalizeCabinetJobsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.




