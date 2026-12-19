unit ufrmSearchForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, System.UITypes,
  Vcl.AppEvnts;

type
  TfrmSearchForm = class(TPCTSecureForm)
    pnlJobSearch: TJvCaptionPanel;
    edJobNum: TcxTextEdit;
    btnJobSearch: TButton;
    edPart: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure btnJobSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sAction : String;
  end;

var
  frmSearchForm: TfrmSearchForm;

implementation

uses
  ufrmDoorOrderingFinish, udmDoorOrderingFinish, ufrmRemakeDoorOrderingFinish;

{$R *.dfm}

procedure TfrmSearchForm.btnJobSearchClick(Sender: TObject);
begin
  inherited;

  //find Job ID
  if edJobNum.Text = '' then begin
    MessageDlg('Please enter a Job # and/or Part #.', mtInformation, [mbOK], 0);
    Exit;
  end;

  with dmDoorOrderingFinish.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + edPart.Text + '''');
    Open;
    if Eof then begin
      MessageDlg('Job # does not exist. '+#13+#10+'Please try again.', mtError, [mbOK], 0);
      edJobNum.SetFocus;
      exit;
    end
    else begin //should never be EOF
      sJobID := FieldValues['ID'];
    end;
  end;

  if sAction = 'ADD' then begin
  try
    if frmRemakeDoorOrderingFinish = nil then
      Application.CreateForm(TfrmRemakeDoorOrderingFinish, frmRemakeDoorOrderingFinish);

    with frmRemakeDoorOrderingFinish do begin
      frmRemakeDoorOrderingFinish.sJobID   := self.sJobID;
      frmRemakeDoorOrderingFinish.ShowModal;
      end;
    finally
    FreeAndNil(frmRemakeDoorOrderingFinish);
    //PCTRefreshButton1.Click;
//    PCTExpandAll1.Click;
  end;
  end
  else begin
  try
    if frmDoorOrderingFinish = nil then
      Application.CreateForm(TfrmDoorOrderingFinish, frmDoorOrderingFinish);

    with frmDoorOrderingFinish do begin
      frmDoorOrderingFinish.sJobID   := self.sJobID;
      frmDoorOrderingFinish.ShowModal;
      end;
    finally
    FreeAndNil(frmDoorOrderingFinish);
    //PCTRefreshButton1.Click;
//    PCTExpandAll1.Click;
  end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmSearchForm.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmSearchForm.FormShow(Sender: TObject);
begin
  inherited;
  edJobNum.SetFocus;
end;

end.
