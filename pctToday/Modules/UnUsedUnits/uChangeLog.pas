unit uChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, ExtCtrls, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls,
  cxButtons, ADODB, JvComponent, JvComputerInfoEx, dxSkinsCore, Menus,
  cxLookAndFeelPainters, JvComponentBase, cxGraphics, cxLookAndFeels,
  System.UITypes;

type
  TfrmChangeLog = class(TForm)
    btnCancel: TcxButton;
    lblNewDate: TcxLabel;
    lblContact: TcxLabel;
    pnlInfo: TPanel;
    pnlButtons: TPanel;
    lblNotes: TcxLabel;
    edNewDate: TcxDBDateEdit;
    edContact: TcxDBTextEdit;
    memoComments: TcxDBMemo;
    btnOK: TcxButton;
    JvComputerInfoEx1: TJvComputerInfoEx;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNum,
    sPart,
    sJobID,
    sFielda,
    sType: String;
    edSentBox: TcxDBDateEdit;
  end;

{var
  frmChangeLog: TfrmChangeLog;}

implementation

uses udmJobDataEntry, ugasBinder;
{$R *.dfm}

procedure TfrmChangeLog.FormShow(Sender: TObject);
begin
  sJobID:= sJobNum;
  if sPart <> '' then
    sJobID:= sJobNum + '-' + sPart;
    
  if Uppercase(sType) = 'SITE READY' then begin
    self.Caption:= 'Site Ready';
    sFielda:= 'Ready';
  end else if Uppercase(sType) = 'COMMITTED DELIVERY' then begin
    self.Caption:= 'Committed Delivery';
    sFielda:= 'Commit';
  end;

  with dmJobDataEntry.qryChangeLog do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM ChangeLog WHERE JobID = ''' + sJobID + '''');
    Open;
    Insert;
    FieldByName('fielda').Value     := sFielda;
    FieldByName('JobID').Value      := sJobID;
    FieldByName('datelogged').Value := Now;
    FieldByName('userlogged').Value := gasBinder.UserID; //JvComputerInfoEx1.Identification.LocalUserName;
  end;    // with
end;

procedure TfrmChangeLog.btnOKClick(Sender: TObject);
begin
  if edNewDate.Text = '' then begin
    MessageDlg('Please enter a new date.', mtError, [mbOK],0);
    exit;
  end;
    
  {with qryChangeLog do begin
    Post;
  end;    // with   }

  with edSentBox.DataBinding do begin
    if (DataSource.State <> dsEdit) or (DataSource.State <> dsInsert) then //has to be existing record
      DataSource.Edit;
      Field.Value:= StrToDateTime(edNewDate.Text);
  end;    // with

  self.Close;
end;

procedure TfrmChangeLog.btnCancelClick(Sender: TObject);
begin
  dmJobDataEntry.qryChangeLog.Close;
  Self.Close;
end;

end.
