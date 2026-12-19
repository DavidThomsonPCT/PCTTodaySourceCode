unit ufrmProductionJobsDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Datasnap.DBClient, Datasnap.Provider,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.UITypes,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxLabel, cxDBEdit, cxCurrencyEdit, cxClasses, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxCalendar,
  cxTextEdit, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, cxDBData, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxEditRepositoryItems, dxScrollbarAnnotations, Vcl.AppEvnts,
  cxCheckBox, cxImageComboBox, dxBarBuiltInMenu, cxPC, dxmdaset, cxProgressBar,
  dxUIAClasses, Vcl.Grids, Vcl.DBGrids;

type
  TfrmProductionJobsDataEntry = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    pnlImport: TJvCaptionPanel;
    datJobData: TADODataSet;
    dspJobData: TDataSetProvider;
    cdsJobData: TClientDataSet;
    dsJobData: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    qrySalesRep: TADODataSet;
    dsSalesRep: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    cxEditRepository1: TcxEditRepository;
    repoDeliveryQualifier: TcxEditRepositoryComboBoxItem;
    qryJobExists: TADODataSet;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    qryProjectTypes: TADODataSet;
    dsProjectTypes: TDataSource;
    pcImport: TcxPageControl;
    tsGrid: TcxTabSheet;
    tsImport: TcxTabSheet;
    grd: TcxGrid;
    tvCreateJobs: TcxGridDBTableView;
    tvCreateJobsJobNum: TcxGridDBColumn;
    tvCreateJobsLot_Num: TcxGridDBColumn;
    tvCreateJobsStreet_Num: TcxGridDBColumn;
    tvCreateJobsStreet_Name: TcxGridDBColumn;
    lvCreateJobs: TcxGridLevel;
    mDetails: TMemo;
    btnImport: TButton;
    tvCreateJobsPlan: TcxGridDBColumn;
    qryProjects: TADODataSet;
    dsProjects: TDataSource;
    tvCreateJobsElevation: TcxGridDBColumn;
    tvCreateJobsLayout: TcxGridDBColumn;
    tvCreateJobsLF_Size: TcxGridDBColumn;
    tvCreateJobsSalesAmount: TcxGridDBColumn;
    mHeader: TMemo;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Projects1: TMenuItem;
    tvCreateJobsFinalizedSalesAmount: TcxGridDBColumn;
    tvCreateJobsRelease: TcxGridDBColumn;
    tvCreateJobsBuildingNumber: TcxGridDBColumn;
    qryPlans: TADODataSet;
    tvCreateJobspd_ConstructionReleaseDate: TcxGridDBColumn;
    tvCreateJobspd_BuildSequence: TcxGridDBColumn;
    qryPlanAmendments: TADODataSet;
    cmdInsertJobs: TADOCommand;
    pcMode: TcxPageControl;
    tsInsert: TcxTabSheet;
    pnlInsert: TJvCaptionPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label10: TLabel;
    Label18: TLabel;
    Label4: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label5: TLabel;
    edtBuyer: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtSalesDate: TcxDBDateEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    cbContractor: TcxDBLookupComboBox;
    edtDesigner: TcxDBTextEdit;
    edtProjectManager: TcxDBTextEdit;
    gbProductLines: TGroupBox;
    cbAppliances: TcxCheckBox;
    cbFlooring: TcxCheckBox;
    cbDesign: TcxCheckBox;
    cbWindows: TcxCheckBox;
    cbSolidSurface: TcxCheckBox;
    cbCity: TcxDBLookupComboBox;
    cbProjectID: TcxDBLookupComboBox;
    cbSalesReps: TcxDBLookupComboBox;
    cbInstall: TcxDBImageComboBox;
    edtSalesRep: TcxTextEdit;
    edtProjectType: TcxTextEdit;
    edtNumberOfUnits: TcxDBCurrencyEdit;
    tsUpdate: TcxTabSheet;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    edtupdNumberOfUnits: TcxDBCurrencyEdit;
    edtContractor: TcxDBTextEdit;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edtBidType: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    tvCreateJobsExists: TcxGridDBColumn;
    qryUpdateJobs: TADODataSet;
    dspUpdateJobs: TDataSetProvider;
    cdsUpdateJobs: TClientDataSet;
    lbMode: TLabel;
    dsPlans: TDataSource;
    dsPlanAmendments: TDataSource;
    tvCreateJobsJobName: TcxGridDBColumn;
    tsCustom: TcxTabSheet;
    JvCaptionPanel2: TJvCaptionPanel;
    mColumns: TdxMemData;
    dsColumns: TDataSource;
    mColumnsJobNum: TBooleanField;
    mColumnsBuildingNumber: TBooleanField;
    mColumnsLotNumber: TBooleanField;
    mColumnsPlan: TBooleanField;
    mColumnsElevation: TBooleanField;
    mColumnsArchLayout: TBooleanField;
    mColumnsRelease: TBooleanField;
    mColumnsStreetNumber: TBooleanField;
    mColumnsStreetName: TBooleanField;
    mColumnsLFSold: TBooleanField;
    mColumnsSalesAmount: TBooleanField;
    mColumnsFinalizedAmount: TBooleanField;
    mColumnsReleaseDate: TBooleanField;
    mColumnsBuildSequence: TBooleanField;
    mColumnsContractAmendment: TBooleanField;
    mColumnsCabinetDrawing: TBooleanField;
    mColumnsCabOptionsVer: TBooleanField;
    mColumnsAppSinkCTVer: TBooleanField;
    tvColumns: TcxGridDBTableView;
    lvColumns: TcxGridLevel;
    grdColumns: TcxGrid;
    tvColumnsRecId: TcxGridDBColumn;
    tvColumnsJobNum: TcxGridDBColumn;
    tvColumnsBuildingNumber: TcxGridDBColumn;
    tvColumnsLotNumber: TcxGridDBColumn;
    tvColumnsPlan: TcxGridDBColumn;
    tvColumnsElevation: TcxGridDBColumn;
    tvColumnsArchLayout: TcxGridDBColumn;
    tvColumnsRelease: TcxGridDBColumn;
    tvColumnsStreetNumber: TcxGridDBColumn;
    tvColumnsStreetName: TcxGridDBColumn;
    tvColumnsLFSold: TcxGridDBColumn;
    tvColumnsSalesAmount: TcxGridDBColumn;
    tvColumnsFinalizedAmount: TcxGridDBColumn;
    tvColumnsReleaseDate: TcxGridDBColumn;
    tvColumnsBuildSequence: TcxGridDBColumn;
    cmdUpdateCustom: TADOCommand;
    cdsJobDataID: TBCDField;
    cdsJobDataJobNum: TFloatField;
    cdsJobDataPart: TWideStringField;
    cdsJobDataLot_Num: TWideStringField;
    cdsJobDataContractorID: TIntegerField;
    cdsJobDataProjectID: TIntegerField;
    cdsJobDataSales_Initial: TWideStringField;
    cdsJobDataJob_Name: TWideStringField;
    cdsJobDataJob_Location: TWideStringField;
    cdsJobDataBuyer: TWideStringField;
    cdsJobDataOwner: TWideStringField;
    cdsJobDataApproved_Sales: TDateTimeField;
    cdsJobDataFinalized_Sales_Amount: TBCDField;
    cdsJobDataCommitted_Delivery_Qualifier: TWideStringField;
    cdsJobDatapd_pctPM: TWideStringField;
    cdsJobDatapd_pctDES: TWideStringField;
    cdsJobDatapd_Plan: TWideStringField;
    cdsJobDataElevation: TWideStringField;
    cdsJobDatapd_BuildSequence: TFloatField;
    cdsJobDatapd_Release: TIntegerField;
    cdsJobDataLayout: TWideStringField;
    cdsJobDataLF_Size: TFloatField;
    cdsJobDataSales_Amount: TBCDField;
    cdsJobDataInstall: TWideStringField;
    cdsJobDataCustomTeamLogID: TBCDField;
    cdsJobDataCustomTeamLogJobID: TBCDField;
    cdsJobDataloggedin: TDateTimeField;
    cdsJobDatabidtype: TWideStringField;
    cdsJobDataSuitePOBox: TWideStringField;
    cdsJobDataStreet_Num: TWideStringField;
    cdsJobDataStreet_Name: TWideStringField;
    cdsJobDataState: TWideStringField;
    cdsJobDataZip: TWideStringField;
    cdsJobDataNumber_Of_Units: TFloatField;
    cdsJobDataBuildingNumber: TStringField;
    cdsJobDatapd_ConstructionReleaseDate: TDateTimeField;
    cdsJobDatapd_PricingRev: TWideStringField;
    cdsJobDataCabOptionsVersion: TStringField;
    cdsJobDataAppSinkCTVersion: TStringField;
    cdsJobDataExists: TBooleanField;
    qryGarageLayOut: TADODataSet;
    cdsJobDataTarget_Finalized_Amount: TBCDField;
    lblHasPCO: TLabel;
    edtHasPCO: TcxTextEdit;
    qryHasPCO: TADODataSet;
    qryGetPCOID: TADODataSet;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cdsJobDataCalcFields(DataSet: TDataSet);
    procedure mDetailsChange(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
    procedure cbContractorPropertiesChange(Sender: TObject);
    procedure Projects1Click(Sender: TObject);
    procedure cdsJobDataNewRecord(DataSet: TDataSet);
    procedure tvCreateJobsPlanStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsAppSinkCTVersionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsCabOptionsVersionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobspd_PricingRevStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobspd_BuildSequenceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobspd_ConstructionReleaseDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsFinalizedSalesAmountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsSalesAmountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsLF_SizeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsStreet_NameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsStreet_NumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsReleaseStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsLayoutStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsElevationStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsLot_NumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCreateJobsBuildingNumberStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbProjectIDPropertiesChange(Sender: TObject);
    procedure tvCreateJobsJobNumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvColumnsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbProjectIDPropertiesCloseUp(Sender: TObject);
  private
    FLotsCreated, FExists: boolean;
    FUpdateMode: String;
    FPCOID: integer;
    procedure CreateLots();
    function JobNumExists(const aJobNum: integer): Boolean;
    procedure SaveJobData;
    function ValidData: boolean;
    procedure GetJobInfo(const aJobNum: integer);
    function GetGarageLocation(const aLayout: String): String;
    function HasPCO(const aPRojectName: String): boolean;
    function GetPCOID(const aPRojectName: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property UpdateMode: String read FUpdateMode write FUpdateMode;
  end;

var
  frmProductionJobsDataEntry: TfrmProductionJobsDataEntry;

implementation

uses uGasBinder, udmProductionJobsDataEntry, ufrmProjects;

{$R *.dfm}

procedure TfrmProductionJobsDataEntry.acCancelExecute(Sender: TObject);
begin
  inherited;
  cdsJobData.CancelUpdates;
  cdsJobData.EmptyDataSet;
  cdsJobData.Close;
  cdsJobData.Open;

  ToolBar1.SetFocus;

  cbAppliances.Checked := False;
  cbSolidSurface.Checked := False;
  cbFlooring.Checked := False;
  cbDesign.Checked := False;
  cbWindows.Checked := False;

  FLotsCreated := False;
  FExists := False;

  mDetails.Lines.Clear;
end;

procedure TfrmProductionJobsDataEntry.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsJobData.State in [dsInsert, dsEdit] then cdsJobData.Post;

  if FUpdateMode = 'Insert' then
  begin
    cdsJobData.First;
    while not cdsJobData.eof do
    begin
      if JobNumExists(cdsJobData.FieldByName('JobNum').AsInteger) then
      begin
        MessageDlg('Job #: '+cdsJobData.FieldByName('JobNum').AsString+' already exists. Cannot Import.', mtWarning, [mbOK], 0);
        Exit;
      end;
      cdsJobData.Next;
    end;
  end;

  if ValidData then
  begin
    SaveJobData;
    acCancel.Execute;
  end;
end;

procedure TfrmProductionJobsDataEntry.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if (cdsJobData.Active) then
  begin
    acSave.Enabled := cdsJobData.Active and
      ((cdsJobData.ChangeCount > 0) or (cdsJobData.State in [dsEdit, dsInsert])) and
      FLotsCreated;
    acCancel.Enabled := acSave.Enabled;
  end;
end;

procedure TfrmProductionJobsDataEntry.btnImportClick(Sender: TObject);
var
  I, J, C, iColumnsCount: Integer;
  sl, slJobs: TStringList;
  iContractorID, iProjectID, iFirstJobNum: Integer;
  sSalesInitial, sSalesAmount, sFinalAmount, sAmount: String;
  sJobLocation, sBuyer, sOwner: String;
  spctPM, spctDES: String;
  sbidtype, sSuitePOBox: String;
  sState, sZip, sInstall, sApprovedSales, sNumberOfUnits : String;
  A: Integer;
  B: Integer;
begin
  if FUpdateMode = 'Insert' then
  begin
    if Length(cbContractor.Text) = 0 then
    begin
      MessageDlg('Please enter a Contractor.', mtError, [mbOK], 0);
      exit;
    end;

    if Length(cbProjectID.Text) = 0 then
    begin
      MessageDlg('Please enter a Project.', mtError, [mbOK], 0);
      exit;
    end;
    tvCreateJobsJobName.Visible := True;
  end;

  if FUpdateMode = 'Custom' then
  begin
    if mColumns.State in [dsEdit, dsinsert] then mColumns.Post;
    mColumns.First;
    for C := 1 to mColumns.FieldCount - 1 do
    begin
      if mColumns.Fields[C].AsBoolean then
      begin
        Inc(iColumnsCount);
        mColumns.Fields[C].Tag := iColumnsCount;
      end;
    end;
  end;

  if mDetails.Lines.Count = 0 then
  begin
    MessageDlg('Nothing to Import.', mtInformation, [mbOK], 0);
    exit;
  end
  else
  begin
    Screen.Cursor := crSQLWait;
    cdsJobData.DisableControls;

    sl := TStringList.Create;
    sl.Delimiter := CHR(9);
    sl.StrictDelimiter := True;
    slJobs := TStringList.Create;

    iContractorID := cdsJobData.FieldByName('ContractorID').AsInteger;
    iProjectID := cdsJobData.FieldByName('ProjectID').AsInteger;
    sSalesInitial := edtSalesRep.Text;
    sJobLocation := cdsJobData.FieldByName('Job_Location').AsString;
    sBuyer := cdsJobData.FieldByName('Buyer').AsString;
    sOwner := cdsJobData.FieldByName('Owner').AsString;
    if not(cdsJobData.FieldByName('Approved_Sales').IsNull) then sApprovedSales := cdsJobData.FieldByName('Approved_Sales').AsString;
    spctPM := cdsJobData.FieldByName('pd_pctPM').AsString;
    spctDES := cdsJobData.FieldByName('pd_pctDES').AsString;
    sbidtype := edtProjectType.Text;
    sSuitePOBox := cdsJobData.FieldByName('SuitePOBox').AsString;
    sState := cdsJobData.FieldByName('State').AsString;
    sZip := cdsJobData.FieldByName('Zip').AsString;
    sInstall := cdsJobData.FieldByName('Install').AsString;
    sNumberOfUnits := cdsJobData.FieldByName('Number_Of_Units').AsString;

    cdsJobData.Close;
    cdsJobData.Open;

    mDetails.Lines.BeginUpdate;

    for I := 0 to mDetails.Lines.Count - 1 do
    begin
      Application.ProcessMessages;
      sl.DelimitedText := mDetails.Lines[I];
      if Length(Trim(sl.Strings[0])) = 0 then continue;
      if Length(StringReplace(sl.Strings[0],',','',[rfReplaceAll])) > 6 then
      begin
        MessageDlg('Job # cannot be greater than 999999.', mtWarning, [mbOK], 0);
        cdsJobData.EnableControls;
        mDetails.Lines.EndUpdate;
        Screen.Cursor := crDefault;
        exit;
      end;

      cdsJobData.Append;
      cdsJobData.FieldByName('JobNum').AsString := StringReplace(sl.Strings[0],',','',[rfReplaceAll]);

      slJobs.Append(cdsJobData.FieldByName('JobNum').AsString);
      if I = 0 then iFirstJobNum := cdsJobData.FieldByName('JobNum').AsInteger;

      if (FUpdateMode = 'Insert') or (FUpdateMode = 'Update') then
      begin
        if Length(sl.Strings[1]) > 0 then
          cdsJobData.FieldByName('BuildingNumber').AsString := sl.Strings[1]
        else
          cdsJobData.FieldByName('BuildingNumber').Clear;

        cdsJobData.FieldByName('Lot_Num').AsString := sl.Strings[2];
        if sl.Count > 3 then cdsJobData.FieldByName('pd_Plan').AsString := sl.Strings[3];
        if sl.Count > 4 then cdsJobData.FieldByName('Elevation').AsString := sl.Strings[4];
        if sl.Count > 5 then cdsJobData.FieldByName('Layout').AsString := sl.Strings[5];
        if sl.Count > 6 then cdsJobData.FieldByName('pd_Release').AsString := sl.Strings[6];
        if sl.Count > 7 then cdsJobData.FieldByName('Street_Num').AsString := sl.Strings[7];
        if sl.Count > 8 then cdsJobData.FieldByName('Street_Name').AsString := sl.Strings[8];
        if sl.Count > 9 then cdsJobData.FieldByName('LF_Size').AsString := sl.Strings[9];
        if sl.Count > 10 then
        begin
          sSalesAmount := StringReplace(sl.Strings[10],'$','',[rfReplaceAll]);
          sSalesAmount := StringReplace(sSalesAmount,',','',[rfReplaceAll]);
          cdsJobData.FieldByName('Sales_Amount').AsCurrency := StrToFloatDef(sSalesAmount ,0.0);
        end;

        if sl.Count > 11 then
        begin
          sFinalAmount := StringReplace(sl.Strings[11],'$','',[rfReplaceAll]);
          sFinalAmount := StringReplace(sFinalAmount,',','',[rfReplaceAll]);
          cdsJobData.FieldByName('Target_Finalized_Amount').AsCurrency := StrToFloatDef(sFinalAmount ,0.0);
        end;

        if (sl.Count > 12) and (Length(sl.Strings[12]) > 0) then cdsJobData.FieldByName('pd_ConstructionReleaseDate').AsDateTime := StrToDate(sl.Strings[12]);
        if sl.Count > 13 then cdsJobData.FieldByName('pd_BuildSequence').AsString := sl.Strings[13];
      end
      else
      begin

        if iColumnsCount <> sl.Count then
        begin
          MessageDlg('Number of Columns checked does not match Imported data.', mtError, [mbOK], 0);
          exit;
        end;

        for A := 1 to sl.Count - 1 do
        begin
          for B := 1 to mColumns.FieldCount do
          begin
            if mColumns.Fields[B].Tag = (A + 1) then
            begin
              if ContainsText(sl.Strings[A],'$') then
              begin
                sAmount := StringReplace(sl.Strings[A],'$','',[rfReplaceAll]);
                sAmount := StringReplace(sAmount,',','',[rfReplaceAll]);
                cdsJobData.FieldByName(mColumns.Fields[B].FieldName).AsString := sAmount;
                end
              else
                cdsJobData.FieldByName(mColumns.Fields[B].FieldName).AsString := sl.Strings[A];
              break;
            end;
          end;
        end;
      end;

      if (FUpdateMode = 'Update') or (FUpdateMode = 'Custom') then
      begin
        GetJobInfo(StrToIntDef(cdsJobData.FieldByName('JobNum').AsString,0));

        iContractorID := qryJobInfo.FieldByName('ContractorID').AsInteger;
        iProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
        sSalesInitial := qryJobInfo.FieldByName('Sales_Initial').AsString;
        sJobLocation := qryJobInfo.FieldByName('Job_Location').AsString;
        sBuyer := qryJobInfo.FieldByName('Buyer').AsString;
        sOwner := qryJobInfo.FieldByName('Owner').AsString;
        if not(qryJobInfo.FieldByName('Approved_Sales').IsNull) then sApprovedSales := qryJobInfo.FieldByName('Approved_Sales').AsString;
        spctPM := qryJobInfo.FieldByName('pd_pctPM').AsString;
        spctDES := qryJobInfo.FieldByName('pd_pctDES').AsString;
        sbidtype := qryJobInfo.FieldByName('bidtype').AsString;
        sSuitePOBox := qryJobInfo.FieldByName('SuitePOBox').AsString;
        sState := qryJobInfo.FieldByName('State').AsString;
        sZip := qryJobInfo.FieldByName('Zip').AsString;
        sInstall := qryJobInfo.FieldByName('Install').AsString;
        sNumberOfUnits := qryJobInfo.FieldByName('Number_Of_Units').AsString;
      end;


      cdsJobData.FieldByName('ContractorID').AsInteger := iContractorID;
      cdsJobData.FieldByName('ProjectID').AsInteger := iProjectID;
      cdsJobData.FieldByName('Sales_Initial').AsString := sSalesInitial;
      cdsJobData.FieldByName('Job_Name').AsString := sOwner+' - Lot # '+ cdsJobData.FieldByName('Lot_Num').AsString;
      cdsJobData.FieldByName('Job_Location').AsString := sJobLocation;
      cdsJobData.FieldByName('Buyer').AsString := sBuyer;
      cdsJobData.FieldByName('Owner').AsString := sOwner;
      if Length(sApprovedSales) > 0 then
        cdsJobData.FieldByName('Approved_Sales').AsDateTime := StrToDate(sApprovedSales);
      cdsJobData.FieldByName('pd_pctPM').AsString := spctPM;
      cdsJobData.FieldByName('pd_pctDES').AsString := spctDES;
      cdsJobData.FieldByName('bidtype').AsString := sbidtype;
      cdsJobData.FieldByName('SuitePOBox').AsString := sSuitePOBox;
      cdsJobData.FieldByName('State').AsString := sState;
      cdsJobData.FieldByName('Zip').AsString := sZip;
      cdsJobData.FieldByName('Install').AsString := sInstall;
      cdsJobData.FieldByName('Number_Of_Units').AsString := sNumberOfUnits;

      cdsJobData.Post;
    end;
    mDetails.Lines.EndUpdate;
    sl.Free;
  end;

//  if FUpdateMode then
  if (FUpdateMode = 'Update') or (FUpdateMode = 'Custom') then
  begin
    GetJobInfo(iFirstJobNum);

    cdsUpdateJobs.Close;
    qryUpdateJobs.Parameters.ParamByName('JobList').Value := slJobs.DelimitedText;
    cdsUpdateJobs.Open;

    qryPlans.Close;
    qryPlans.Parameters.ParamByName('ProjectName').Value := qryJobInfo.FieldByName('ProjectName').AsString;
    qryPlans.Open;

    qryPlanAmendments.Close;
    qryPlanAmendments.Parameters.ParamByName('ProjectID').Value := qryPlans.FieldByName('ProjectID').AsInteger;
    qryPlanAmendments.Parameters.ParamByName('PlanID').Value := qryPlans.FieldByName('ID').AsInteger;
    qryPlanAmendments.Open;
  end;

  slJobs.Free;
  pcImport.ActivePageIndex := 0;

  cdsJobData.First;
  FLotsCreated := cdsJobData.RecordCount > 0;
  cdsJobData.EnableControls;

  Screen.Cursor := crDefault;
end;

procedure TfrmProductionJobsDataEntry.cbContractorPropertiesChange(
  Sender: TObject);
begin
  inherited;
  qryProjects.Close;
  qryProjects.Parameters.ParamByName('Contractor').Value := cbContractor.Text;
  qryProjects.Open;

  if (Length(cbContractor.Text) = 0) then
  begin
    cbContractor.Style.Color := $00B3B3FF;
    cbContractor.StyleDisabled.Color := $00B3B3FF;
  end
  else
  begin
    cbContractor.Style.Color := clWindow;
    cbContractor.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmProductionJobsDataEntry.cbProjectIDPropertiesChange(
  Sender: TObject);
begin
  if (Length(cbProjectID.Text) = 0) then
  begin
    cbProjectID.Style.Color := $00B3B3FF;
    cbProjectID.StyleDisabled.Color := $00B3B3FF;
  end
  else
  begin
    cbProjectID.Style.Color := clWindow;
    cbProjectID.StyleDisabled.Color := clBtnFace;
    qryPlans.Close;
    qryPlans.Parameters.ParamByName('ProjectName').Value := cbProjectID.Text;
    qryPlans.Open;

    qryPlanAmendments.Close;
    qryPlanAmendments.Parameters.ParamByName('ProjectID').Value := qryPlans.FieldByName('ProjectID').AsInteger;
    qryPlanAmendments.Parameters.ParamByName('PlanID').Value := qryPlans.FieldByName('ID').AsInteger;
    qryPlanAmendments.Open;
  end;
end;

procedure TfrmProductionJobsDataEntry.cbProjectIDPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  FPCOID := 0;

  if HasPCO(cbProjectID.Text) then
  begin
    edtHasPCO.Text := 'Yes';
    FPCOID := GetPCOID(cbProjectID.Text);
    lblHasPCO.Hint := IntToStr(FPCOID);
    lblHasPCO.ShowHint := True;
    btnImport.Enabled := True;
  end
  else
  begin
    edtHasPCO.Text := 'No';
    MessageDlg('Please have  the Production Manager create a PCO for the Project before loading lots', mtWarning, [mbOK], 0);
    btnImport.Enabled := False;
  end;
end;

procedure TfrmProductionJobsDataEntry.cdsJobDataCalcFields(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Exists').AsBoolean := JobNumExists(DataSet.FieldByName('JobNum').AsInteger);
  if DataSet.FieldByName('Exists').AsBoolean then FExists := True;
end;

procedure TfrmProductionJobsDataEntry.cdsJobDataNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Number_Of_Units').AsInteger := 1;
  DataSet.FieldByName('Install').AsString := 'Y';
end;

procedure TfrmProductionJobsDataEntry.CreateLots();
begin
  cdsJobData.DisableControls;
  cdsJobData.First;
  while not cdsJobData.eof do
  begin
    if (FUpdateMode = 'Insert') or (FUpdateMode = 'Update') then
    begin

      cmdInsertJobs.Parameters.ParamByName('JobNum').Value := cdsJobData.FieldByName('JobNum').AsInteger;
      if not(cdsJobData.FieldByName('BuildingNumber').IsNull) then
        cmdInsertJobs.Parameters.ParamByName('BuildingNumber').Value := cdsJobData.FieldByName('BuildingNumber').AsString;

      cmdInsertJobs.Parameters.ParamByName('LotNum').Value := cdsJobData.FieldByName('Lot_Num').AsString;
      cmdInsertJobs.Parameters.ParamByName('Plan').Value := cdsJobData.FieldByName('pd_Plan').AsString;
      cmdInsertJobs.Parameters.ParamByName('Elevation').Value := cdsJobData.FieldByName('elevation').AsString;
      cmdInsertJobs.Parameters.ParamByName('Layout').Value := cdsJobData.FieldByName('Layout').AsString;
      cmdInsertJobs.Parameters.ParamByName('GarageLocation').Value := GetGarageLocation(cdsJobData.FieldByName('Layout').AsString);
      cmdInsertJobs.Parameters.ParamByName('Release').Value := cdsJobData.FieldByName('pd_Release').AsString;
      cmdInsertJobs.Parameters.ParamByName('BuildSeq').Value := cdsJobData.FieldByName('pd_BuildSequence').AsString;
      cmdInsertJobs.Parameters.ParamByName('StreetNum').Value := cdsJobData.FieldByName('Street_Num').AsString;
      cmdInsertJobs.Parameters.ParamByName('StreetName').Value := cdsJobData.FieldByName('Street_Name').AsString;
      cmdInsertJobs.Parameters.ParamByName('LFSize').Value := cdsJobData.FieldByName('LF_Size').AsFloat;
      cmdInsertJobs.Parameters.ParamByName('SalesAmount').Value := cdsJobData.FieldByName('Sales_Amount').AsCurrency;

  //    if not(FUpdateMode) then
      if FUpdateMode = 'Insert' then
        cmdInsertJobs.Parameters.ParamByName('FinalAmount').Value := cdsJobData.FieldByName('Target_Finalized_Amount').AsCurrency;

      if not(cdsJobData.FieldByName('pd_ConstructionReleaseDate').IsNull) then
        cmdInsertJobs.Parameters.ParamByName('ReleaseDate').Value := cdsJobData.FieldByName('pd_ConstructionReleaseDate').AsDateTime;

      cmdInsertJobs.Parameters.ParamByName('ContractorID').Value := cdsJobData.FieldByName('ContractorID').AsInteger;
      cmdInsertJobs.Parameters.ParamByName('SalesInitial').Value := edtSalesRep.Text;
      cmdInsertJobs.Parameters.ParamByName('JobName').Value := cdsJobData.FieldByName('Job_Name').AsString;
      cmdInsertJobs.Parameters.ParamByName('JobLocation').Value := cdsJobData.FieldByName('Job_Location').AsString;
      cmdInsertJobs.Parameters.ParamByName('Buyer').Value := cdsJobData.FieldByName('Buyer').AsString;
      cmdInsertJobs.Parameters.ParamByName('Owner').Value := cdsJobData.FieldByName('Owner').AsString;

      if not(cdsJobData.FieldByName('Approved_Sales').IsNull) then
        cmdInsertJobs.Parameters.ParamByName('ApprovedSales').Value := cdsJobData.FieldByName('Approved_Sales').AsDateTime;

      cmdInsertJobs.Parameters.ParamByName('pctDES').Value := cdsJobData.FieldByName('pd_pctPM').AsString;
      cmdInsertJobs.Parameters.ParamByName('pctPM').Value := cdsJobData.FieldByName('pd_pctDES').AsString;
      cmdInsertJobs.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
      cmdInsertJobs.Parameters.ParamByName('BidType').Value := edtProjectType.Text;
      cmdInsertJobs.Parameters.ParamByName('SuitePOBox').Value := cdsJobData.FieldByName('SuitePOBox').AsString;
      cmdInsertJobs.Parameters.ParamByName('State').Value := cdsJobData.FieldByName('State').AsString;
      cmdInsertJobs.Parameters.ParamByName('Zip').Value := cdsJobData.FieldByName('Zip').AsString;
      cmdInsertJobs.Parameters.ParamByName('Install').Value := cdsJobData.FieldByName('Install').AsString;
      cmdInsertJobs.Parameters.ParamByName('NumberOfUnits').Value := cdsJobData.FieldByName('Number_Of_Units').AsFloat;
      cmdInsertJobs.Parameters.ParamByName('ProjectID').Value := cdsJobData.FieldByName('ProjectID').AsInteger;

      cmdInsertJobs.Parameters.ParamByName('Appliance').Value := cbAppliances.Checked;
      cmdInsertJobs.Parameters.ParamByName('SolidSurface').Value := cbSolidSurface.Checked;
      cmdInsertJobs.Parameters.ParamByName('Flooring').Value := cbFlooring.Checked;
      cmdInsertJobs.Parameters.ParamByName('DesignServices').Value := cbDesign.Checked;
      cmdInsertJobs.Parameters.ParamByName('WindowCovering').Value := cbWindows. Checked;
      cmdInsertJobs.Parameters.ParamByName('PCOID').Value := FPCOID;
      cmdInsertJobs.Execute;
    end
    else
    begin
      cmdUpdateCustom.Parameters.ParamByName('JobNum').Value := cdsJobData.FieldByName('JobNum').AsInteger;
      if not(cdsJobData.FieldByName('BuildingNumber').IsNull) then
        cmdUpdateCustom.Parameters.ParamByName('BuildingNumber').Value := cdsJobData.FieldByName('BuildingNumber').AsString;

      cmdUpdateCustom.Parameters.ParamByName('LotNum').Value := cdsJobData.FieldByName('Lot_Num').AsString;
      cmdUpdateCustom.Parameters.ParamByName('Plan').Value := cdsJobData.FieldByName('pd_Plan').AsString;
      cmdUpdateCustom.Parameters.ParamByName('Elevation').Value := cdsJobData.FieldByName('elevation').AsString;
      cmdUpdateCustom.Parameters.ParamByName('Layout').Value := cdsJobData.FieldByName('Layout').AsString;
      cmdUpdateCustom.Parameters.ParamByName('GarageLocation').Value := GetGarageLocation(cdsJobData.FieldByName('Layout').AsString);
      cmdUpdateCustom.Parameters.ParamByName('Release').Value := cdsJobData.FieldByName('pd_Release').AsString;
      cmdUpdateCustom.Parameters.ParamByName('BuildSeq').Value := cdsJobData.FieldByName('pd_BuildSequence').AsString;
      cmdUpdateCustom.Parameters.ParamByName('StreetNum').Value := cdsJobData.FieldByName('Street_Num').AsString;
      cmdUpdateCustom.Parameters.ParamByName('StreetName').Value := cdsJobData.FieldByName('Street_Name').AsString;

      if not(cdsJobData.FieldByName('LF_Size').IsNull) then
        cmdUpdateCustom.Parameters.ParamByName('LFSize').Value := cdsJobData.FieldByName('LF_Size').AsFloat;

      if not(cdsJobData.FieldByName('Sales_Amount').IsNull) then
        cmdUpdateCustom.Parameters.ParamByName('SalesAmount').Value := cdsJobData.FieldByName('Sales_Amount').AsCurrency;

      if not(cdsJobData.FieldByName('Target_Finalized_Amount').IsNull) then
        cmdUpdateCustom.Parameters.ParamByName('FinalAmount').Value := cdsJobData.FieldByName('Target_Finalized_Amount').AsCurrency;

      if not(cdsJobData.FieldByName('pd_ConstructionReleaseDate').IsNull) then
        cmdUpdateCustom.Parameters.ParamByName('ReleaseDate').Value := cdsJobData.FieldByName('pd_ConstructionReleaseDate').AsDateTime;
      cmdUpdateCustom.Parameters.ParamByName('PCOID').Value := FPCOID;
      cmdUpdateCustom.Execute;
    end;

    cdsJobData.Next;
  end;
  cdsJobData.First;
  cdsJobData.EnableControls;
end;

procedure TfrmProductionJobsDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if cdsJobData.State in [dsEdit, dsInsert] then cdsJobData.Post;
//  if cdsJobData.ChangeCount > 0 then
  if acSave.Enabled then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveJobData
    else
      cdsJobData.CancelUpdates;
  end;
  edtHasPCO.Clear;
end;

procedure TfrmProductionJobsDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.1w';
  inherited;
end;

procedure TfrmProductionJobsDataEntry.FormShow(Sender: TObject);
begin
  inherited;
  pcMode.HideTabs := True;
  FLotsCreated := False;
  FExists := False;

  qryContractor.Close;
  qryContractor.Open;

  qrySalesRep.Close;
  qrySalesRep.Open;

  qryProjectTypes.Close;
  qryProjectTypes.Open;

  qryCities.Close;
  qryCities.Open;

  cdsJobData.Close;
  datJobData.Parameters.ParamByName('ID').Value := -1;
  cdsJobData.Open;
//  edtJobNum.SetFocus;

  mDetails.Lines.Clear;
  pcImport.ActivePageIndex := 0;
  pcMode.ActivePageIndex := 0;
  pcMode.ActivePageIndex := 1;

  edtNumberOfUnits.Value := 1;

  if FUpdateMode = 'Insert' then
  begin
    pcMode.ActivePageIndex := 0;
    Self.Caption := 'Create Production Jobs - New Mode';
    lbMode.Caption := 'Import New Production Lots';
  end
  else
  if FUpdateMode = 'Update' then
  begin
    pcMode.ActivePageIndex := 1;
    Self.Caption := 'Create Production Jobs - Update Mode';
    lbMode.Caption := 'Update Production Lots';
  end
  else
  if FUpdateMode = 'Custom' then
  begin
    pcMode.ActivePageIndex := 2;
    Self.Caption := 'Create Production Jobs - Custom Mode';
    lbMode.Caption := 'Update Production Lots';

    mColumns.Close;
    mColumns.Open;
    mColumns.Insert;
    mColumns.FieldByName('JobNum').AsBoolean := True;
    mColumns.Post;
  end;

  pcImport.ActivePageIndex := 1;

  tvCreateJobsJobName.Visible := False;
end;

function TfrmProductionJobsDataEntry.GetGarageLocation(
  const aLayout: String): String;
begin
  Result := '';
  qryGarageLayOut.Close;
  qryGarageLayOut.Parameters.ParamByName('Layout').Value := aLayout;
  qryGarageLayOut.Parameters.ParamByName('ProjectID').Value := qryPlans.FieldByName('ProjectID').AsInteger;
  qryGarageLayOut.Parameters.ParamByName('PlanID').Value := qryPlans.FieldByName('ID').AsInteger;

  qryGarageLayOut.Open;
  if qryGarageLayOut.RecordCount = 1 then
    Result := qryGarageLayOut.FieldByName('GarageLocation').AsString;
  qryGarageLayOut.Close;
end;

procedure TfrmProductionJobsDataEntry.GetJobInfo(const aJobNum: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobInfo.Open;
end;

function TfrmProductionJobsDataEntry.GetPCOID(
  const aPRojectName: String): integer;
begin
  Result := 0;
  qryGetPCOID.Close;
  qryGetPCOID.Close;
  qryGetPCOID.Parameters.ParamByName('ProjectName').Value := aProjectName;
  qryGetPCOID.Open;
  if qryGetPCOID.RecordCount = 1 then
  begin
    Result := qryGetPCOID.FieldByName('PCOID').AsInteger;
  end;
  qryGetPCOID.Close;
end;

function TfrmProductionJobsDataEntry.HasPCO(
  const aPRojectName: String): boolean;
begin
  Result := False;
  qryHasPCO.Close;
  qryHasPCO.Parameters.ParamByName('ProjectName').Value := aProjectName;
  qryHasPCO.Open;
  Result := (qryHasPCO.RecordCount = 1) and (qryHasPCO.FieldByName('PCOCount').AsInteger > 0);
  qryHasPCO.Close;
end;

function TfrmProductionJobsDataEntry.JobNumExists(
  const aJobNum: integer): boolean;
begin
  Result := False;
  qryJobExists.Close;
  qryJobExists.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobExists.Open;
  if qryJobExists.RecordCount > 0 then Result := True;
  qryJobExists.Close;
end;

procedure TfrmProductionJobsDataEntry.mDetailsChange(Sender: TObject);
begin
  inherited;
  btnImport.Enabled := (mDetails.Lines.Count > 0) and (FPCOID <> 0);
end;

procedure TfrmProductionJobsDataEntry.Projects1Click(Sender: TObject);
var
  frmProjects: TfrmProjects;
begin
  inherited;
  frmProjects := TfrmProjects.Create(Self);
  try
    frmProjects.ShowModal;
  finally
    frmProjects.Release;
  end;
  qryProjects.Close;
  qryProjects.Open();
end;

procedure TfrmProductionJobsDataEntry.SaveJobData;
begin
  Screen.Cursor := crHourGlass;
  cdsJobData.DisableControls;
  try
    if cdsJobData.State in [dsEdit, dsInsert] then cdsJobData.Post;
    if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      CreateLots();
      if FUpdateMode = 'Update' then
        MessageDlg('These Jobs have been Updated in pctToday.', mtInformation, [mbOK], 0)
      else
      if FUpdateMode = 'Insert' then
        MessageDlg('These Jobs have been Created in pctToday.', mtInformation, [mbOK], 0)
      else
      if FUpdateMode = 'Custom' then
        MessageDlg('These Jobs have been Custom Updated in pctToday.', mtInformation, [mbOK], 0);

    end;
  finally
    Screen.Cursor := crDefault;
    cdsJobData.EnableControls;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvColumnsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if AItem = tvColumnsJobNum then AAllow := False;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsAppSinkCTVersionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('AppSinkCTVersion').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsBuildingNumberStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('BuildingNumber').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsCabOptionsVersionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('CabOptionsVersion').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsElevationStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Elevation').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsFinalizedSalesAmountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Target_Finalized_Amount').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsJobNumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Exists');

  if FUpdateMode = 'Update' then
  begin
    if (UhOhColumn <> nil) and
        (ContainsText(VarToStr(ARecord.Values[UhOhColumn.Index]),'false')) then
      aStyle := dmProductionJobsDataEntry.styExists;
  end
  else
  if FUpdateMode = 'Insert' then
  begin
    if (UhOhColumn <> nil) and
        (ContainsText(VarToStr(ARecord.Values[UhOhColumn.Index]),'true')) then
      aStyle := dmProductionJobsDataEntry.styExists;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsLayoutStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
  sLayout : string;
begin
  inherited;

  sLayout := VarToStr(ARecord.Values[Aitem.Index]);
  if (sLayout = 'Standard') or (sLayout = 'Reverse') or (Length(sLayout) = 0) then
  begin
    AStyle := dmProductionJobsDataEntry.styGoodPlan
  end
  else
  begin
    AStyle := dmProductionJobsDataEntry.styBadPlan;
    exit;
  end;


  if not(cdsUpdateJobs.Active) then exit;
  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Layout').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsLF_SizeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('LF_Size').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsLot_NumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Lot_Num').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobspd_BuildSequenceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('pd_BuildSequence').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobspd_ConstructionReleaseDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('pd_ConstructionReleaseDate').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobspd_PricingRevStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('pd_PricingRev').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsPlanStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sPlan : string;
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(qryPlans.Active) then exit;
  sPlan := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(sPlan) = 0 then exit;

  if qryPlans.Locate('Plan',sPlan,[]) then
  begin
    AStyle := dmProductionJobsDataEntry.styGoodPlan;
  end
  else
  begin
    AStyle := dmProductionJobsDataEntry.styBadPlan;
    exit;
  end;

  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('pd_Plan').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsReleaseStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('pd_Release').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsSalesAmountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Sales_Amount').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsStreet_NameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Street_Name').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

procedure TfrmProductionJobsDataEntry.tvCreateJobsStreet_NumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sValue, sID : string;
  JobNumColumn: TcxCustomGridTableItem;
begin
  inherited;
  if not(cdsUpdateJobs.Active) then exit;

  JobNumColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobNum');
  sID := VarToStr((ARecord.Values[JobNumColumn.Index]));

  sValue := VarToStr(ARecord.Values[Aitem.Index]);

  if cdsUpdateJobs.Locate('JobNum',sID,[]) then
  begin
    if cdsUpdateJobs.FieldByName('Street_Num').AsString <> sValue then
      AStyle := dmProductionJobsDataEntry.styChanged;
  end;
end;

function TfrmProductionJobsDataEntry.ValidData: boolean;
var
  bBadPlan, bLayout: boolean;
begin
  Result := True;

  if FUpdateMode = 'Insert' then
  begin
    if Length(cbContractor.Text) = 0 then
    begin
      MessageDlg('Please enter a Contractor.', mtError, [mbOK], 0);
      Result := False;
      exit;
    end;

    if Length(cbProjectID.Text) = 0 then
    begin
      MessageDlg('Please enter a Project.', mtError, [mbOK], 0);
      Result := False;
      exit;
    end;
  end;

  bBadPlan := False;

  cdsJobData.DisableControls;
  cdsJobData.First;
  while not cdsJobData.eof do
  begin
    if FUpdateMode <> 'Custom' then
    begin
      if not((cdsJobData.FieldByName('Layout').AsString = 'Standard') or
          (cdsJobData.FieldByName('Layout').AsString = 'Reverse') or
           (Length(cdsJobData.FieldByName('Layout').AsString) = 0)) then
      begin
        bLayout := True;
        break;
      end;

      if Length(cdsJobData.FieldByName('pd_Plan').AsString) > 0 then
      begin
        if not(qryPlans.Locate('Plan',cdsJobData.FieldByName('pd_Plan').AsString,[])) then
        begin
          bBadPlan := True;
          break;
        end;
      end;

      if not(cdsJobData.FieldByName('pd_Plan').IsNull) then
      begin
        if Length(cdsJobData.FieldByName('pd_Plan').AsString) > 0 then
        begin
          if not(qryPlans.Locate('Plan',cdsJobData.FieldByName('pd_Plan').AsString,[])) then
          begin
            bBadPlan := True;
            break;
          end;
        end;
      end;
    end;

    cdsJobData.Next;
  end;

  cdsJobData.First;
  cdsJobData.EnableControls;

  if bBadPlan then
  begin
    MessageDlg('Plan must exist.', mtError, [mbOK], 0);
    Result := False;
    exit;
  end;

  if bLayout then
  begin
    MessageDlg('Arch. Layout must be "Standard", "Reverse" or blank.', mtError, [mbOK], 0);
    Result := False;
    exit;
  end;
end;

end.
