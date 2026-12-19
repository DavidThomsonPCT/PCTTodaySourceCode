unit ufrmSampleRequest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxMemo, cxCurrencyEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, cxTextEdit, cxMaskEdit, cxControls, cxContainer,
  cxEdit, cxLabel, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxDBEdit, DBCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvDBCheckBox, DB, ADODB, cxCheckBox,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, dxUIAClasses;

type
  TfrmSampleRequest = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnPrint: TToolButton;
    ToolButton3: TToolButton;
    pnlRequest: TJvCaptionPanel;
    dsPCJobData: TDataSource;
    qryPCJobData: TADOQuery;
    Label2: TLabel;
    Label1: TLabel;
    lblLoggedInDate: TLabel;
    lblLoggedInBy: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lcDoorStyle: TcxDBLookupComboBox;
    lcWoodType: TcxDBLookupComboBox;
    memComments: TcxDBMemo;
    dbRequestDate: TcxDBDateEdit;
    edRequestBy: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobNum: TcxDBTextEdit;
    lblPart: TcxLabel;
    gbGlazingType: TDBRadioGroup;
    gbGlazingColor: TDBRadioGroup;
    gbDistressing: TGroupBox;
    cbDistressingWH: TcxDBCheckBox;
    cbDistressingGouge: TcxDBCheckBox;
    cbDistressingDent: TcxDBCheckBox;
    cbDistressingRub: TcxDBCheckBox;
    cbDistressingKO: TcxDBCheckBox;
    cbDistressingCracks: TcxDBCheckBox;
    cbDistressingHoned: TcxDBCheckBox;
    edJobName: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    dbCustExpectedDelivery: TcxDBDateEdit;
    Label8: TLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogNextFollowUp: TcxGridDBColumn;
    gvMasterChangeLogCommit7: TcxGridDBColumn;
    gvMasterChangeLogSite7: TcxGridDBColumn;
    gvMasterChangeLogServices: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    dsCCMain: TDataSource;
    qryCCMain: TADOQuery;
    qryNextPart: TADOQuery;
    dsNextPart: TDataSource;
    qryWoodType: TADOQuery;
    dsWoodType: TDataSource;
    dsDoorStyle: TDataSource;
    qryDoorStyle: TADOQuery;
    dsApproval: TDataSource;
    qryApproval: TADOQuery;
    cmdADO: TADOCommand;
    qryChangelog: TADOQuery;
    dsChangelog: TDataSource;
    lcCustomColor: TcxDBLookupComboBox;
    Label9: TLabel;
    qryCustomColor: TADOQuery;
    dsCustomColor: TDataSource;
    edPart: TcxDBTextEdit;
    qryDateSearch: TADOQuery;
    dsDateSearch: TDataSource;
    cbFinishCategory: TcxDBComboBox;
    cxDBCheckBox1: TcxDBCheckBox;
    gvMasterChangeLogFollowUpDate: TcxGridDBColumn;
    gvMasterChangeLogDeliveryStatus: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure btnPostClick(Sender: TObject);
    procedure dbCustExpectedDeliveryPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    sCalcInst, sCalcMfg : string;
  public
    { Public declarations }
    iJobID, iNewJobID, iNewPart, iCCID, iCAID : integer;
    sCaller, sNow, sDoorStyle, sWoodType, sFinishColor, sComments, sJobnum, sPart, sWoodTypeFinal : string;
  end;
var
  frmSampleRequest: TfrmSampleRequest;
implementation

{$R *.dfm}
uses udmCustomFinishes, ugasbinder;

procedure TfrmSampleRequest.btnPostClick(Sender: TObject);
begin
  //inherited;

  sNow := DateToStr(Date);

  if qryPCJobData.State in [dsInsert] then
  begin

   qryPCJobData.fieldvalues['part'] := edPart.Text;
   qryPCJobData.fieldvalues['Sales_Class'] := 'Add';
   qryPCJobData.fieldvalues['Contractor'] := 'Precision Cabinets';
   qryPCJobData.fieldvalues['Construction_Type'] := 'Samples';
   qryPCJobData.fieldvalues['Installed'] := 'N';
   qryPCJobData.fieldvalues['Job_Location'] := 'Will Call';
   qryPCJobData.fieldvalues['Sales_Initial'] := 'PT';
   qryPCJobData.fieldvalues['Department'] := 'Samples';
//   qryPCJobData.fieldvalues['Site_Ready_Date'] := dbCustExpectedDelivery.Text;
//   qryPCJobData.fieldvalues['Committed_Delivery_Date'] := dbCustExpectedDelivery.Text;
//   qryPCJobData.fieldvalues['Planned_Install_Date'] := sCalcInst;
//   qryPCJobData.fieldvalues['Mfg_Start'] := sCalcMfg;
//   qryPCJobData.fieldvalues['Finalized_Sales'] := sNow;
//   qryPCJobData.fieldvalues['Deposit_Received'] := sNow;
   qryPCJobData.fieldvalues['Finalized_Sales_Amount'] := '0';
   qryPCJobData.fieldvalues['LF_SIZE_FINAL'] := '0';

   if lcWoodType.Text = 'Clear Alder' then sWoodTypeFinal := 'Ald';
   if lcWoodType.Text = 'Beech' then sWoodTypeFinal := 'Beech';
   if lcWoodType.Text = 'Cherry' then sWoodTypeFinal := 'C';
   if lcWoodType.Text = 'Knotty Alder' then sWoodTypeFinal := 'Kald';
   if lcWoodType.Text = 'Maple' then sWoodTypeFinal := 'M';
   if lcWoodType.Text = 'Oak' then sWoodTypeFinal := 'O';
   if lcWoodType.Text = 'Paint Grade' then sWoodTypeFinal := 'PG';
   if lcWoodType.Text = 'Walnut' then sWoodTypeFinal := 'W';

   qryPCJobData.fieldvalues['Wood_Type_Final'] := sWoodTypeFinal;

   qryPCJobData.fieldvalues['Green_Folder_Completed'] := sNow;
   qryPCJobData.fieldvalues['Finish_Type'] := 'CC #'+ VarToStr(qryCCMain.FieldValues['PCT_CC_Num']);

   qryPCJobData.Post;
   iNewJobID := qryPCJobData.fieldbyName('ID').AsInteger;
  end;

  if qryChangelog.State in [dsInsert, dsEdit] then
  begin

    qryChangelog.FieldByName('JobID').Value := IntToStr(iNewJobID);
    qryChangelog.FieldValues['LogInDate'] := sNow;
    qryChangelog.FieldValues['LoggedInBy'] := gasbinder.UserID;
    qryChangelog.FieldValues['Services'] := 'Will Call';

    qryChangelog.Post; //not sure why, but won't post values from grid unless fieldvalues manually set
  end;

  if qryApproval.State in [dsInsert, dsEdit] then
  begin
    qryApproval.FieldValues['CC_ID'] := qryCCMain.FieldValues['CC_ID'];
    qryApproval.FieldValues['SampleType'] := 'Sample';
    qryApproval.FieldValues['ConstructionStyle'] := 'Sample';
    qryApproval.FieldValues['JobID'] := IntToStr(iNewJobID);
    qryApproval.Post;
  end;
  if sCaller = 'INSERT' then
  begin
    with cmdADO do
    begin
      CommandText := 'INSERT INTO CustomTeamLog (JobNum, bidtype, loggedin) VALUES ('+qryPCJobData.FieldByName('ID').AsString+',''Samples'','''+sNow+''') ';
      Execute;
    end;
  end;
  self.Close;
end;

procedure TfrmSampleRequest.dbCustExpectedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  //inherited;
  if dbCustExpectedDelivery.Text <> '' then
  begin

  with qryDateSearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(7) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+dbCustExpectedDelivery.Text+''')) ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sCalcMfg := FieldValues['CalendarDays'];
  end;

    qryChangelog.Insert;
    qryChangelog.FieldByName('SiteReady').Value := DisplayValue;
    qryChangelog.FieldByName('CommittedDelivery').Value := DisplayValue;
    qryChangelog.FieldByName('MfgStart').AsDateTime := StrToDate(sCalcMfg);

    qryChangelog.FieldByName('LogInDate').AsDateTime := Now;
    qryChangelog.FieldByName('LoggedInBy').Value := gasbinder.userid;
    qryChangelog.FieldByName('Contact').Value := 'SYSTEM';

  end;
end;

procedure TfrmSampleRequest.FormCreate(Sender: TObject);
begin
//  FormRev := '0.0o';
  //inherited;

end;

procedure TfrmSampleRequest.FormShow(Sender: TObject);
begin
  //inherited;
  LoadData;
  if sPart <> '' then sJobNum := sJobNum+'-'+sPart;
  frmSampleRequest.Caption := 'Door Sample for Job #' +sJobNum;
end;

procedure TfrmSampleRequest.LoadData;
begin
  //inherited;

  qryWoodType.Close;
  qryWoodType.Open;

  qryDoorStyle.Close;
  qryDoorStyle.Open;

  qryChangelog.Close;
  qryChangelog.Parameters.ParamByName('sJobID').Value := IntToStr(iJobID);
  qryChangelog.Open;

  qryCustomColor.Close;
  qryCustomColor.Open;

  with qryCCMain do
  begin
    Close;
    Parameters.ParamByName('sCCID').Value := iCCID;
    Open;
  end;
  //Determine whether insert or edit
  if sCaller = 'INSERT' then
  begin

  qryNextPart.Close;
  qryNextPart.Open;
  with qryPCJobData do
    begin
      Close;
      Open;
      Insert;
      Fieldvalues['JobNum'] := 999;
      FieldValues['Part'] := qryNextPart.FieldByName('NewPart').AsString;
    end;
//  with qryPartLookup do
//  begin
//    qryPartLookup.Close;
//    qryPartLookup.Parameters.ParamByName('sJobNum').Value := '999'; //Pull current samples job number
//    qryPartLookup.Open;
//    while not Eof do begin
//      lcPart.Properties.Items.Add(FieldByName('Part').AsString);
//      Next;
//    end;
//    lcPart.Properties.Items.Add(IntToStr(iNewPart));
//   end;

    with qryApproval do
    begin
      Close;
      Open;
      Insert;
    end;
    lcDoorStyle.Text := sDoorStyle;

  end
  else begin   //editing
    with qryPCJobData do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM pcJobData WHERE ID = '+IntToStr(iJobID)+' ');
        Open;
      end;

    with qryApproval do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM CC_CustomerApproval WHERE CA_ID = '+IntToStr(iCAID)+' ' );
      Open;
    end;
    edJobNum.Enabled := False;
    cbFinishCategory.Enabled := False;
    lcWoodType.Enabled := False;
    gbGlazingType.Enabled := False;
    gbGlazingColor.Enabled := False;

    cbDistressingWH.Enabled := False;
    cbDistressingGouge.Enabled := False;
    cbDistressingKO.Enabled := False;
    cbDistressingDent.Enabled := False;
    cbDistressingRub.Enabled := False;
    cbDistressingCracks.Enabled := False;
    cbDistressingHoned.Enabled := False;
  end;

  if edRequestBy.Text = '' then
  begin
    dbRequestDate.Date := Now;
    edRequestBy.Text := gasbinder.UserID;
  end;
end;

end.
