unit ufrmContractorProfileDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxDBEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, StdCtrls, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, ADODB,
  cxMemo, ActnList, cxLookAndFeels, cxLookAndFeelPainters, System.Actions,
  cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  cxClasses, PCTPrint, dxPScxExtDBEditorLnks, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Datasnap.DBClient, Datasnap.Provider, cxImageComboBox,
  System.UITypes;

type
  TfrmContractorProfileDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    pnlLeft: TPanel;
    pnlRight: TPanel;
    pnlContractorInfo: TJvCaptionPanel;
    Label5: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label8: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    edContractorName: TcxDBTextEdit;
    edContactTitle: TcxDBTextEdit;
    edAddress: TcxDBTextEdit;
    edFax: TcxDBTextEdit;
    edPhone: TcxDBTextEdit;
    edLicenseNum: TcxDBTextEdit;
    edWebsite: TcxDBTextEdit;
    pnlServices: TJvCaptionPanel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    pnlBuying: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label11: TLabel;
    Label17: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    memComments: TcxDBMemo;
    memPrevious: TcxDBMemo;
    datProfile: TADODataSet;
    qryContractorInfo: TADODataSet;
    dsProfile: TDataSource;
    dsContractorInfo: TDataSource;
    dspProfile: TDataSetProvider;
    cdsProfile: TClientDataSet;
    cbCabinetsOffered: TcxDBImageComboBox;
    cbDesignServicesOffered: TcxDBImageComboBox;
    cbCountertopsOffered: TcxDBImageComboBox;
    cbFlooringOffered: TcxDBImageComboBox;
    cbAppliancesOffered: TcxDBImageComboBox;
    cbWindowCoveringsOffered: TcxDBImageComboBox;
    qryConstructionType: TADODataSet;
    qrySubmitTo: TADODataSet;
    qryYearsInBusiness: TADODataSet;
    qryUsesDesigner: TADODataSet;
    qryCompanyFit: TADODataSet;
    qryAreas: TADODataSet;
    qryProjectValues: TADODataSet;
    qryAvgCabCost: TADODataSet;
    qryProjectsPerYear: TADODataSet;
    dsConstructionType: TDataSource;
    dsSubmitTo: TDataSource;
    dsYearsInBusiness: TDataSource;
    dsUsesDesigner: TDataSource;
    dsCompanyFit: TDataSource;
    dsAreas: TDataSource;
    dsProjectValues: TDataSource;
    dsAvgCabCost: TDataSource;
    dsProjectsPerYear: TDataSource;
    cbWorkRegion: TcxDBLookupComboBox;
    cbProjectValues: TcxDBLookupComboBox;
    cbProjectsPerYear: TcxDBLookupComboBox;
    cbUsesDesigner: TcxDBLookupComboBox;
    cbCompanyFit: TcxDBLookupComboBox;
    cbPrimaryProjectType: TcxDBLookupComboBox;
    cbSubmitProposalTo: TcxDBLookupComboBox;
    cbYearsInBusiness: TcxDBLookupComboBox;
    cbAvgCabCost: TcxDBLookupComboBox;
    edtSpokeTo: TcxDBTextEdit;
    Label19: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    acCancel: TAction;
    Label7: TLabel;
    Label28: TLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    btnAdmin: TToolButton;
    datNewProfile: TADODataSet;
    dsNewProfile: TDataSource;
    ToolButton3: TToolButton;
    qryAllowProfile: TADODataSet;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    mCabComments: TcxDBMemo;
    mAppComments: TcxDBMemo;
    mSSComments: TcxDBMemo;
    mFLComments: TcxDBMemo;
    mDSComments: TcxDBMemo;
    mWCComments: TcxDBMemo;
    Label27: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    edtCabLoggedBy: TcxDBTextEdit;
    Label34: TLabel;
    edtCabLoggedDate: TcxDBDateEdit;
    Label36: TLabel;
    edtAppLoggedBy: TcxDBTextEdit;
    edtAppLoggedDate: TcxDBDateEdit;
    Label38: TLabel;
    edtSSLoggedBy: TcxDBTextEdit;
    edtSSLoggedDate: TcxDBDateEdit;
    Label40: TLabel;
    edtFLLoggedBy: TcxDBTextEdit;
    edtFLLoggedDate: TcxDBDateEdit;
    Label42: TLabel;
    edtDSLoggedBy: TcxDBTextEdit;
    edtDSLoggedDate: TcxDBDateEdit;
    Label44: TLabel;
    edtWCLoggedBy: TcxDBTextEdit;
    edtWCLoggedDate: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsProfileBeforePost(DataSet: TDataSet);
    procedure edtSpokeToPropertiesChange(Sender: TObject);
    procedure cdsProfileAfterEdit(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure cdsProfileNewRecord(DataSet: TDataSet);
    procedure cbCabinetsOfferedPropertiesChange(Sender: TObject);
    procedure cbAppliancesOfferedPropertiesChange(Sender: TObject);
    procedure cbCountertopsOfferedPropertiesChange(Sender: TObject);
    procedure cbFlooringOfferedPropertiesChange(Sender: TObject);
    procedure cbDesignServicesOfferedPropertiesChange(Sender: TObject);
    procedure cbWindowCoveringsOfferedPropertiesChange(Sender: TObject);
  private
    FIsAdmin: boolean;
    FContractorID: integer;
    FUserID: String;
    procedure SetIsAdmin(const Value: boolean);
    procedure OpenLookups;
    procedure CreateNewRecord;
    procedure GetProfile(const aContractorID: integer);
    procedure Lockdown(const aYes: Boolean);
    function AllowProfile(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write FContractorID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmContractorProfileDEF: TfrmContractorProfileDEF;

implementation

uses udmLeads, ufrmContractorProfileHistory;

{$R *.dfm}

procedure TfrmContractorProfileDEF.acCancelExecute(Sender: TObject);
begin
  cdsProfile.Cancel;
  cdsProfile.CancelUpdates;
end;

procedure TfrmContractorProfileDEF.acSaveExecute(Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then cdsProfile.Post;
  CreateNewRecord;
  GetProfile(FContractorID);
end;

procedure TfrmContractorProfileDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsProfile.Active and (cdsProfile.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmContractorProfileDEF.AllowProfile(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowProfile.Close;
  qryAllowProfile.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowProfile.Open;
  if qryAllowProfile.RecordCount = 1 then
    Result := qryAllowProfile.FieldByName('AllowProfile').AsBoolean;
  qryAllowProfile.Close;
end;

procedure TfrmContractorProfileDEF.btnAdminClick(Sender: TObject);
begin
  Lockdown(not(btnAdmin.Down));
end;

procedure TfrmContractorProfileDEF.cbAppliancesOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbAppliancesOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('AppLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('AppLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('AppLoggedBy').Clear;
      cdsProfile.FieldByName('AppLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cbCabinetsOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbCabinetsOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('CabLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('CabLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('CabLoggedBy').Clear;
      cdsProfile.FieldByName('CabLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cbCountertopsOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbCountertopsOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('SSLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('SSLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('SSLoggedBy').Clear;
      cdsProfile.FieldByName('SSLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cbDesignServicesOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbDesignServicesOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('DSLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('DSLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('DSLoggedBy').Clear;
      cdsProfile.FieldByName('DSLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cbFlooringOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbFlooringOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('FLLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('FLLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('FLLoggedBy').Clear;
      cdsProfile.FieldByName('FLLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cbWindowCoveringsOfferedPropertiesChange(
  Sender: TObject);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if Length(cbWindowCoveringsOffered.Text) > 0 then
    begin
      cdsProfile.FieldByName('WCLoggedBy').AsString := FUserID;
      cdsProfile.FieldByName('WCLoggedDate').AsDateTime := Now;
    end
    else
    begin
      cdsProfile.FieldByName('WCLoggedBy').Clear;
      cdsProfile.FieldByName('WCLoggedDate').Clear;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.cdsProfileAfterEdit(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmContractorProfileDEF.cdsProfileBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('SpokeTo').AsString) = 0 then
  begin
    MessageDlg('Please enter Spoke To.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmContractorProfileDEF.cdsProfileNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmContractorProfileDEF.CreateNewRecord;
var
  I: Integer;
begin
  datNewProfile.Close;
  datNewProfile.Open;
  datNewProfile.Insert;
  for I := 1 to cdsProfile.FieldCount - 1 do     // Exclude FieldName = ID
  begin
    datNewProfile.Fields[i].Value := cdsProfile.Fields[i].Value;
  end;
  datNewProfile.Post;
  datNewProfile.Close;
  GetProfile(FContractorID);
end;

procedure TfrmContractorProfileDEF.edtSpokeToPropertiesChange(Sender: TObject);
begin
  if Length(edtSpokeTo.Text) = 0 then
    edtSpokeTo.Style.Color := $00B3B3FF
  else
    edtSpokeTo.Style.Color := clWindow;
end;

procedure TfrmContractorProfileDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsProfile.State in [dsEdit, dsInsert] then
  begin
    if MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      CreateNewRecord;
    end
    else
    begin
      cdsProfile.Cancel;
      cdsProfile.CancelUpdates;
    end;
  end;
end;

procedure TfrmContractorProfileDEF.FormShow(Sender: TObject);
begin
  Lockdown(True);
  OpenLookups;
  btnAdmin.Enabled := AllowProfile(FUserID);

  cdsProfile.Close;
  datProfile.Parameters.ParamByName('ContractorID').Value := FContractorID;
  cdsProfile.Open;
end;

procedure TfrmContractorProfileDEF.GetProfile(const aContractorID: integer);
begin
  qryContractorInfo.Close;
  qryContractorInfo.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryContractorInfo.Open;
end;

procedure TfrmContractorProfileDEF.Lockdown(const aYes: Boolean);
begin
  cbCabinetsOffered.Enabled := not(aYes);
  cbAppliancesOffered.Enabled := not(aYes);
  cbCountertopsOffered.Enabled := not(aYes);
  cbFlooringOffered.Enabled := not(aYes);
  cbDesignServicesOffered.Enabled := not(aYes);
  cbWindowCoveringsOffered.Enabled := not(aYes);
  cbPrimaryProjectType.Enabled := not(aYes);
  cbSubmitProposalTo.Enabled := not(aYes);
  cbYearsInBusiness.Enabled := not(aYes);
  cbUsesDesigner.Enabled := not(aYes);
  cbCompanyFit.Enabled := not(aYes);
  edtSpokeTo.Enabled := not(aYes);
  cbWorkRegion.Enabled := not(aYes);
  cbProjectValues.Enabled := not(aYes);
  cbAvgCabCost.Enabled := not(aYes);
  cbProjectsPerYear.Enabled := not(aYes);
  memPrevious.Enabled := not(aYes);
  memComments.Enabled := not(aYes);
  mCabComments.Enabled := not(aYes);
  mAppComments.Enabled := not(aYes);
  mSSComments.Enabled := not(aYes);
  mFLComments.Enabled := not(aYes);
  mDSComments.Enabled := not(aYes);
  mWCComments.Enabled := not(aYes);
end;

procedure TfrmContractorProfileDEF.OpenLookups;
begin
  qryConstructionType.Close;
  qryConstructionType.Open;

  qrySubmitTo.Close;
  qrySubmitTo.Open;

  qryYearsInBusiness.Close;
  qryYearsInBusiness.Open;

  qryUsesDesigner.Close;
  qryUsesDesigner.Open;

  qryCompanyFit.Close;
  qryCompanyFit.Open;

  qryAreas.Close;
  qryAreas.Open;

  qryProjectValues.Close;
  qryProjectValues.Open;

  qryAvgCabCost.Close;
  qryAvgCabCost.Open;

  qryProjectsPerYear.Close;
  qryProjectsPerYear.Open;

  GetProfile(FContractorID);
end;

procedure TfrmContractorProfileDEF.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmContractorProfileDEF.ToolButton6Click(Sender: TObject);
var
  frmContractorProfileHistory: TfrmContractorProfileHistory;
begin
  frmContractorProfileHistory := TfrmContractorProfileHistory.Create(Self);
  try
    frmContractorProfileHistory.ContractorID := FContractorID;
    frmContractorProfileHistory.ShowModal;
  finally
    frmContractorProfileHistory.Release;
  end;
end;

end.
