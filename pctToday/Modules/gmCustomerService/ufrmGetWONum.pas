unit ufrmGetWONum;
// allows user to specify a workorder number when converting a pending workorder
// to a workorder.
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, JvExMask, JvToolEdit, JvMaskEdit, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters;

type
  TfrmGetWONum = class(TForm)
    lblWOnum: TLabel;
    btnCreateWO: TButton;
    edWONum: TcxTextEdit;
    procedure btnCreateWOClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sWONum, sWOID, sNextWONum : String;
  end;

var
  frmGetWONum: TfrmGetWONum;

implementation
uses udmWorkorder;

{$R *.dfm}

// set wonum and close
procedure TfrmGetWONum.btnCreateWOClick(Sender: TObject);
begin
  sWoNum := edWoNum.Text;

  // update existing followup records
  with dmWorkorder do begin
    qrySearch2.Close;
    qrySearch2.SQL.Clear;
    qrySearch2.SQL.Add('SELECT * FROM ChangeLog_Workorder WHERE woID = ''' + sWOID + '''');
    qrySearch2.Open;

    while NOT qrySearch2.Eof do begin
      qrySearch2.Edit;
      qrySearch2.FieldByName('WoNum').AsString  := sWoNum;
      qrySearch2.Post;
      qrySearch2.Next;
    end;

        // update users next wonum
      with dmWorkOrder do begin
        qrySearch3.Edit;
        qrySearch3.FieldByName('NextWONum').AsInteger := StrToInt(sNextWonum) + 1;
        qrySearch3.Post;
      end;

  Close;
  end;
end;

// show the users next wonum
procedure TfrmGetWONum.FormShow(Sender: TObject);
begin

  // get next workorder for user.
  with dmWorkOrder do begin
    qrySearch3.sql.Clear;
    qrySearch3.sql.Add('Select * from NextWONumber where UserID = ''WO'' ');
    qrySearch3.Open;
    // get next wonum
    if qrySearch3.RecordCount > 0 then begin
      sNextWoNum := qrySearch3.FieldByName('NextWONum').AsString;
      end;
  end; // end get next workorder
  
  edWONum.Text := sNextWoNum;
//  edWONum.SetFocus;
end;

end.
