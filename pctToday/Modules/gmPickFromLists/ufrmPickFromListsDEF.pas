                                                                  unit ufrmPickFromListsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, cxCheckBox;

type
  TfrmPickFromListsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPickFromList: TADODataSet;
    dsPickFromList: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPickFromLists: TJvCaptionPanel;
    Label1: TLabel;
    edtDescription: TcxDBTextEdit;
    Label2: TLabel;
    edtExeName: TcxDBTextEdit;
    Label3: TLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    mUsedIn: TcxDBMemo;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPickFromListBeforePost(DataSet: TDataSet);
    procedure datPickFromListAfterPost(DataSet: TDataSet);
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
  frmPickFromListsDEF: TfrmPickFromListsDEF;

implementation

uses udmPickFromLists;

{$R *.dfm}

procedure TfrmPickFromListsDEF.acCancelExecute(Sender: TObject);
begin
  datPickFromList.Cancel;
end;

procedure TfrmPickFromListsDEF.acNewExecute(Sender: TObject);
begin
  if datPickFromList.State in [dsEdit, dsInsert] then datPickFromList.Post;
  datPickFromList.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmPickFromListsDEF.acSaveExecute(Sender: TObject);
begin
  if datPickFromList.State in [dsEdit, dsInsert] then datPickFromList.Post;

  datPickFromList.Close;
  datPickFromList.Parameters.ParamByName('ID').Value := FID;
  datPickFromList.Open;
end;

procedure TfrmPickFromListsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPickFromList.Active and (datPickFromList.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPickFromListsDEF.datPickFromListAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmPickFromListsDEF.datPickFromListBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Going to need a Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPickFromListsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPickFromList.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPickFromList.Post
    else
      datPickFromList.Cancel;
  end;
end;

procedure TfrmPickFromListsDEF.FormShow(Sender: TObject);
begin
  datPickFromList.Close;
  datPickFromList.Parameters.ParamByName('ID').Value := FID;
  datPickFromList.Open;

  if FID = 0 then datPickFromList.Insert;
end;

procedure TfrmPickFromListsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPickFromListsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.





