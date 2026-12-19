unit ufrmLeadJobRequirements;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls,
  dxCore, cxDateUtils, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  Vcl.StdCtrls, Datasnap.DBClient, Datasnap.Provider, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxCheckBox, cxDBEdit, cxLabel, cxDBLabel, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, System.StrUtils, System.UITypes,
  dxBarBuiltInMenu, cxPC, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet;

type
  TfrmLeadJobRequirements = class(TForm)
    dsTemplate: TDataSource;
    dsData: TDataSource;
    Panel1: TPanel;
    btnLeadComplete: TButton;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    imgList: TImageList;
    dsCustomTeamLog: TDataSource;
    edtLeadCompleteDate: TcxDBDateEdit;
    edtLeadCompleteBy: TcxDBTextEdit;
    btnAdmin: TToolButton;
    cxPageControl1: TcxPageControl;
    tsBlank: TcxTabSheet;
    tsRequirements: TcxTabSheet;
    pnlRequirements: TJvCaptionPanel;
    pnlBlank: TJvCaptionPanel;
    Label2: TLabel;
    Label1: TLabel;
    qryJobInfo: TFDQuery;
    qryRecipients: TFDQuery;
    qryContactInfo: TFDQuery;
    qryContractorInfo: TFDQuery;
    updFollowUp: TFDCommand;
    qryData: TFDQuery;
    datCustomTeamLog: TFDQuery;
    qryTemplate: TFDQuery;
    updRequirements: TFDCommand;
    spSendSQLEmail: TFDStoredProc;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure btnLeadCompleteClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
    iComponentCount: integer;
    FUserID: String;
    FJobID: integer;
    FIsAdmin: boolean;
    procedure CreateComponents;
    procedure DeleteComponents;
    procedure Checked(Sender: TObject);
    procedure DateChanged(Sender: TObject);
    procedure SetData(const aComponentName: String; const aChecked: boolean;
      const aTag: integer);
    procedure SetUserID(const Value: String);
    procedure SetJobID(const Value: integer);
    procedure GetData;
    procedure LoadData;
    procedure UpdateTemplate;
    procedure EmailStaff;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    function AllChecked(): boolean;
    procedure SaveRequirements;
  public
    { Public declarations }
    SomethingChanged: boolean;
    CanEdit: boolean;
    property UserID: String read FUserID write SetUserID;
    property JobID: integer read FJobID write SetJobID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmLeadJobRequirements: TfrmLeadJobRequirements;

implementation

{$R *.dfm}

uses udmAccountManager, udmGASBinder, ufrmShowEmailInfo;

procedure TfrmLeadJobRequirements.acCancelExecute(Sender: TObject);
begin
  qryTemplate.Close;

  DeleteComponents;
  CreateComponents;
  GetData;
  LoadData;
  SomethingChanged := False;
end;

procedure TfrmLeadJobRequirements.acSaveExecute(Sender: TObject);
begin
  SaveRequirements;
end;

procedure TfrmLeadJobRequirements.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (SomethingChanged or
    ((datCustomTeamLog.Active) and (datCustomTeamLog.State in [dsEdit])));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmLeadJobRequirements.AllChecked: boolean;
var
  I: integer;
  cb : TcxCheckBox;
begin
  Result := True;
  for I := 1 to iComponentCount do
  begin
    cb := pnlRequirements.FindComponent('cb'+IntToStr(i)) as TcxCheckBox;
    if not(cb.Checked) then
    begin
      Result := False;
      break;
    end;
  end;
end;

procedure TfrmLeadJobRequirements.Checked(Sender: TObject);
begin
  SetData((Sender AS TcxCheckBox).Name,(Sender AS TcxCheckBox).Checked,(Sender AS TcxCheckBox).Tag);
end;

procedure TfrmLeadJobRequirements.CreateComponents;
var
  lb : TcxLabel;
  ed : TcxTextEdit;
  cb : TcxCheckBox;
  dt : TcxDateEdit;
  iLeftlb, iLeftcb, iLeftdt, iLefted: integer;
  iToplb, iTopcb, iTopdt, iToped: integer;
  iCount: integer;
begin
  cxPageControl1.ActivePageIndex := 0;

  iLeftlb := 10;
  iLeftcb := 140;
  iLeftdt := 165;
  iLefted := 250;
  iToplb := 50;
  iTopcb := 49;
  iTopdt := 47;
  iToped := 47;
  iCount := 1;

  qryTemplate.Close;
  qryTemplate.Open;
  while not qryTemplate.eof do
  begin
    // Labels
    lb := TcxLabel.Create(pnlRequirements);
    lb.Parent := pnlRequirements;
    lb.Name := 'lb'+IntToStr(iCount); //sComponentName;
    lb.Left := iLeftlb;
    lb.Top := iToplb;
    lb.AutoSize := True;
    lb.Properties.Alignment.Horz := taRightJustify;
    lb.Tag := qryTemplate.FieldByName('ID').AsInteger;
    lb.Caption := qryTemplate.FieldByName('Requirement').AsString;

    //CheckBoxes
    cb := TcxCheckBox.Create(pnlRequirements);
    cb.Parent := pnlRequirements;
    cb.Name := 'cb'+IntToStr(iCount); //sComponentName;
    cb.Left := iLeftcb;
    cb.Top := iTopcb;
    cb.Width := 13;
    cb.Caption := '';
    cb.Tag := qryTemplate.FieldByName('ID').AsInteger;

    //date
    dt := TcxDateEdit.Create(pnlRequirements);
    dt.Parent := pnlRequirements;
    dt.Name := 'dt'+IntToStr(iCount); //sComponentName;
    dt.Left := iLeftdt;
    dt.Top := iTopdt;
    dt.Width := 72;
    dt.Tag := qryTemplate.FieldByName('ID').AsInteger;
    dt.Properties.Alignment.Horz := taCenter;
    dt.Enabled := False;
    dt.Properties.DisplayFormat := 'mm/dd/yy';
    dt.StyleDisabled.TextColor := clWindowText;

    //Edits
    ed := TcxTextEdit.Create(pnlRequirements);
    ed.Parent := pnlRequirements;
    ed.Name := 'ed'+IntToStr(iCount); //sComponentName;
    ed.Left := iLefted;
    ed.Top := iToped;
    ed.Width := 75;
    ed.Tag := qryTemplate.FieldByName('ID').AsInteger;
    ed.Properties.Alignment.Horz := taCenter;
    ed.Enabled := False;
    ed.StyleDisabled.TextColor := clWindowText;

    Inc(iCount);
    iToplb := iToplb + 27;
    iTopcb := iTopcb + 27;
    iTopdt := iTopdt + 27;
    iToped := iToped + 27;
    qryTemplate.Next;
  end;
  iComponentCount := qryTemplate.RecordCount;
  cxPageControl1.ActivePageIndex := 1;
end;

procedure TfrmLeadJobRequirements.DateChanged(Sender: TObject);
begin
 SomethingChanged := True;
end;

procedure TfrmLeadJobRequirements.DeleteComponents;
var
  i : integer;
  Item : TControl;
begin
  for i := (pnlRequirements.ControlCount - 1) downto 0 do
  begin
    Item := pnlRequirements.controls[i];
    Item.Free;
  end;
end;

procedure TfrmLeadJobRequirements.EmailStaff;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
begin
  Screen.Cursor := crSQLWait;
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;

  // Find email address of Sales Team
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryRecipients.Close;
  qryRecipients.ParamByName('UserID').Value := FUserID;
  qryRecipients.Open;
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
    qryRecipients.Next;
  end;
  qryRecipients.Close;

  // Get Contractor Info
  qryContractorInfo.Close;
  qryContractorInfo.ParamByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger;
  qryContractorInfo.Open;

  // Get Contact Info
  qryContactInfo.Close;
  qryContactInfo.ParamByName('ContactID').AsInteger := StrToIntDef(qryJobInfo.FieldByName('Role_Contractor').AsString,-1);
  qryContactInfo.Open;

  sSubject := 'New Job # ' + qryJobInfo.FieldByName('JobNum').AsString + ' Requested'  ;
  // body
  with slBody do
  begin
    Add('Job Site Information:');
    Add('<br><table>');
    Add('<tr><td>Job # </td>' + '<td>'+qryJobInfo.FieldByName('JobNum').AsString+'</td></tr>');
    Add('<tr><td>Sales Rep: </td>' + '<td>'+qryJobInfo.FieldByName('Sales_initial').AsString+'</td></tr>');
    Add('<tr><td>Job Name: </td>' + '<td>'+qryJobInfo.FieldByName('Job_Name').AsString+'</td></tr>');
    Add('<tr><td>Street # </td>' + '<td>'+qryJobInfo.FieldByName('Street_Num').AsString+'</td></tr>');
    Add('<tr><td>Apt/Lot/PO Box# </td>' + '<td>'+qryJobInfo.FieldByName('SuitePOBox').AsString+'</td></tr>');
    Add('<tr><td>Street Name: </td>' + '<td>'+qryJobInfo.FieldByName('Street_Name').AsString+'</td></tr>');
    Add('<tr><td>City: </td>' + '<td>'+qryJobInfo.FieldByName('Job_Location').AsString+'</td></tr>');
    Add('<tr><td>State: </td>' + '<td>'+qryJobInfo.FieldByName('State').AsString+'</td></tr>');
    Add('<tr><td>Zip: </td>' + '<td>'+qryJobInfo.FieldByName('Zip').AsString+'</td></tr>');
    Add('<tr><td></td><td></td></tr>');
    Add('<tr><td>Owner: </td>' + '<td>'+qryContactInfo.FieldByName('Name').AsString+'</td></tr>');
    Add('<tr><td>Office: </td>' + '<td>'+qryContactInfo.FieldByName('Phone').AsString+'</td></tr>');
    Add('<tr><td>Cell: </td>' + '<td>'+qryContactInfo.FieldByName('Cell').AsString+'</td></tr>');
    Add('<tr><td>Home: </td>' + '<td>'+qryContactInfo.FieldByName('HomePhone').AsString+'</td></tr>');
    Add('<tr><td>Fax: </td>' + '<td>'+qryContactInfo.FieldByName('Fax').AsString+'</td></tr>');
    Add('<tr><td>Email: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('</table>');
    Add('**************************************************************<br>');
    Add('<tr><td></td><td></td>');
    Add('Contractor Information:');
    Add('<br><table>');
    Add('<tr><td>Contractor: </td>' + '<td>'+qryContractorInfo.FieldByName('Name').AsString+'</td></tr>');
    Add('<tr><td>Owner: </td>' + '<td>'+qryContractorInfo.FieldByName('Owner').AsString+'</td></tr>');
    Add('<tr><td>Main Phone: </td>' + '<td>'+qryContractorInfo.FieldByName('Phone').AsString+'</td></tr>');
    Add('<tr><td>Street # </td>' + '<td>'+qryContractorInfo.FieldByName('Street_Number').AsString+'</td></tr>');
    Add('<tr><td>Street Name: </td>' + '<td>'+qryContractorInfo.FieldByName('Street_Name').AsString+'</td></tr>');
    Add('<tr><td>Suite/PO Box# </td>' + '<td>'+qryContractorInfo.FieldByName('Address2').AsString+'</td></tr>');
    Add('<tr><td>City: </td>' + '<td>'+qryContractorInfo.FieldByName('City').AsString+'</td></tr>');
    Add('<tr><td>State: </td>' + '<td>'+qryContractorInfo.FieldByName('State').AsString+'</td></tr>');
    Add('<tr><td>Zip: </td>' + '<td>'+qryContractorInfo.FieldByName('Zip').AsString+'</td></tr>');
    Add('<tr><td></td><td></td></tr>');
//    Add('<tr><td>Contact: </td>' + '<td>'+cbContContact.Text+'</td></tr>');
    Add('<tr><td>Phone: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('<tr><td>Cell: </td>' + '<td>'+qryContactInfo.FieldByName('Cell').AsString+'</td></tr>');
    Add('<tr><td>Fax: </td>' + '<td>'+qryContactInfo.FieldByName('Fax').AsString+'</td></tr>');
    Add('<tr><td>Email: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('</table>');

    Add('============================================================================<br>');
    Add('Sales Support staff has been notified of your new Job # Request and will be following up with you shortly. '+'<br>');
    Add('<br>');
    Add('Thank you for your patience. '+'<br>');
//    if cbNoManila.Checked = True then Add('No Manila Folder Needed.'+'<br>');
    Add('============================================================================');
  end;  // with Body

  qryContractorInfo.Close;

  //attachments  NONE

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  Screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmLeadJobRequirements.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if SomethingChanged then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      UpdateTemplate;
      qryTemplate.First;
      while not qryTemplate.eof do
      begin
        updRequirements.ParamByName('JobID').Value := FJobID;
        updRequirements.ParamByName('RequirementID').Value := qryTemplate.FieldByName('ID').AsInteger;
        updRequirements.ParamByName('CheckedDate').Value := qryTemplate.FieldByName('CheckedDate').AsDateTime;
        updRequirements.ParamByName('CheckedBy').Value := qryTemplate.FieldByName('CheckedBy').AsString;
        updRequirements.Execute;
        qryTemplate.Next;
      end;
      qryTemplate.First;
    end;
  end;
end;

procedure TfrmLeadJobRequirements.FormShow(Sender: TObject);
var
  I: integer;
  cb: TcxCheckBox;
begin
  cxPageControl1.HideTabs := True;
  cxPageControl1.ActivePageIndex := 0;
  SomethingChanged := False;
  btnAdmin.Enabled := FIsAdmin;
  CreateComponents;
  GetData;
  LoadData;

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  CanEdit := qryJobInfo.FieldByName('JobNum').AsInteger = 4;

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').Value := FJobID;
  datCustomTeamLog.Open;

  if not(datCustomTeamLog.FieldByName('LeadCompleteDate').IsNull) then
  begin
    for I := 1 to iComponentCount do
    begin
      cb := pnlRequirements.FindComponent('cb'+IntToStr(i)) as TcxCheckBox;
      if Assigned(cb) then cb.Enabled := False;
    end;
  end;
end;

procedure TfrmLeadJobRequirements.GetData;
begin
  qryData.Close;
  qryData.ParamByName('JobID').Value := FJobID;
  qryData.Open;
  while not qryData.eof do
  begin
    if qryTemplate.Locate('ID',qryData.FieldByName('RequirementID').AsInteger,[]) then
    begin
      qryTemplate.Edit;
      if not(qryData.FieldByName('CheckedDate').IsNull) then
        qryTemplate.FieldByName('CheckedDate').AsDateTime := qryData.FieldByName('CheckedDate').AsDateTime;
      qryTemplate.FieldByName('CheckedBy').AsString := qryData.FieldByName('CheckedBy').AsString;
    end;
    qryData.Next;
  end;

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').Value := FJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmLeadJobRequirements.LoadData;
var
  i: Integer;
  ed: TcxTextEdit;
  dt: TcxDateEdit;
  cb: TcxCheckBox;
begin
  qryTemplate.First;
  while not qryTemplate.eof do
  begin
    for I := 1 to iComponentCount do
    begin
      ed := pnlRequirements.FindComponent('ed'+IntToStr(i)) as TcxTextEdit;
      if Assigned(ed) then
      begin
        if ed.tag = qryTemplate.FieldByName('ID').AsInteger then
          ed.Text := qryTemplate.FieldByName('CheckedBy').AsString;
      end;

      cb := pnlRequirements.FindComponent('cb'+IntToStr(i)) as TcxCheckBox;
      if Assigned(cb) then
      begin
        if cb.tag = qryTemplate.FieldByName('ID').AsInteger then
          cb.Checked := not(qryTemplate.FieldByName('CheckedDate').IsNull);
      end;

      dt := pnlRequirements.FindComponent('dt'+IntToStr(i)) as TcxDateEdit;
      if Assigned(ed) then
      begin
        if dt.tag = qryTemplate.FieldByName('ID').AsInteger then
          if not(qryTemplate.FieldByName('CheckedDate').IsNull) then
            dt.Date := qryTemplate.FieldByName('CheckedDate').AsDateTime;
      end;
    end;
    qryTemplate.Next;
  end;

  for I := 1 to iComponentCount do
  begin
    cb := pnlRequirements.FindComponent('cb'+IntToStr(i)) as TcxCheckBox;
    if Assigned(cb) then cb.OnClick := Checked;

    dt := pnlRequirements.FindComponent('dt'+IntToStr(i)) as TcxDateEdit;
    if Assigned(dt) then dt.Properties.OnChange := DateChanged;
  end;
end;

procedure TfrmLeadJobRequirements.SaveRequirements;
begin
  if qryTemplate.State in [dsEdit, dsInsert] then qryTemplate.Post;
  UpdateTemplate;
  qryTemplate.First;
  while not qryTemplate.eof do
  begin
    updRequirements.ParamByName('JobID').AsInteger := FJobID;
    updRequirements.ParamByName('RequirementID').AsInteger := qryTemplate.FieldByName('ID').AsInteger;
    updRequirements.ParamByName('CheckedDate').AsDateTime := qryTemplate.FieldByName('CheckedDate').AsDateTime;
    updRequirements.ParamByName('CheckedBy').AsString := qryTemplate.FieldByName('CheckedBy').AsString;
    updRequirements.Execute;

    qryTemplate.Next;
  end;
  qryTemplate.First;

  DeleteComponents;
  CreateComponents;
  GetData;
  LoadData;
  SomethingChanged := False;
end;

procedure TfrmLeadJobRequirements.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmLeadJobRequirements.SetData(const aComponentName: String; const aChecked: boolean;
  const aTag: integer);
var
  ed: TcxTextEdit;
  dt: TcxDateEdit;
begin
  dt := pnlRequirements.FindComponent(StringReplace(aComponentName, 'cb','dt',[])) as TcxDateEdit;
  if Assigned(dt) then
  begin
    if aChecked then
      dt.Date := Now
    else
      dt.Clear;
  end;

  ed := pnlRequirements.FindComponent(StringReplace(aComponentName, 'cb','ed',[])) as TcxTextEdit;
  if Assigned(ed) then
  begin
    if aChecked then
      ed.Text := FUserID
    else
      ed.Clear;
  end;

  if qryTemplate.Locate('ID',aTag,[]) then
  begin
    qryTemplate.Edit;
    if aChecked then
    begin
      qryTemplate.FieldByName('ID').AsInteger := aTag;
      qryTemplate.FieldByName('CheckedDate').AsDateTime := Now;
      qryTemplate.FieldByName('CheckedBy').AsString := FUserID;
    end
    else
    begin
      qryTemplate.FieldByName('CheckedDate').Clear;
      qryTemplate.FieldByName('CheckedBy').Clear;
    end;
    qryTemplate.Post;
  end;
  SomethingChanged := True;
end;

procedure TfrmLeadJobRequirements.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmLeadJobRequirements.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmLeadJobRequirements.btnAdminClick(Sender: TObject);
var
  I : integer;
  dt: TcxDateEdit;
  cb: TcxCheckBox;
begin
  if CanEdit then
  begin
    for I := 1 to iComponentCount do
    begin
      dt := pnlRequirements.FindComponent('dt'+IntToStr(i)) as TcxDateEdit;
      if Assigned(dt) then dt.Enabled := btnAdmin.Down;

      cb := pnlRequirements.FindComponent('cb'+IntToStr(i)) as TcxCheckBox;
      if Assigned(cb) then cb.Enabled := btnAdmin.Down;
    end;
  end;
end;

procedure TfrmLeadJobRequirements.btnLeadCompleteClick(Sender: TObject);
begin
  if not(datCustomTeamLog.FieldByName('LeadCompleteDate').IsNull) then
  begin
    MessageDlg('Already Completed.', mtInformation, [mbOK], 0);
  end
  else
  if not(AllChecked) then
  begin
    MessageDlg('Not all Requirements have been met.', mtInformation, [mbOK], 0);
  end
  else
  begin
    if (MessageDlg('Complete Lead?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if not(datCustomTeamLog.State in [dsEdit, dsInsert]) then datCustomTeamLog.Edit;
      begin
        datCustomTeamLog.FieldByName('LeadCompleteDate').AsDateTime := Now;
        datCustomTeamLog.FieldByName('LeadCompleteBy').AsString := FUserID;
        if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
        SaveRequirements;
        updFollowUp.ParamByName('JobID').AsInteger := FJobID;
        updFollowUp.ParamByName('UserID').AsString := FUserID;
        updFollowUp.Execute;
        EmailStaff;
        Close;
      end;
    end;
  end;
end;

procedure TfrmLeadJobRequirements.UpdateTemplate;
var
  I : Integer;
  dt: TcxDateEdit;
begin
  for I := 1 to iComponentCount do
  begin
    dt := pnlRequirements.FindComponent('dt'+IntToStr(i)) as TcxDateEdit;
    if Assigned(dt) then
    begin
      if (qryTemplate.Locate('ID',dt.Tag,[])) and (DateToStr(dt.Date) <> '0/0/0000') then
      begin
        qryTemplate.Edit;
        qryTemplate.FieldByName('CheckedDate').AsDateTime := dt.Date;
        qryTemplate.Post;
      end;
    end;
  end;
end;

end.

