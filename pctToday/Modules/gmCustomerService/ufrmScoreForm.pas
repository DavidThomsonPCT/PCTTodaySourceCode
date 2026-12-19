unit ufrmScoreForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit,
  cxControls, cxContainer, cxEdit, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCalendar, StdCtrls, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.AppEvnts, System.UITypes;

type
  TfrmScoreForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    lblWoNumber: TcxLabel;
    edWoNumber: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetAddress: TcxLabel;
    edStreetName: TcxDBTextEdit;
    lblLotNumber: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    lblStreetNum: TcxLabel;
    edJobLocation: TcxDBComboBox;
    edSuitePOBox: TcxDBTextEdit;
    lblRegion: TcxLabel;
    cbRegion: TcxDBComboBox;
    lblWorkorderClass: TcxLabel;
    cbWorkorderClass: TcxDBComboBox;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    cxLabel1: TcxLabel;
    memParts: TcxDBMemo;
    JvCaptionPanel3: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    edApptCompleteDate: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edApptComplete: TcxDBComboBox;
    cxLabel14: TcxLabel;
    memMissingDetails: TcxDBMemo;
    edApptLoggedBy: TcxDBTextEdit;
    edApptLoggedDate: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edApptCommitDate: TcxDBDateEdit;
    memMissingReasons: TcxDBMemo;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edScheduledBy: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edOnTime: TcxDBComboBox;
    cxLabel13: TcxLabel;
    edMissingItems: TcxDBTextEdit;
    lblMainDept: TcxLabel;
    lblSubDept: TcxLabel;
    edMainDept: TcxDBComboBox;
    edSubDept: TcxDBComboBox;
    memRoot: TcxDBMemo;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    memCounter: TcxDBMemo;
    cxLabel7: TcxLabel;
    edCategory: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edApptCompletePropertiesCloseUp(Sender: TObject);
    procedure edOnTimePropertiesCloseUp(Sender: TObject);
    procedure edMainDeptEnter(Sender: TObject);
    procedure edSubDeptEnter(Sender: TObject);
    procedure edMainDeptPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sWoNum, sComplete, sDate, sBy, sCompDate, sOnTime : String;
  end;

var
  frmScoreForm: TfrmScoreForm;

implementation
uses udmWorkorder, ufrmWorkorder, uGasBinder;

{$R *.dfm}

procedure TfrmScoreForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmWorkorder.qryScorecard.Cancel;
end;

procedure TfrmScoreForm.btnPostClick(Sender: TObject);
var sSql1, sDPPunchList : String;
begin
  inherited;
  Toolbar1.SetFocus;

  with dmWorkorder.qryScorecardForm do begin
    Edit;
    Post;
  end;

  //UPDATE APPT COMPLETE PERCENT FIELD IF YES/NO -------DETAIL PACKAGE ONLY
  if cbWorkorderClass.Text = 'DP' then begin
  if edApptComplete.Text = 'Yes' then begin
    sSql1 := 'UPDATE Workorder SET woappt_percent = 1 WHERE wonum = '''+sWoNum+''' ';
    end else if edApptComplete.Text = 'No' then begin
    //UPDATE DP PUNCH LIST COMMITTED DATES BASED ON APPT DATE
    with dmWorkorder.qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP 3 CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkdays like ''Closure'')) AND CalendarDays >= '''+edApptCommitDate.Text+''' ');
      Open;
      Last;
      sDPPunchList := FieldValues['CalendarDays'];
      end;
      sSql1 := 'UPDATE Workorder SET woappt_percent = 0, dp_commitdate = '''+sDPPunchList+''' WHERE wonum = '''+sWoNum+''' ';
    end;
    with dmWorkorder.ADOCommand1 do begin
      CommandText := sSql1;
      Execute;
    end;
  end;

  //UPDATE APPT COMPLETE PERCENT FIELD IF YES/NO -------ALL OTHER WORKORDERS
  if cbWorkorderClass.Text <> 'DP' then begin
  if edApptComplete.Text = 'Yes' then begin
    sSql1 := 'UPDATE Workorder SET woappt_percent = 1 WHERE wonum = '''+sWoNum+''' ';
    end else if edApptComplete.Text = 'No' then begin
    sSql1 := 'UPDATE Workorder SET woappt_percent = 0 WHERE wonum = '''+sWoNum+''' ';
    end;
    with dmWorkorder.ADOCommand1 do begin
      CommandText := sSql1;
      Execute;
    end;
  end;

  //UPDATE APPT ON TIME PERCENT FIELD IF YES/NO
  if edOnTime.Text = 'Yes' then begin
    sSql1 := 'UPDATE Workorder SET woappt_ontimepercent = 1 WHERE wonum = '''+sWoNum+''' ';
    end else if edOnTime.Text = 'No' then begin
    sSql1 := 'UPDATE Workorder SET woappt_ontimepercent = 0 WHERE wonum = '''+sWoNum+''' ';
    end;
    with dmWorkorder.ADOCommand1 do begin
      CommandText := sSql1;
      Execute;
    end;


  sComplete := edApptComplete.Text;
  sOnTime   := edOnTime.Text;
  sCompDate := edApptCompleteDate.Text;
  sBy       := edApptLoggedBy.Text;
  sDate     := edApptLoggedDate.Text;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmScoreForm.edApptCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edApptComplete.Text = 'No' then begin
    memMissingDetails.Enabled   := True;
    memMissingReasons.Enabled   := True;
    edMissingItems.Enabled := True;
  end;
  if edApptComplete.Text = 'Yes' then begin
    edApptCompleteDate.Enabled  := True;
    Toolbar1.SetFocus;
  end;
  if edApptLoggedDate.Text = '' then edApptLoggedDate.Text  := DateTimeToStr(Now);
  if edApptLoggedBy.Text = '' then edApptLoggedBy.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreForm.edMainDeptEnter(Sender: TObject);
begin
  inherited;
  edMainDept.Properties.Items.Clear;
  with dmWorkorder.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Description FROM ErrorDepartments ORDER BY Description ');
    Open;
    First;
    while not eof do begin
      edMainDept.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
  end;
end;

procedure TfrmScoreForm.edMainDeptPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreForm.edOnTimePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edOnTime.Text = 'No' then begin
    memMissingReasons.Enabled   := True;
  end;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreForm.edSubDeptEnter(Sender: TObject);
var sDeptID : String;
begin
  inherited;
  if edMainDept.Text = '' then begin
    MessageDlg('Please pick the Main Department first.', mtError, [mbOK], 0);
    exit;
  end;

  edSubDept.Properties.Items.Clear;
  with dmWorkorder.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT DeptID FROM ErrorDepartments WHERE Description = '''+edMainDept.Text+''' ');
    Open;
    sDeptID := FieldValues['DeptID'];
    end;

  with dmWorkorder.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Description FROM ErrorSubDepartments WHERE DeptID = '''+sDeptID+''' ');
    Open;
    First;
    while not eof do begin
      edSubDept.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
  end;
end;

procedure TfrmScoreForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1a';
  inherited;

end;

procedure TfrmScoreForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmWorkorder.qryScorecardForm do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Workorder_View WHERE wonum = ''' + sWoNum + '''');
    Open;
    end;
    
end;

end.
