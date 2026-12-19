unit ufrmLinkJobLead;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxMaskEdit, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, uGasBinder,
  cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmLinkJobLead = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    edLinkedBy: TcxDBTextEdit;
    Label9: TLabel;
    dbLeadLinkDate: TcxDBDateEdit;
    edLeadNum: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sJobNum : string;
  end;

var
  frmLinkJobLead: TfrmLinkJobLead;

implementation
uses udmJobDataEntry;

{$R *.dfm}

procedure TfrmLinkJobLead.btnPostClick(Sender: TObject);
begin
  inherited;
  //Check if Lead # exists
  //Post Values
  with dmJobDataEntry.qryJobLeadLink do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_NewJobLeads WHERE Lead_Number LIKE '''+edLeadNum.Text+''' ');
    Open;

   if FieldValues['Lead_Number'] = NULL then begin
      MessageDlg('Lead # '''+edLeadNum.Text+''' does not exist!', mtError, [mbOK],0);
      exit;
   end
   else begin
    Edit;
    FieldValues['JobID'] := sJobID;
    FieldValues['Job_Number_Assigned'] := sJobNum;
    FieldValues['Job_Number_Assigned_Date'] := Now;
    FieldValues['Lead_Closed_Date'] := Now;
    FieldValues['Lead_Closed_Reason'] := 2;
    FieldValues['Lead_Closed_By'] := gasBinder.UserID;
    Post;
   end;
   MessageDlg('Job # '''+sJobNum+''' is now linked to Lead # '''+edLeadNum.Text+''' ', mtError, [mbOK],0);
  end;
  frmLinkJobLead.Close;
end;

procedure TfrmLinkJobLead.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;

end;

procedure TfrmLinkJobLead.FormShow(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;
  with dmJobDataEntry.qryJobLeadLink do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM Leads_NewJobLeads WHERE JobID LIKE '''+sJobID+''' ');
     Open;
     edLeadNum.Text := VarNullToString(FieldValues['Lead_Number']);
  end;
end;

function TfrmLinkJobLead.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


end.
