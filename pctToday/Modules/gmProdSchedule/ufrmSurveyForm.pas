unit ufrmSurveyForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, DB, dxSkinsCore,
  cxGraphics, cxCurrencyEdit, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, cxLabel, cxControls,
  cxContainer, cxEdit, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, ImgList, cxLookAndFeelPainters, cxCalendar,
  cxGroupBox, cxCheckBox, StdCtrls, cxMemo, cxLookAndFeels, System.ImageList,
  dxUIAClasses, Vcl.AppEvnts;

type
  TfrmSurveyForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    pnlSurveyQuest: TJvCaptionPanel;
    lblQuestion1: TcxLabel;
    lblQuestion2: TcxLabel;
    lblQuestion3: TcxLabel;
    lblQuestion4: TcxLabel;
    lblQuestion5: TcxLabel;
    lblQuestion6: TcxLabel;
    lblQuestion7: TcxLabel;
    lblQuestion8: TcxLabel;
    lblQuestion9: TcxLabel;
    edResult2: TcxDBCurrencyEdit;
    edResult3: TcxDBCurrencyEdit;
    edResult4: TcxDBCurrencyEdit;
    edResult5: TcxDBCurrencyEdit;
    edResult6: TcxDBCurrencyEdit;
    edResult7: TcxDBCurrencyEdit;
    edResult8: TcxDBCurrencyEdit;
    edCompanyTotal: TcxDBCurrencyEdit;
    lblCompany_Total: TcxLabel;
    edConsTotal: TcxDBCurrencyEdit;
    lblConsTotal: TcxLabel;
    cbPCTDes: TcxDBComboBox;
    lblPCTDes: TcxLabel;
    edLotNum: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edOwner: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    imgLstSortGlyphs: TImageList;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    edResult1: TcxDBCurrencyEdit;
    edRelease: TcxDBTextEdit;
    lblRelease: TcxLabel;
    lblPlan: TcxLabel;
    edPlan: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    cbPCTPM: TcxDBComboBox;
    cxGroupBox1: TcxGroupBox;
    cxLabel2: TcxLabel;
    dbDateSent: TcxDBDateEdit;
    dbDateRec: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    dbDateResent: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel13: TcxLabel;
    dbThirdAttempt: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    dbBounced: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    dbOptOut: TcxDBDateEdit;
    edConsAvg: TcxDBCurrencyEdit;
    lblConsAvg: TcxLabel;
    edCompanyAvg: TcxDBCurrencyEdit;
    lblCompanyAvg: TcxLabel;
    cbQuestion1_Answer: TcxDBComboBox;
    cbQuestion2_Answer: TcxDBComboBox;
    cbQuestion3_Answer: TcxDBComboBox;
    cbQuestion4_Answer: TcxDBComboBox;
    cbQuestion5_Answer: TcxDBComboBox;
    cbQuestion6_Answer: TcxDBComboBox;
    cbQuestion7_Answer: TcxDBComboBox;
    cbQuestion8_Answer: TcxDBComboBox;
    edResult9: TcxDBCurrencyEdit;
    edResult10: TcxDBCurrencyEdit;
    edResult11: TcxDBCurrencyEdit;
    edResult12: TcxDBCurrencyEdit;
    edResult13: TcxDBCurrencyEdit;
    lblQuestion10: TcxLabel;
    memOptional: TcxDBMemo;
    cbOptAvail: TcxDBCheckBox;
    cbQualityProd: TcxDBCheckBox;
    cbDesOpt: TcxDBCheckBox;
    cbPerCus: TcxDBCheckBox;
    cbNOTA: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbQuestion1_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion2_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion3_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion4_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion5_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion6_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion7_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbQuestion8_AnswerPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbOptAvailClick(Sender: TObject);
    procedure cbQualityProdClick(Sender: TObject);
    procedure cbDesOptClick(Sender: TObject);
    procedure cbPerCusClick(Sender: TObject);
    procedure cbNOTAClick(Sender: TObject);
    procedure dbDateSentPropertiesEditValueChanged(Sender: TObject);
    procedure dbDateResentPropertiesEditValueChanged(Sender: TObject);
    procedure dbThirdAttemptPropertiesEditValueChanged(Sender: TObject);
    procedure dbBouncedPropertiesEditValueChanged(Sender: TObject);
    procedure dbOptOutPropertiesEditValueChanged(Sender: TObject);
    procedure dbDateRecPropertiesEditValueChanged(Sender: TObject);
    procedure memOptionalEnter(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sRValue1, sRValue2, sRValue3, sRValue4, sRValue5 : string;
    bSurvey : Boolean;
  end;

var
  frmSurveyForm: TfrmSurveyForm;

implementation
uses ufrmProdSchedule, udmProdSchedule, uGasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmSurveyForm.btnPostClick(Sender: TObject);
begin
  inherited;
  
  with dmProdSchedule.qryJobInfo do begin
  Edit;
  Post;
  end;

  with dmProdSchedule.qrySurvey do begin
  Edit;
  FieldValues['JobID'] := sJobID;
//  FieldValues['A1'] := edResult1.;
//  FieldValues['A2'] := edResult2.EditValue;
//  FieldValues['A3'] := edResult3.Text;
//  FieldValues['A4'] := edResult4.Text;
//  FieldValues['A5'] := edResult5.Text;
//  FieldValues['B6'] := edResult6.Text;
//  FieldValues['B7'] := edResult7.Text;
//  FieldValues['B8'] := edResult8.Text;
  Post;
  end;

  btnPost.Enabled      := False;
  btnCancel.Enabled    := False;
  Toolbar1.SetFocus;
end;

procedure TfrmSurveyForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmProdSchedule.qrySurvey.Cancel;
end;

procedure TfrmSurveyForm.cbDesOptClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  
  if cbDesOpt.Checked = True then begin
   edResult11.Text := '10';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;

  if cbDesOpt.Checked = False then begin
   edResult11.Text := '';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;
end;

procedure TfrmSurveyForm.cbNOTAClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbNOTA.Checked = True then begin
   edResult13.Text := '0';
   edResult9.Text  := '';
   edResult10.Text := '';
   edResult11.Text := '';
   edResult12.Text := '';
   cbOptAvail.Checked := False;
   cbOptAvail.Enabled := False;
   cbQualityProd.Checked := False;
   cbQualityProd.Enabled := False;
   cbDesOpt.Checked := False;
   cbDesOpt.Enabled := False;
   cbPerCus.Checked := False;
   cbPerCus.Enabled := False;

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;

  if cbNOTA.Checked = False then begin
   edResult13.Text := '';
   edResult9.Text := '';
   edResult10.Text := '';
   edResult11.Text := '';
   edResult12.Text := '';
   cbOptAvail.Enabled := True;
   cbQualityProd.Enabled := True;
   cbDesOpt.Enabled := True;
   cbPerCus.Enabled := True;
  end;
end;

procedure TfrmSurveyForm.cbOptAvailClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbOptAvail.Checked = True then begin
   edResult9.Text := '10';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;

  if cbOptAvail.Checked = False then begin
   edResult9.Text := '';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;
end;

procedure TfrmSurveyForm.cbPerCusClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbPerCus.Checked = True then begin
   edResult12.Text := '10';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;

  if cbPerCus.Checked = False then begin
   edResult12.Text := '';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;
end;

procedure TfrmSurveyForm.cbQualityProdClick(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQualityProd.Checked = True then begin
   edResult10.Text := '10';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;

  if cbQualityProd.Checked = False then begin
   edResult10.Text := '';
   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /7;
  end;
end;

procedure TfrmSurveyForm.cbQuestion1_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion1_Answer.Text = 'Strongly Agree' then edResult1.Text :=  '10';
  if cbQuestion1_Answer.Text = 'Agree' then edResult1.Text  := '8';
  if cbQuestion1_Answer.Text = 'Neutral' then edResult1.Text  := '6';
  if cbQuestion1_Answer.Text = 'Disagree' then edResult1.Text  := '4';
  if cbQuestion1_Answer.Text = 'Strongly Disagree' then edResult1.Text  := '2';

  edConsTotal.Value := edResult1.Value + edResult2.Value + edResult3.Value +
  edResult4.Value + edResult5.Value;

  edConsAvg.Value := edConsTotal.Value /5;
end;

procedure TfrmSurveyForm.cbQuestion2_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion2_Answer.Text = 'Strongly Agree' then edResult2.Text :=  '10';
  if cbQuestion2_Answer.Text = 'Agree' then edResult2.Text  := '8';
  if cbQuestion2_Answer.Text = 'Neutral' then edResult2.Text  := '6';
  if cbQuestion2_Answer.Text = 'Disagree' then edResult2.Text  := '4';
  if cbQuestion2_Answer.Text = 'Strongly Disagree' then edResult2.Text  := '2';

  edConsTotal.Value := edResult1.Value + edResult2.Value + edResult3.Value +
  edResult4.Value + edResult5.Value;

  edConsAvg.Value := edConsTotal.Value /5;
end;

procedure TfrmSurveyForm.cbQuestion3_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion3_Answer.Text = 'Strongly Agree' then edResult3.Text  := '10';
  if cbQuestion3_Answer.Text = 'Agree' then edResult3.Text  := '8';
  if cbQuestion3_Answer.Text = 'Neutral' then edResult3.Text  := '6';
  if cbQuestion3_Answer.Text = 'Disagree' then edResult3.Text  := '4';
  if cbQuestion3_Answer.Text = 'Strongly Disagree' then edResult3.Text  := '2';

  edConsTotal.Value := edResult1.Value + edResult2.Value + edResult3.Value +
  edResult4.Value + edResult5.Value;

  edConsAvg.Value := edConsTotal.Value /5;
end;

procedure TfrmSurveyForm.cbQuestion4_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion4_Answer.Text = 'Strongly Agree' then edResult4.Text  := '10';
  if cbQuestion4_Answer.Text = 'Agree' then edResult4.Text  := '8';
  if cbQuestion4_Answer.Text = 'Neutral' then edResult4.Text  := '6';
  if cbQuestion4_Answer.Text = 'Disagree' then edResult4.Text  := '4';
  if cbQuestion4_Answer.Text = 'Strongly Disagree' then edResult4.Text  := '2';

  edConsTotal.Value := edResult1.Value + edResult2.Value + edResult3.Value +
  edResult4.Value + edResult5.Value;

  edConsAvg.Value := edConsTotal.Value /5;
end;

procedure TfrmSurveyForm.cbQuestion5_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion5_Answer.Text = 'Strongly Agree' then edResult5.Text  := '10';
  if cbQuestion5_Answer.Text = 'Agree' then edResult5.Text  := '8';
  if cbQuestion5_Answer.Text = 'Neutral' then edResult5.Text  := '6';
  if cbQuestion5_Answer.Text = 'Disagree' then edResult5.Text  := '4';
  if cbQuestion5_Answer.Text = 'Strongly Disagree' then edResult5.Text  := '2';

  edConsTotal.Value := edResult1.Value + edResult2.Value + edResult3.Value +
  edResult4.Value + edResult5.Value;

  edConsAvg.Value := edConsTotal.Value /5;
end;

procedure TfrmSurveyForm.cbQuestion6_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion6_Answer.Text = 'Strongly Agree' then edResult6.Text  := '10';
  if cbQuestion6_Answer.Text = 'Agree' then edResult6.Text  := '8';
  if cbQuestion6_Answer.Text = 'Neutral' then edResult6.Text  := '6';
  if cbQuestion6_Answer.Text = 'Disagree' then edResult6.Text  := '4';
  if cbQuestion6_Answer.Text = 'Strongly Disagree' then edResult6.Text  := '2';

   edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
   edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

   edCompanyAvg.Value := edCompanyTotal.Value /3;

end;

procedure TfrmSurveyForm.cbQuestion7_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion7_Answer.Text = 'Strongly Agree' then edResult7.Text  := '10';
  if cbQuestion7_Answer.Text = 'Agree' then edResult7.Text  := '8';
  if cbQuestion7_Answer.Text = 'Neutral' then edResult7.Text  := '6';
  if cbQuestion7_Answer.Text = 'Disagree' then edResult7.Text  := '4';
  if cbQuestion7_Answer.Text = 'Strongly Disagree' then edResult7.Text  := '2';

  edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
  edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

  edCompanyAvg.Value := edCompanyTotal.Value /3;
end;

procedure TfrmSurveyForm.cbQuestion8_AnswerPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if cbQuestion8_Answer.Text = 'Strongly Agree' then edResult8.Text  := '10';
  if cbQuestion8_Answer.Text = 'Agree' then edResult8.Text  := '8';
  if cbQuestion8_Answer.Text = 'Neutral' then edResult8.Text  := '6';
  if cbQuestion8_Answer.Text = 'Disagree' then edResult8.Text  := '4';
  if cbQuestion8_Answer.Text = 'Strongly Disagree' then edResult8.Text  := '2';

  edCompanyTotal.Value := edResult6.Value + edResult7.Value + edResult8.Value +
  edResult9.Value + edResult10.Value + edResult11.Value + edResult12.Value + edResult13.Value;

  edCompanyAvg.Value := edCompanyTotal.Value /3;
end;


procedure TfrmSurveyForm.dbBouncedPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.dbDateRecPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.dbDateResentPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.dbDateSentPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.dbOptOutPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.dbThirdAttemptPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSurveyForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
     if btnPost.Enabled then begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
  end;
end;

procedure TfrmSurveyForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;

end;

procedure TfrmSurveyForm.FormShow(Sender: TObject);
var sSql1 : String; bAllow : Boolean; sAllow : String;
begin
  inherited;
  Toolbar1.SetFocus;

//Job Info
  with dmProdSchedule.qryJobInfo do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View WHERE ID = '''+sJobID+''' ');
    Open;
  end;

//Survey Questions
  with dmProdSchedule.qrySurvey do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Survey WHERE JobID = '''+sJobID+''' ');
    Open;
  end;
 end;

procedure TfrmSurveyForm.memOptionalEnter(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

end.



