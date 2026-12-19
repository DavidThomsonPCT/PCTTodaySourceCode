unit ufrmJobShipped;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, StdCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.AppEvnts, System.UITypes, dxUIAClasses;

type
  TfrmJobShipped = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    dbShipped: TcxDBDateEdit;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sPart, sJobID : String;
  end;

var
  frmJobShipped: TfrmJobShipped;

implementation
uses udmWorkorder;

{$R *.dfm}

procedure TfrmJobShipped.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmWorkOrder.qryPCJobData.Cancel;
end;

procedure TfrmJobShipped.btnPostClick(Sender: TObject);
var sql1 : String; dtShipped : TDateTime;
begin
  inherited;
  Toolbar1.SetFocus;

//  with dmWorkorder.qryPCJobData do begin
//    Edit;
//    Post;
//  end;
  dtShipped := StrToDate(dbShipped.Text);

  with dmWorkorder.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE JobNum = '''+sJobNum+''' and Part = '''+sPart+''' ');
    Open;
    sJobID := FieldValues['ID'];
  end;

  sql1 := 'UPDATE PCJobData SET Shipped = '''+DateToStr(dtShipped)+''' WHERE ID = '''+sJobID+''' ';
  dmWorkorder.ADOCommand1.CommandText:= sql1;
  dmWorkorder.ADOCommand1.Execute;

  windows.beep(600,250);
  MessageDlg('Please deliver the folder to Accounting' +#13+#10
                + 'Thank you!', mtInformation, [mbOK],0);
end;

procedure TfrmJobShipped.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmJobShipped.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;

  with dmWorkOrder.qryShipped do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Shipped from PCJobData where ID = ''' + sJobID + ''' ');
    Open;
    dbShipped.Text := (FieldValues['Shipped']);
  end;
end;

end.
