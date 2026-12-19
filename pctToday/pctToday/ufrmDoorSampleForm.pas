unit ufrmDoorSampleForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, StdCtrls, cxMaskEdit,
  cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxCurrencyEdit, cxMemo,
  cxLookAndFeels, cxLookAndFeelPainters, dxCore, cxDateUtils, Data.DB,
  System.UITypes, Vcl.AppEvnts, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses, frxClass, frxDBSet,
  frCoreClasses;

type
  TfrmDoorSampleForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    lblJobLocation: TcxLabel;
    cbPart: TcxComboBox;
    pnlRequest: TJvCaptionPanel;
    edJobNum: TcxTextEdit;
    edContractor: TcxTextEdit;
    edJobName: TcxTextEdit;
    edJobLocation: TcxTextEdit;
    edSalesRep: TcxTextEdit;
    btnPrint: TToolButton;
    ToolButton3: TToolButton;
    dsSampleDoorRequest: TDataSource;
    qrySampleDoorRequest: TFDQuery;
    updCommand: TFDCommand;
    qrySearch: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    frxSampleDoorRequest: TfrxReport;
    frxdbSampleDoorRequest: TfrxDBDataset;
    Label30: TLabel;
    edQty: TcxTextEdit;
    lblPrice: TLabel;
    edPrice: TcxCurrencyEdit;
    Label26: TLabel;
    cbDoorStyle: TcxComboBox;
    Label25: TLabel;
    cbMaterial: TcxComboBox;
    Label34: TLabel;
    cbFinishColor: TcxComboBox;
    Label4: TLabel;
    memComments: TcxMemo;
    lblLoggedInDate: TLabel;
    edRequestedDate: TcxDateEdit;
    lblLoggedInBy: TLabel;
    edRequestedBy: TcxTextEdit;
    procedure edJobNumExit(Sender: TObject);
    procedure cbPartEnter(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    procedure LoadJobInfo;
    procedure FormShow(Sender: TObject);
    procedure cbDoorStyleEnter(Sender: TObject);
    procedure cbMaterialEnter(Sender: TObject);
    procedure cbFinishColorEnter(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure cbDoorStylePropertiesEditValueChanged(Sender: TObject);
    procedure edQtyExit(Sender: TObject);
    procedure EmailStaff;
    procedure btnDoorSamplesClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    sJobID, sCAID, sLFSize, sOwner, sDoorStyle, sWood, sColor, sQuantity, sAction : String;
  end;

var
  frmDoorSampleForm: TfrmDoorSampleForm;

implementation

uses
  ufrmPctToday, udmSalesDashboard, uGasBinder, udmGasBinder,// udmPctToday,
  ufrmDoorSamples;

{$R *.dfm}

procedure TfrmDoorSampleForm.btnDoorSamplesClick(Sender: TObject);
var
  frmDoorSamples: TfrmDoorSamples;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmDoorSamples := TfrmDoorSamples.Create(Self);
  try
    frmDoorSamples.ShowModal;
  finally
    frmDoorSamples.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDoorSampleForm.btnPostClick(Sender: TObject);
var
  sSql1 : String;
begin
  inherited;
  Toolbar1.SetFocus;

  //post to Custom Apps
  sSql1 :=
    ' INSERT into CustomApps (JobNum, Part, CAMAinCat, Description, Price, PricedDate, PricedBy, LoggedInBy, LoggedInDate, pcJobID) '+
    ' VALUES ('''+edJobNum.Text+''', '''+
        cbPart.Text+''', ''Finish'', ''Door Sample'','''+
        edPrice.Text+''', '''+
        DateToStr(Now)+''', ''SYSTEM'', '''+
        edRequestedBy.Text+''', '''+
        edRequestedDate.Text+''','''+
        sJobID+''') ';

  updCommand.CommandText.Text := sSql1;
  updCommand.Execute;

  //Find New CAID
  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1) CAID FROM CustomApps ORDER BY CAID DESC');
    Open;
    sCAID := FieldValues['CAID'];
  end;

  //post to CustomApps_Finish
  sSql1 :=
    ' INSERT into CustomApp_Finish (CAID, Material, DoorStyle, Quantity, MainCat, SubCat, Finish_Color, SampleDoor_Comments) '+
    ' VALUES ('''+sCAID+''', '''+
        cbMaterial.Text+''', '''+
        cbDoorStyle.Text+''','''+
        edQty.Text+''',''Door Sample'', ''Standard'', '''+
        cbFinishColor.Text+''', '''+
        memComments.Text+''') ';
  updCommand.CommandText.Text := sSql1;
  updCommand.Execute;

  EmailStaff;

  qrySampleDoorRequest.Close;
  qrySampleDoorRequest.ParamByName('CAID').Value := sCAID;
  qrySampleDoorRequest.Open;

  MessageDlg('Please print, complete and submit all 3 pages to Don for further processing',mtInformation, [mbOK],0);
  btnPrint.Enabled := True;
  btnPrint.Click;

  qrySampleDoorRequest.Close;
end;

procedure TfrmDoorSampleForm.btnPrintClick(Sender: TObject);
begin
  inherited;
  if frxSampleDoorRequest.PrepareReport then frxSampleDoorRequest.ShowPreparedReport;
end;

procedure TfrmDoorSampleForm.cbDoorStyleEnter(Sender: TObject);
begin
  inherited;
  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(Terminology) FROM OptionsPricing WHERE Type = ''Doors'' ORDER BY Terminology');
    Open;
    First;
    while not Eof do
    begin
      cbDoorStyle.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;    // with
end;

procedure TfrmDoorSampleForm.cbDoorStylePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;

end;

procedure TfrmDoorSampleForm.cbFinishColorEnter(Sender: TObject);
begin
  inherited;
  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(Terminology) FROM OptionsPricing WHERE Type = ''Finish'' ORDER BY Terminology');
    Open;
    First;
    while not Eof do
    begin
      cbFinishColor.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;    // with
end;

procedure TfrmDoorSampleForm.cbMaterialEnter(Sender: TObject);
begin
  inherited;
  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(Terminology) FROM OptionsPricing WHERE Type = ''Materials'' ORDER BY Terminology');
    Open;
    First;
    while not Eof do
    begin
      cbMaterial.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;    // with
end;

procedure TfrmDoorSampleForm.cbPartEnter(Sender: TObject);
begin
  inherited;

  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a job number before picking a part.', mtError, [mbOK], 0);
    edJobNum.SetFocus;
    exit;
  end;

  cbPart.Clear;      
  //load parts list
  with qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Part FROM PCJOBDATA WHERE JobNum = '''+edJobNum.Text+''' ORDER BY Part');
    Open;
    First;
    while not Eof do begin
      cbPart.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;    // with
end;

procedure TfrmDoorSampleForm.cbPartExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmDoorSampleForm.edJobNumExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmDoorSampleForm.edQtyExit(Sender: TObject);
var iPrice, iQty : Integer;
begin
  inherited;
  if edQty.Text = '' then abort;

  iQty := StrToInt(edQty.Text);
  iPrice := iQty * 150;
  edPrice.Text := IntToStr(iPrice);
end;

procedure TfrmDoorSampleForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if sAction = 'VIEW' then
  begin
    btnPost.Enabled   := False;
    edJobNum.Enabled  := False;
    cbPart.Enabled    := False;
    edQty.Enabled     := False;
    cbDoorStyle.Enabled   := False;
    cbMaterial.Enabled    := False;
    cbFinishColor.Enabled := False;
    memComments.Enabled   := False;
  end
  else
  begin
    btnPost.Enabled   := True;
    edJobNum.Enabled  := True;
    cbPart.Enabled    := True;
    edQty.Enabled     := True;
    cbDoorStyle.Enabled   := True;
    cbMaterial.Enabled    := True;
    cbFinishColor.Enabled := True;
    memComments.Enabled   := True;
    edRequestedDate.Text  := DateToStr(Now);
    edRequestedBy.Text    := gasBinder.UserID;
  end;

  btnPrint.Enabled := False;
end;

procedure TfrmDoorSampleForm.LoadJobInfo;
begin
  // handle jobnumber
  with dmSalesDashboard.qryJobInfo do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + '''');
      if cbPart.Text <> '' then
      SQL.Add('AND Part = ''' + cbPart.Text + '''');
    Open;
    sJobID            := FieldValues['ID'];
    edSalesRep.Text   := VarToStr(FieldValues['Sales_Initial']);
    edContractor.Text := VarToStr(FieldValues['Contractor']);
    edJobName.Text    := VarToStr(FieldValues['Job_Name']);
    edJobLocation.Text:= VarToStr(FieldValues['Job_Location']);
    sLFSize := VarToStr(FieldValues['LF_Size']);
    sOwner  := VarToStr(FieldValues['Owner']);
    end;
end;


procedure TfrmDoorSampleForm.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmDoorSampleForm.EmailStaff;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
begin

  Screen.Cursor := crSQLWait;

  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Door Sample Request'  ;

  // Find email address of Sales Team
  with dmGasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+edSalesRep.Text+''') OR (NotifyNewDoorSample = 1 )) ');
    Open;
      while not EOF do
      begin
        sRecipients := sRecipients+dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
  end;

  // body
  with slBody do
  begin
    Add('Door Sample Request Information:<br>');
    Add('<br>');
    Add('              Qty: ' + edQty.Text+'<br>');
    Add('       Door Style: ' + cbDoorStyle.Text+'<br>');
    Add('         Material: ' + cbMaterial.Text+'<br>');
    Add('     Finish Color: ' + cbFinishColor.Text+'<br>');
    Add('<br>');
    Add('   Requested Date: ' + edRequestedBy.Text+'<br>');
    Add('     Requested By: ' + edRequestedDate.Text+'<br>');
    Add('       Request ID: ' + sCAID+'<br>');
    Add('<br>');
    Add('************************************************************** <br>');
    Add('<br>');
    Add('Sales Support staff has been notified of your new Door Sample and will be processing it shortly. '+'<br>');
    Add('<br>');
    Add('==========================================================================================================<br>');
  end;  // with Body

  //attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email
//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email

  screen.cursor := crArrow;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


end.
