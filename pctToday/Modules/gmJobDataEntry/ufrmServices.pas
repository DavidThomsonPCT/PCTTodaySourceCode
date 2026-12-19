unit ufrmServices;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxCheckBox, cxDBEdit, cxGraphics, StdCtrls, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxMemo, cxLookAndFeels, cxLookAndFeelPainters, Data.DB,
  Data.Win.ADODB, Vcl.AppEvnts;

type
  TfrmServices = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlServices: TJvCaptionPanel;
    cbFinalTouchUp: TcxDBCheckBox;
    cbReturnTrip: TcxDBCheckBox;
    cbAppliancePanelMeasure: TcxDBCheckBox;
    cbAppliancePanelInstall: TcxDBCheckBox;
    cbWORegion: TcxDBComboBox;
    Label1: TLabel;
    cbKnobsPulls: TcxDBCheckBox;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickUp: TcxDBCheckBox;
    cbFarmhouse: TcxDBCheckBox;
    ADOStoredProc1: TADOStoredProc;
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    function GetNextWONumber(): Integer;
    procedure cbFinalTouchUpPropertiesEditValueChanged(Sender: TObject);
    procedure cbReturnTripPropertiesEditValueChanged(Sender: TObject);
    procedure cbAppliancePanelMeasurePropertiesEditValueChanged(
      Sender: TObject);
    procedure cbAppliancePanelInstallPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbKnobsPullsPropertiesEditValueChanged(Sender: TObject);
    procedure cbInstallFinishedFloorPropertiesEditValueChanged(Sender: TObject);
    procedure cbTrashPickUpPropertiesEditValueChanged(Sender: TObject);
    procedure cbFarmhousePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sJobNum, sPart, sNextWoNum, sDelivery, sInstall : String;
    bFinalTouchUp, bReturnTrip, bAppliancePanelMeasure, bAppliancePanelInstall, bKnobsPulls, bTrashPickUp : Boolean;
  end;

var
  frmServices: TfrmServices;

implementation
uses udmJobDataEntry, ufrmJobDataEntry, ugasBinder;

{$R *.dfm}

procedure TfrmServices.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmJobDataEntry.qryJobServices.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmServices.btnPostClick(Sender: TObject);
var
  sSql1, sRegion, sLoggedIn, sLoggedInBy, sSuper, sOffice, sCell : String;
begin
  inherited;
  Toolbar1.SetFocus;

  if cbWORegion.Text = '' then
  begin
    MessageDlg('You must assign a Work Order Region '+#13+#10+
               'before ordering services.', mtInformation, [mbOK], 0);
    Exit;
  end;

  //post selected Job Services
  with dmJobDataEntry.qryJobServices do
  begin
    FieldValues['JobID'] := sJobID;
    Post;
  end;

  //touch up and detail
  if ((bFinalTouchUp) and not (bKnobsPulls)) then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage, woComments) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''DP'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'', ''Touch-up and Detail'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //touch up and detail
  if ((bFinalTouchUp) and (bKnobsPulls)) then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage, woComments) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''DP'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'', ''Touch-up and Detail, Drill & Install Knobs and/or Pulls'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //return trip INSERT INTO WORKORDER
  if bReturnTrip then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''RT'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

// //return trip INSERT INTO REINSTATES
// if bReturnTrip then begin
//    //find project super, office phone and cell phone
//    with dmJobDataEntry.qrySearch do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT ProjectSuper, OfficePhone, CellPhone FROM PCJobData WHERE ID = '''+sJobID+''' ');
//      Open;
//      sSuper := frmJobDataEntry.VarNullToString(FieldValues['ProjectSuper']);
//      soffice:= frmJobDataEntry.VarNullToString(FieldValues['OfficePhone']);
//      sCell  := frmJobDataEntry.VarNullToString(FieldValues['CellPhone']);
//    end;
//    sLoggedIn   := DateToStr(Now);
//    sLoggedInBy := gasbinder.UserID;
//    //insert new workorder in workorder table
//    sSql1 := ' INSERT into REINSTATES (ProjectSuper, OfficePhone, CellPhone, jobnum, part, Sales_Class, JobID, ScheduleRequestDate, ScheduleRequestBy, Committed_Delivery_Date, Planned_Install_Date, InstallComments) ';
//    sSql1 := sSql1 + ' VALUES ('''+sSuper+''', '''+sOffice+''', '''+sCell+''', '''+sJobNum+''', '''+sPart+''', ''RT'', '''+sJobID+''', '''+sLoggedIn+''', '''+sLoggedInBy+''', '''+sDelivery+''', '''+sInstall+''', '''+memRTDetails.Text+''') ';
//    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
//    dmJobDataEntry.ADOCommand1.Execute;
// end;

  //appliance panel measure
  if bAppliancePanelMeasure then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''APM'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //appliance panel install
  if bAppliancePanelInstall then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''API'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //Trash Pick up
  if bTrashPickUp then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''TPU'','''+sRegion+''',GETDATE(), '''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmServices.cbAppliancePanelInstallPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbAppliancePanelInstall.Checked = True then
  begin
    bAppliancePanelInstall  := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmServices.cbAppliancePanelMeasurePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbAppliancePanelMeasure.Checked = True then
  begin
    bAppliancePanelMeasure  := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmServices.cbFarmhousePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmServices.cbFinalTouchUpPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbFinalTouchup.Checked = True then
  begin
    bFinalTouchUp         := True;
    cbKnobsPulls.Enabled  := True;
  end else begin
    cbKnobsPulls.Enabled := False;
    cbKnobsPulls.Checked := False;
  end;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmServices.cbInstallFinishedFloorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbInstallFinishedFloor.Checked then
  begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmServices.cbKnobsPullsPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if cbKnobsPulls.Checked = True then
  begin
    bKnobsPulls       := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmServices.cbReturnTripPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if cbReturnTrip.Checked = True then
  begin
    bReturnTrip       := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;

end;

procedure TfrmServices.cbTrashPickUpPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if cbTrashPickup.Checked then
  begin
    bTrashPickUp      := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

function TfrmServices.GetNextWONumber: Integer;
var
  sp: TADOStoredProc;
  Msgs: TStringList;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmJobDataEntry.dbJobDataEntry;
      ProcedureName := 'spGetNextWONumber';
      with Parameters.AddParameter do
      begin
        Name := '@RETURN_VALUE';
        Direction := pdReturnValue;
        DataType := ftInteger;
        Value := 0;
      end;

      try
        ExecProc;
        // The procedure returns a -1 if an error occurs.
        Result := Parameters.ParamByName('@RETURN_VALUE').Value;
      except
        on E: Exception do
        begin
          raise Exception.Create('Cannot generate new WO# '+
            ' Error: ' + E.Message);
          Result := -1;
        end;
      end;
    finally
      sp.Free;
    end;
  end;
end;

procedure TfrmServices.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;

end;

procedure TfrmServices.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmJobDataEntry.qryJobServices do begin
    Close;
    sql.Clear;
    sql.add('SELECT *');
    sql.add('FROM JobServices WHERE JobID = ''' + sJobID + '''');
    Open;
  end;

  if cbWORegion.Text <> '' then cbWORegion.Enabled := False else cbWORegion.Enabled := True;
//  if cbFinalTouchUp.Checked = True then cbFinalTouchUp.Enabled := False else cbFinalTouchUp.Enabled := True;
//  if cbReturnTrip.Checked = True then cbReturnTrip.Enabled := False else cbReturnTrip.Enabled := True;
  if cbAppliancePanelMeasure.Checked = True then cbAppliancePanelMeasure.Enabled := False else cbAppliancePanelMeasure.Enabled := True;
  if cbAppliancePanelInstall.Checked = True then cbAppliancePanelInstall.Enabled := False else cbAppliancePanelInstall.Enabled := True;
//  cbKnobsPulls.Enabled := False;

  bFinalTouchUp           := False;
  bReturnTrip             := False;
  bAppliancePanelMeasure  := False;
  bAppliancePanelInstall  := False;
  bKnobsPulls             := False;
  bTrashPickup            := False;
end;

end.
