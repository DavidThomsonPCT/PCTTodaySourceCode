unit ufrmSelectJobNum;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxTextEdit, cxMaskEdit, cxControls, cxContainer,
  cxEdit, cxLabel, ExtCtrls, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, System.UITypes, Vcl.AppEvnts;

type
  TfrmSelectJobNum = class(TPCTSecureForm)
    tlbrBtns: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    pnlBackground: TPanel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    edJobNum: TcxMaskEdit;
    edPart: TcxTextEdit;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
    procedure SetNewBidInfo;
  public
    { Public declarations }
  end;

var
  frmSelectJobNum: TfrmSelectJobNum;

implementation

uses
  ufrmNewBid, udmLeads;

{$R *.dfm}

procedure TfrmSelectJobNum.btnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmSelectJobNum.btnPostClick(Sender: TObject);
begin
  inherited;
  if edJobNum.Text = '' then begin
    MessageDlg('Please enter a job #', mtError, [mbOK], 0);
    edJobNum.SetFocus;
    exit;
  end;
  try
    with dmLeads.qryExtraQry2 do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT JobNum, Part FROM PCJobData WHERE JobNum = ' + edJobNum.Text);
      Open;
      if eof then begin  //job # does not exist
        if edPart.Text <> '' then begin
          MessageDlg('                                 This job number does not yet exist.'+#13+#10+'   A job must be created with this job number before a part can be assigned to it.'+#13+#10+'Please clear the part information or select a job that can have a part assigned to it.', mtError, [mbOK], 0);
          edPart.SelectAll;
          edPart.SetFocus;
          exit;
        end;
        SetNewBidInfo;
      end else begin  //job exists, check part info
        if edPart.Text = '' then begin
          MessageDlg('        This job number already exists.'+#13+#10+'Please select a part number for the new bid.', mtError, [mbOK], 0);
          exit;
        end;
        Close;
        SQL.Clear;
        SQL.Add('SELECT JobNum, Part FROM PCJobData WHERE JobNum = ' +
                edJobNum.Text + ' AND Part = ''' + edPart.Text + '''');
        Open;
        if not Eof then begin
          MessageDlg('  A job already exists with this job number and part.'+#13+#10+'Please select a new job number or part and try again.', mtError, [mbOK], 0);
          exit;
        end else
          SetNewBidInfo;
      end;
    end;
    Self.Close;
  finally
    dmLeads.qryExtraQry2.Close;
  end;

end;

procedure TfrmSelectJobNum.FormCreate(Sender: TObject);
begin
  FormRev:= '1.0';
  inherited;     
end;

procedure TfrmSelectJobNum.mitmAboutClick(Sender: TObject);
begin
  frmNewBid.mitmAboutClick(Sender);
end;

procedure TfrmSelectJobNum.SetNewBidInfo;
var
  iTest: Integer;
  sTest: String; //debug
begin
  iTest:= StrToInt(edJobNum.Text);
  sTest:= edPart.Text;
  with frmNewBid do begin
    frmNewBid.JobNum:= iTest;
    frmNewBid.Part:= sTest;
  end;
end;

end.
