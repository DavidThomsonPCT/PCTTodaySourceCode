unit ufrmSelectionsProcessingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPrint, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  cxClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTExpandAll,
  PCTCollapseAll, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxTextEdit, cxLabel, Data.DB, Data.Win.ADODB, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, dxmdaset, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGridExportLink,
  cxCurrencyEdit, cxCheckBox, cxDBLookupComboBox, System.UITypes,
  cxDBEditRepository, System.StrUtils, cxMemo, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.Comp.Client, cxEditRepositoryItems;

type
  TfrmSelectionsProcessingDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    ToolButton2: TToolButton;
    ToolButton6: TToolButton;
    btnExcel: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    datProductionData: TADODataSet;
    dsJobInfo: TDataSource;
    dsProductionData: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtPart: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtBuildingNumber: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtLotNum: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    edtSelectionsReceived: TcxDBDateEdit;
    edtSelectionsComplete: TcxDBDateEdit;
    edtPCONumber: TcxDBTextEdit;
    tvSelections: TcxGridDBTableView;
    lvSelections: TcxGridLevel;
    grdSelections: TcxGrid;
    mSelections: TdxMemData;
    dsSelections: TDataSource;
    qryLoadSelections: TADODataSet;
    mSelectionsContractAddendumID: TIntegerField;
    mSelectionsPlanID: TIntegerField;
    mSelectionsOptionID: TIntegerField;
    mSelectionsChoice1: TStringField;
    mSelectionsChoice2: TStringField;
    mSelectionsPrice: TStringField;
    mSelectionsJobID: TIntegerField;
    mSelectionsLocationID: TIntegerField;
    mSelectionsQty: TIntegerField;
    mSelectionsOptionCategory: TStringField;
    mSelectionsOptionDescription: TStringField;
    mSelectionsSelected: TBooleanField;
    SaveDialog1: TSaveDialog;
    tvSelectionsRecId: TcxGridDBColumn;
    tvSelectionsContractAddendumID: TcxGridDBColumn;
    tvSelectionsPlanID: TcxGridDBColumn;
    tvSelectionsOptionID: TcxGridDBColumn;
    tvSelectionsOptionCategory: TcxGridDBColumn;
    tvSelectionsOptionDescription: TcxGridDBColumn;
    tvSelectionsChoice1: TcxGridDBColumn;
    tvSelectionsChoice2: TcxGridDBColumn;
    tvSelectionsPrice: TcxGridDBColumn;
    tvSelectionsJobID: TcxGridDBColumn;
    tvSelectionsLocationID: TcxGridDBColumn;
    tvSelectionsQty: TcxGridDBColumn;
    tvSelectionsSelected: TcxGridDBColumn;
    mSelectionsOptionCode: TStringField;
    tvSelectionsOptionCode: TcxGridDBColumn;
    qryLocations: TADODataSet;
    dsLocations: TDataSource;
    cxLabel11: TcxLabel;
    edtaseHouseAmount: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    cmdSaveLotOptions: TADOCommand;
    qryChoicesAll1: TADODataSet;
    qryChoicesAll2: TADODataSet;
    dsChoicesAll1: TDataSource;
    dsChoicesAll2: TDataSource;
    edtTotalAmount: TcxCurrencyEdit;
    mSelectionsHasQty: TBooleanField;
    mSelectionsHasLocation: TBooleanField;
    tvSelectionsHasQty: TcxGridDBColumn;
    tvSelectionsHasLocation: TcxGridDBColumn;
    cxLabel13: TcxLabel;
    edtAllSelectionsCompleteDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtAllSelectionsCompleteBy: TcxDBTextEdit;
    mSelectionsHasChoice1: TBooleanField;
    mSelectionsHasChoice2: TBooleanField;
    tvSelectionsHasChoice1: TcxGridDBColumn;
    tvSelectionsHasChoice2: TcxGridDBColumn;
    tvSelectionsSortOrder: TcxGridDBColumn;
    tvSelectionsComments: TcxGridDBColumn;
    mSelectionsComments: TStringField;
    mSelectionsSortOrder: TIntegerField;
    qryChoices1: TADODataSet;
    qryChoices2: TADODataSet;
    dsChoices1: TDataSource;
    dsChoices2: TDataSource;
    cxEditRepository1: TcxEditRepository;
    lcbChoice1All: TcxEditRepositoryLookupComboBoxItem;
    lcbChoice1: TcxEditRepositoryLookupComboBoxItem;
    lcbChoice2All: TcxEditRepositoryLookupComboBoxItem;
    lcbChoice2: TcxEditRepositoryLookupComboBoxItem;
    tvSelectionsOptionSubCategory: TcxGridDBColumn;
    mSelectionsOptionSubCategory: TStringField;
    mSelectionsOptionsCategoryID: TIntegerField;
    mSelectionsOptionsSubCategoryID: TIntegerField;
    mSelectionsPackageID: TIntegerField;
    tvSelectionsPackageID: TcxGridDBColumn;
    updPackage: TADOCommand;
    qryPackageOptions: TADODataSet;
    qryLoadPackage: TADODataSet;
    updPackageSelected: TADOCommand;
    btnBillingSheet: TButton;
    cxLabel15: TcxLabel;
    edtUpgradeAmount: TcxCurrencyEdit;
    cxLabel16: TcxLabel;
    edtOCIP: TcxCurrencyEdit;
    mSelectionsOptionDisabled: TBooleanField;
    qryLinked: TADODataSet;
    qryIncompatible: TADODataSet;
    tvSelectionOptionDisabled: TcxGridDBColumn;
    chkEnabled: TcxEditRepositoryCheckBoxItem;
    chkDisabled: TcxEditRepositoryCheckBoxItem;
    mSelectionsChoice2Disabled: TBooleanField;
    qryIncompatibleChoice2: TADODataSet;
    tvSelectionsChoice2Disabled: TcxGridDBColumn;
    mOptionCodes: TdxMemData;
    mOptionCodesOptionCode: TStringField;
    mOptionCodesSelected: TBooleanField;
    mOptionCodesChoice1: TStringField;
    mSelectionsSortOptionCategory: TStringField;
    btnPrintSelectionsSelected: TButton;
    btnPrintSelectionsMenu: TButton;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure tvSelectionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSelectionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dsSelectionsUpdateData(Sender: TObject);
    procedure tvSelectionsChoice1GetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvSelectionsChoice2GetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvSelectionsQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsLocationIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsPriceGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure mSelectionsAfterPost(DataSet: TDataSet);
    procedure mSelectionsBeforePost(DataSet: TDataSet);
    procedure edtAllSelectionsCompleteDateExit(Sender: TObject);
    procedure datProductionDataBeforePost(DataSet: TDataSet);
    procedure tvSelectionsChoice1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsChoice2StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnBillingSheetClick(Sender: TObject);
    procedure tvSelectionsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure tvSelectionsSelectedGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure chkEnabledPropertiesChange(Sender: TObject);
    procedure lcbChoice2PropertiesCloseUp(Sender: TObject);
    procedure btnPrintSelectionsSelectedClick(Sender: TObject);
    procedure btnPrintSelectionsMenuClick(Sender: TObject);
  private
    FJobID, FProjectID: integer;
    FContractAddendumID: integer;
    FUserID: String;
    FSelectionsChanged, FLoading: boolean;
    procedure LoadSelections;
    procedure LoadPackage(const aPackageID: integer);
    procedure SaveSelections;
    procedure GetTotalAmount;
    function SelectionsValid: Boolean;
    procedure UpdateSelectedPackage(const aPackageID: integer);
    procedure GetLinked(const aOptionCode: string; const aChecked: Boolean);
    procedure GetIncompatible(const aOptionCode: string; const aChecked: Boolean);
    procedure GetIncompatibleChoice2(const aOptionCode, aChoice1: string);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSelectionsProcessingDEF: TfrmSelectionsProcessingDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmBillingSheet, ufrmPrintSelectionsSelected;

procedure TfrmSelectionsProcessingDEF.acCancelExecute(Sender: TObject);
begin
  datProductionData.Cancel;
  FSelectionsChanged := False;
  LoadSelections;
end;

procedure TfrmSelectionsProcessingDEF.acSaveExecute(Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsinsert] then datProductionData.Post;
  if mSelections.State in [dsEdit, dsinsert] then mSelections.Post;
  SaveSelections;
end;

procedure TfrmSelectionsProcessingDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionData.Active and (datProductionData.State in [dsEdit, dsinsert])) or
    (mSelections.Active and ((mSelections.State in [dsEdit, dsinsert]) or FSelectionsChanged));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSelectionsProcessingDEF.edtAllSelectionsCompleteDateExit(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAllSelectionsCompleteDate.Text) = 0 then
    begin
      datProductionData.FieldByName('AllSelectionsCompleteBy').Clear;
      btnBillingSheet.Enabled := True;
    end
    else
    begin
      datProductionData.FieldByName('AllSelectionsCompleteBy').AsString := FUserID;
      btnBillingSheet.Enabled := True;
    end;
  end;
end;

procedure TfrmSelectionsProcessingDEF.btnBillingSheetClick(Sender: TObject);
var
  frmBillingSheet: TfrmBillingSheet;
begin
  frmBillingSheet := TfrmBillingSheet.Create(self);
  try
    frmBillingSheet.JobID := FJobID;
    frmBillingSheet.UserID := FUserID;
    frmBillingSheet.Version := qryJobInfo.FieldByName('BillingSheetVersion').AsInteger;
    frmBillingSheet.ShowModal;
  finally
    frmBillingSheet.Release;
  end;
end;

procedure TfrmSelectionsProcessingDEF.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSelections, False, True, True, 'xls');
  end;
end;

procedure TfrmSelectionsProcessingDEF.btnPrintSelectionsSelectedClick(Sender: TObject);
var
  frmPrintSelectionsSelected: TfrmPrintSelectionsSelected;
begin
  Screen.Cursor := crHourGlass;
  frmPrintSelectionsSelected := TfrmPrintSelectionsSelected.Create(self);
  try
    frmPrintSelectionsSelected.JobID := FJobID;
    frmPrintSelectionsSelected.SelectedOnly := True;
    frmPrintSelectionsSelected.ShowModal;
  finally
    frmPrintSelectionsSelected.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessingDEF.btnPrintSelectionsMenuClick(Sender: TObject);
var
  frmPrintSelectionsSelected: TfrmPrintSelectionsSelected;
begin
  Screen.Cursor := crHourGlass;
  frmPrintSelectionsSelected := TfrmPrintSelectionsSelected.Create(self);
  try
    frmPrintSelectionsSelected.JobID := FJobID;
    frmPrintSelectionsSelected.SelectedOnly := False;
    frmPrintSelectionsSelected.ShowModal;
  finally
    frmPrintSelectionsSelected.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessingDEF.chkEnabledPropertiesChange(
  Sender: TObject);
var
  iRecordID: integer;
  sPackageID, sOptionCode: String;
  I: Integer;
begin
  Screen.Cursor := crHourGlass;
  iRecordID:= tvSelections.Controller.SelectedRecords[0].RecordIndex;
  sPackageID := VarToStr(tvSelections.DataController.GetValue(iRecordID, tvSelectionsPackageID.Index));
  sOptionCode := VarToStr(tvSelections.DataController.GetValue(iRecordID, tvSelectionsOptionCode.Index));

  if (Sender AS TcxCheckBox).Checked then
  begin
    if StrTointDef(sPackageID,0) <> 0 then
    begin
      UpdateSelectedPackage(StrTointDef(sPackageID,0));
      LoadPackage(StrToIntDef(sPackageID,0));
    end;
  end;
//  GetLinked(sOptionCode,(Sender AS TcxCheckBox).Checked);
//  GetIncompatible(sOptionCode,(Sender AS TcxCheckBox).Checked);

  tvSelections.DataController.Search.Locate(tvSelectionsOptionCode.Index, sOptionCode);
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessingDEF.datProductionDataBeforePost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AllSelectionsCompleteDate').IsNull) then
    DataSet.FieldByName('AllSelectionsCompleteBy').AsString := FUserID;
end;

procedure TfrmSelectionsProcessingDEF.dsSelectionsUpdateData(Sender: TObject);
begin
  if not(FLoading) then FSelectionsChanged := True;
end;

procedure TfrmSelectionsProcessingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (mSelections.State in [dsEdit, dsinsert]) or
      (datProductionData.State in [dsEdit, dsinsert]) or
       (FSelectionsChanged) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSave.Execute;
    end
    else
    begin
      acCancel.Execute;
    end;
  end;
end;

procedure TfrmSelectionsProcessingDEF.FormShow(Sender: TObject);
begin
  qryLocations.Close;
  qryLocations.Open;

  qryChoicesAll1.Close;
  qryChoicesAll1.Open;
  qryChoicesAll2.Close;
  qryChoicesAll2.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryLinked.Close;
  qryLinked.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryLinked.Open;

  qryIncompatible.Close;
  qryIncompatible.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryIncompatible.Open;

  qryIncompatibleChoice2.Close;
  qryIncompatibleChoice2.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryIncompatibleChoice2.Open;

  datProductionData.Close;
  datProductionData.Parameters.ParamByName('JobID').Value := FJobID;
  datProductionData.Open;

  LoadSelections;

  mOptionCodes.Close;
  mOptionCodes.Open;

  FLoading := True;
  mSelections.DisableControls;
  mSelections.First;
  while not mSelections.eof do
  begin
    mOptionCodes.Insert;
    mOptionCodes.FieldByName('OptionCode').AsString := mSelections.FieldByName('OptionCode').AsString;
    mOptionCodes.FieldByName('Selected').AsBoolean := mSelections.FieldByName('Selected').AsBoolean;
    mOptionCodes.FieldByName('Choice1').AsString := mSelections.FieldByName('Choice1').AsString;
    mOptionCodes.Post;

    mSelections.Next;
  end;
  mSelections.First;
  mSelections.EnableControls;

  mOptionCodes.DisableControls;
  mOptionCodes.First;
  while not mOptionCodes.eof do
  begin
//    GetLinked(mOptionCodes.FieldByName('OptionCode').AsString, mOptionCodes.FieldByName('Selected').AsBoolean);
//    GetIncompatible(mOptionCodes.FieldByName('OptionCode').AsString, mOptionCodes.FieldByName('Selected').AsBoolean);
//    GetIncompatibleChoice2(mOptionCodes.FieldByName('OptionCode').AsString,mOptionCodes.FieldByName('Choice1').AsString);
    mOptionCodes.Next;
  end;
  mOptionCodes.First;
  mOptionCodes.EnableControls;
  mOptionCodes.Close;
  FLoading := False;

  tvSelections.Controller.FocusedRowIndex := 0;
  ToolBar1.SetFocus;
end;

procedure TfrmSelectionsProcessingDEF.GetIncompatible(
  const aOptionCode: string; const aChecked: Boolean);
begin
  qryIncompatible.Filter := 'MainOptionCode = '+QuotedStr(aOptionCode);
  qryIncompatible.First;
  while not qryIncompatible.eof do
  begin
    if mSelections.Locate('OptionCode',qryIncompatible.FieldByName('OptionCode').AsString,[]) then
    begin
      mSelections.Edit;
      mSelections.FieldByName('OptionDisabled').AsBoolean := aChecked;
      if mSelections.FieldByName('OptionDisabled').AsBoolean then  mSelections.FieldByName('Selected').AsBoolean := False;
      mSelections.Post;
    end;
    qryIncompatible.Next;
  end;
end;

procedure TfrmSelectionsProcessingDEF.GetIncompatibleChoice2(const aOptionCode,
  aChoice1: string);
begin
  qryIncompatibleChoice2.Filter := 'OptionCode = '+QuotedStr(aOptionCode);
  qryIncompatibleChoice2.First;
  while not qryIncompatibleChoice2.eof do
  begin
    if mSelections.Locate
      ('OptionCode;Choice1;Choice2',
        VarArrayOf([qryIncompatibleChoice2.FieldByName('OptionCode').AsString,
          qryIncompatibleChoice2.FieldByName('Selection1').AsString,
           qryIncompatibleChoice2.FieldByName('Selection2').AsString]),[]) then
    begin
      mSelections.Edit;
      mSelections.FieldByName('Choice2Disabled').AsBoolean := True;
      mSelections.Post;
    end;
    qryIncompatibleChoice2.Next;
  end;
end;

procedure TfrmSelectionsProcessingDEF.GetLinked(const aOptionCode: string;
  const aChecked: Boolean);
begin
  qryLinked.Filter := 'MainOptionCode = '+QuotedStr(aOptionCode);
  qryLinked.First;
  while not qryLinked.eof do
  begin
    if mSelections.Locate('OptionCode',qryLinked.FieldByName('OptionCode').AsString,[]) then
    begin
      mSelections.Edit;
      mSelections.FieldByName('OptionDisabled').AsBoolean := not(aChecked);
      if mSelections.FieldByName('OptionDisabled').AsBoolean then  mSelections.FieldByName('Selected').AsBoolean := False;
      mSelections.Post;
    end;
    qryLinked.Next;
  end;
end;

procedure TfrmSelectionsProcessingDEF.GetTotalAmount;
var
  fTotal, fUpgrade, fOCIP: Currency;
  iQty: integer;
begin
  fTotal := 0;
  fUpgrade := 0;
  fOCIP := 0;
  iQty := 0;
  mSelections.DisableControls;
  fTotal := qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;

  mSelections.First;
  while not mSelections.eof do
  begin
    iQty := 0;
    if (mSelections.FieldByName('Selected').AsBoolean) and (mSelections.FieldByName('Qty').AsInteger <> 0) then
      iQty := mSelections.FieldByName('Qty').AsInteger
    else
    begin
      if (mSelections.FieldByName('Selected').AsBoolean) and (mSelections.FieldByName('Qty').AsInteger = 0) then
        iQty := 1;
    end;

    if (mSelections.FieldByName('Selected').AsBoolean) then
      fTotal := fTotal + StrToFloatDef(mSelections.FieldByName('Price').AsString,0) * iQty;
    mSelections.Next;
  end;
  mSelections.EnableControls;

  fUpgrade := fTotal - qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;
  edtUpgradeAmount.Value := fUpgrade;
  fOCIP := (fTotal * (qryJobInfo.FieldByName('OCIP').AsCurrency/100)) * -1;
  edtOCIP.Value := fOCIP;
  edtTotalAmount.Value := fTotal + fOCIP;
end;

procedure TfrmSelectionsProcessingDEF.lcbChoice2PropertiesCloseUp(
  Sender: TObject);
var
  iRecord: integer;
  sChoice2: String;
begin
  iRecord := TcxDBLookupComboBox(Sender).Properties.Grid.DataController.FocusedDataRowIndex;
  sChoice2 := VarToStr(TcxDBLookupComboBox(Sender).Properties.Grid.DataController.GetValue(iRecord,0));
end;

procedure TfrmSelectionsProcessingDEF.LoadPackage(const aPackageID: integer);
var
  fTotal, fUpgrade, fOCIP: Currency;
  iQty: integer;
begin
  Screen.Cursor := crSQLWait;
  fTotal := 0;
  iQty := 0;

  FLoading := True;
  mSelections.DisableControls;
  fTotal := qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;

  mSelections.Close;
  mSelections.Open;

  qryLoadPackage.Close;
  qryLoadPackage.Parameters.ParamByName('JobID').Value := FJobID;
  qryLoadPackage.Parameters.ParamByName('ContractAddendumID').Value := qryJobInfo.FieldByName('ContractAddendumID').AsInteger;
  qryLoadPackage.Parameters.ParamByName('PlanID').Value := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryLoadPackage.Parameters.ParamByName('PackageID').Value := aPackageID;
  qryLoadPackage.Open;
  while not qryLoadPackage.eof do
  begin
    mSelections.Insert;
	  mSelections.FieldByName('ContractAddendumID').AsInteger := qryLoadPackage.FieldByName('ContractAddendumID').AsInteger;
	  mSelections.FieldByName('PlanID').AsInteger := qryLoadPackage.FieldByName('PlanID').AsInteger;
	  mSelections.FieldByName('OptionID').AsInteger := qryLoadPackage.FieldByName('OptionID').AsInteger;
	  mSelections.FieldByName('OptionsCategoryID').AsInteger := qryLoadPackage.FieldByName('OptionsCategoryID').AsInteger;
	  mSelections.FieldByName('OptionsSubCategoryID').AsInteger := qryLoadPackage.FieldByName('OptionsSubCategoryID').AsInteger;
	  mSelections.FieldByName('OptionCategory').AsString := qryLoadPackage.FieldByName('OptionCategory').AsString;
	  mSelections.FieldByName('OptionSubCategory').AsString := qryLoadPackage.FieldByName('OptionSubCategory').AsString;
	  mSelections.FieldByName('OptionDescription').AsString := qryLoadPackage.FieldByName('OptionDescription').AsString;
	  mSelections.FieldByName('OptionCode').AsString := qryLoadPackage.FieldByName('OptionCode').AsString;
	  mSelections.FieldByName('Choice1').AsString := qryLoadPackage.FieldByName('Choice1').AsString;
	  mSelections.FieldByName('HasChoice1').AsBoolean := qryLoadPackage.FieldByName('HasChoice1').AsBoolean;
	  mSelections.FieldByName('Choice2').AsString := qryLoadPackage.FieldByName('Choice2').AsString;
	  mSelections.FieldByName('HasChoice2').AsBoolean := qryLoadPackage.FieldByName('HasChoice2').AsBoolean;
	  mSelections.FieldByName('Price').AsString := qryLoadPackage.FieldByName('Price').AsString;
	  mSelections.FieldByName('JobID').AsInteger := FJobID;
 	  mSelections.FieldByName('LocationID').AsInteger := qryLoadPackage.FieldByName('LocationID').AsInteger;
	  mSelections.FieldByName('Qty').AsInteger := qryLoadPackage.FieldByName('Qty').AsInteger;
	  mSelections.FieldByName('HasQty').AsBoolean := qryLoadPackage.FieldByName('HasQty').AsBoolean;
	  mSelections.FieldByName('HasLocation').AsBoolean := qryLoadPackage.FieldByName('HasLocation').AsBoolean;
    mSelections.FieldByName('Selected').AsBoolean := qryLoadPackage.FieldByName('Selected').AsBoolean;

//    if qryLoadPackage.FieldByName('Selected').AsInteger  = 1 then
//      mSelections.FieldByName('Selected').AsBoolean := true
//    else
//      mSelections.FieldByName('Selected').AsBoolean := false;
	  mSelections.FieldByName('SortOrder').AsInteger := qryLoadPackage.FieldByName('SortOrder').AsInteger;
	  mSelections.FieldByName('PackageID').AsInteger := qryLoadPackage.FieldByName('PackageID').AsInteger;
	  mSelections.FieldByName('Comments').AsString := qryLoadPackage.FieldByName('Comments').AsString;
	  mSelections.FieldByName('SortOptionCategory').AsString := qryLoadPackage.FieldByName('SortOptionCategory').AsString;
    mSelections.Post;

    if mSelections.FieldByName('Qty').AsInteger <> 0 then
      iQty := mSelections.FieldByName('Qty').AsInteger
    else
    begin
      if (mSelections.FieldByName('Selected').AsBoolean) and (mSelections.FieldByName('Qty').AsInteger = 0) then
        iQty := 1;
    end;

    if (mSelections.FieldByName('Selected').AsBoolean) then
      fTotal := fTotal + StrToFloatDef(qryLoadPackage.FieldByName('Price').AsString,0) * iQty;

    qryLoadPackage.Next;
  end;
  qryLoadPackage.Close;

  fUpgrade := fTotal - qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;
  edtUpgradeAmount.Value := fUpgrade;
  fOCIP := (fTotal * (qryJobInfo.FieldByName('OCIP').AsCurrency/100)) * -1;
  edtOCIP.Value := fOCIP;
  edtTotalAmount.Value := fTotal + fOCIP;

  mSelections.First;
  mSelections.EnableControls;
  tvSelections.Controller.FocusedRowIndex := 0;
  tvSelections.DataController.Groups.FullExpand;

  FLoading := False;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessingDEF.LoadSelections;
var
  fTotal, fUpgrade, fOCIP: Currency;
  iQty: integer;
begin
  Screen.Cursor := crSQLWait;
  fUpgrade := 0;
  fOCIP := 0;
  fTotal := 0;
  iQty := 0;

  FLoading := True;
  mSelections.DisableControls;
  fTotal := qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;

  mSelections.Close;
  mSelections.Open;

  qryLoadSelections.Close;
  qryLoadSelections.Parameters.ParamByName('JobID').Value := FJobID;
  qryLoadSelections.Parameters.ParamByName('ContractAddendumID').Value := qryJobInfo.FieldByName('ContractAddendumID').AsInteger;
  qryLoadSelections.Parameters.ParamByName('PlanID').Value := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryLoadSelections.Open;
  while not qryLoadSelections.eof do
  begin
    mSelections.Insert;
	  mSelections.FieldByName('ContractAddendumID').AsInteger := qryLoadSelections.FieldByName('ContractAddendumID').AsInteger;
	  mSelections.FieldByName('PlanID').AsInteger := qryLoadSelections.FieldByName('PlanID').AsInteger;
	  mSelections.FieldByName('OptionID').AsInteger := qryLoadSelections.FieldByName('OptionID').AsInteger;
	  mSelections.FieldByName('OptionsCategoryID').AsInteger := qryLoadSelections.FieldByName('OptionsCategoryID').AsInteger;
	  mSelections.FieldByName('OptionsSubCategoryID').AsInteger := qryLoadSelections.FieldByName('OptionsSubCategoryID').AsInteger;
	  mSelections.FieldByName('OptionCategory').AsString := qryLoadSelections.FieldByName('OptionCategory').AsString;
	  mSelections.FieldByName('OptionSubCategory').AsString := qryLoadSelections.FieldByName('OptionSubCategory').AsString;
	  mSelections.FieldByName('OptionDescription').AsString := qryLoadSelections.FieldByName('OptionDescription').AsString;
	  mSelections.FieldByName('OptionCode').AsString := qryLoadSelections.FieldByName('OptionCode').AsString;
	  mSelections.FieldByName('Choice1').AsString := qryLoadSelections.FieldByName('Choice1').AsString;
	  mSelections.FieldByName('HasChoice1').AsBoolean := qryLoadSelections.FieldByName('HasChoice1').AsBoolean;
	  mSelections.FieldByName('Choice2').AsString := qryLoadSelections.FieldByName('Choice2').AsString;
	  mSelections.FieldByName('HasChoice2').AsBoolean := qryLoadSelections.FieldByName('HasChoice2').AsBoolean;
	  mSelections.FieldByName('Price').AsString := qryLoadSelections.FieldByName('Price').AsString;
	  mSelections.FieldByName('JobID').AsInteger := FJobID;
 	  mSelections.FieldByName('LocationID').AsInteger := qryLoadSelections.FieldByName('LocationID').AsInteger;
	  mSelections.FieldByName('Qty').AsInteger := qryLoadSelections.FieldByName('Qty').AsInteger;
	  mSelections.FieldByName('HasQty').AsBoolean := qryLoadSelections.FieldByName('HasQty').AsBoolean;
	  mSelections.FieldByName('HasLocation').AsBoolean := qryLoadSelections.FieldByName('HasLocation').AsBoolean;
    mSelections.FieldByName('Selected').AsBoolean := qryLoadSelections.FieldByName('Selected').AsBoolean;

//    if qryLoadSelections.FieldByName('Selected').AsInteger  = 1 then
//      mSelections.FieldByName('Selected').AsBoolean := true
//    else
//      mSelections.FieldByName('Selected').AsBoolean := false;
	  mSelections.FieldByName('SortOrder').AsInteger := qryLoadSelections.FieldByName('SortOrder').AsInteger;
	  mSelections.FieldByName('PackageID').AsInteger := qryLoadSelections.FieldByName('PackageID').AsInteger;
	  mSelections.FieldByName('Comments').AsString := qryLoadSelections.FieldByName('Comments').AsString;
    mSelections.FieldByName('OptionDisabled').AsBoolean := qryLoadSelections.FieldByName('OptionDisabled').AsBoolean;
	  mSelections.FieldByName('SortOptionCategory').AsString := qryLoadSelections.FieldByName('SortOptionCategory').AsString;
    mSelections.Post;

    if mSelections.FieldByName('Qty').AsInteger <> 0 then
      iQty := mSelections.FieldByName('Qty').AsInteger
    else
    begin
      if (mSelections.FieldByName('Selected').AsBoolean) and (mSelections.FieldByName('Qty').AsInteger = 0) then
        iQty := 1;
    end;

    if (mSelections.FieldByName('Selected').AsBoolean) then
      fTotal := fTotal + StrToFloatDef(qryLoadSelections.FieldByName('Price').AsString,0) * iQty;

    qryLoadSelections.Next;
  end;
  qryLoadSelections.Close;

  fUpgrade := fTotal - qryJobInfo.FieldByName('BaseHouseamount').AsCurrency;
  edtUpgradeAmount.Value := fUpgrade;
  fOCIP := (fTotal * (qryJobInfo.FieldByName('OCIP').AsCurrency/100)) * -1;
  edtOCIP.Value := fOCIP;
  edtTotalAmount.Value := fTotal + fOCIP;

  mSelections.First;
  mSelections.EnableControls;
  tvSelections.Controller.FocusedRowIndex := 0;
  tvSelections.DataController.Groups.FullExpand;

  FLoading := False;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessingDEF.mSelectionsAfterPost(DataSet: TDataSet);
begin
  if not(FLoading) then GetTotalAmount;
end;

procedure TfrmSelectionsProcessingDEF.mSelectionsBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Selected').AsBoolean) then
  begin
    DataSet.FieldByName('Qty').Clear;
    DataSet.FieldByName('LocationID').Clear;
  end;
end;

procedure TfrmSelectionsProcessingDEF.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FProjectID := DataSet.FieldByName('ProjectID').AsInteger;
end;

procedure TfrmSelectionsProcessingDEF.SaveSelections;
begin
//  if SelectionsValid then
  begin
    mSelections.DisableControls;
    mSelections.First;
    while not mSelections.eof do
    begin
      if mSelections.FieldByName('PackageID').AsInteger > 0 then
      begin
        updPackage.Parameters.ParamByName('PackageID').Value := mSelections.FieldByName('PackageID').AsInteger;
        updPackage.Parameters.ParamByName('Selected').Value := mSelections.FieldByName('Selected').AsBoolean;
        updPackage.Execute;
      end
      else
      begin
        cmdSaveLotOptions.Parameters.ParamByName('ContractAddendumID').Value := mSelections.FieldByName('ContractAddendumID').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('PlanID').Value := mSelections.FieldByName('PlanID').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('OptionID').Value := mSelections.FieldByName('OptionID').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('Choice1').Value := mSelections.FieldByName('Choice1').AsString;
        cmdSaveLotOptions.Parameters.ParamByName('Choice2').Value := mSelections.FieldByName('Choice2').AsString;
        cmdSaveLotOptions.Parameters.ParamByName('JobID').Value := mSelections.FieldByName('JobID').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('LocationID').Value := mSelections.FieldByName('LocationID').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('Qty').Value := mSelections.FieldByName('Qty').AsInteger;
        cmdSaveLotOptions.Parameters.ParamByName('Selected').Value := mSelections.FieldByName('Selected').AsBoolean;
        cmdSaveLotOptions.Parameters.ParamByName('Comments').Value := mSelections.FieldByName('Comments').AsString;
        cmdSaveLotOptions.Execute;
      end;
      mSelections.Next;
    end;
    FSelectionsChanged := False;
    mSelections.EnableControls;
    LoadSelections;
  end;
end;

function TfrmSelectionsProcessingDEF.SelectionsValid: boolean;
var
  iFinishSelectionCount, iHardwareSelectionCount: integer;
begin
  Result := True;
  iFinishSelectionCount := 0;
  iHardwareSelectionCount := 0;

  mSelections.DisableControls;
  mSelections.First;
  while not mSelections.eof do
  begin
    if (mSelections.FieldByName('OptionsCategoryID').AsInteger = 2) and (ContainsText(mSelections.FieldByName('OptionSubCategory').AsString,'Level')) then
    begin
      if mSelections.FieldByName('Selected').AsBoolean then Inc(iFinishSelectionCount);
    end;

    if (mSelections.FieldByName('OptionsCategoryID').AsInteger = 3) and (ContainsText(mSelections.FieldByName('OptionSubCategory').AsString,'Level')) then
    begin
      if mSelections.FieldByName('Selected').AsBoolean then Inc(iHardwareSelectionCount);
    end;

    mSelections.Next;
  end;
  mSelections.EnableControls;
  mSelections.First;

  if iFinishSelectionCount = 0 then
  begin
    MessageDlg('Please Select as least 1 Cabinet Finish & Door Option.', mtError, [mbOK], 0);
    Result := False;
    Exit;
  end;

  if iFinishSelectionCount > 1 then
  begin
    MessageDlg('Please Select only 1 Cabinet Finish & Door Option.', mtError, [mbOK], 0);
    Result := False;
    Exit;
  end;

  if iHardwareSelectionCount = 0 then
  begin
    MessageDlg('Please Select as least 1 Hardware Option.', mtError, [mbOK], 0);
    Result := False;
    Exit;
  end;

  if iHardwareSelectionCount > 1 then
  begin
    MessageDlg('Please Select only 1 Hardware Option.', mtError, [mbOK], 0);
    Result := False;
    Exit;
  end;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsChoice1GetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  iRecordID: integer;
  sOptionID: String;
begin
  iRecordID:= tvSelections.Controller.SelectedRecords[0].RecordIndex;;
  sOptionID := VarToStr(tvSelections.DataController.GetValue(iRecordID, tvSelectionsOptionID.Index));

  qryChoices1.Close;
  qryChoices1.Parameters.ParamByName('OptionsCabinetsID').Value := StrToIntDef(sOptionID,0);
  qryChoices1.Open;

  AProperties := lcbChoice1.Properties;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsChoice1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasChoice: String;
  sChoice: String;
begin
  inherited;
  sChoice := VarToStr(ARecord.Values[Aitem.Index]);

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasChoice1');
  sHasChoice := VarToStr(ARecord.Values[Column.Index]);

  if sHasChoice = 'False' then aStyle := dmProdSchedule.styNotRequired;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsChoice2GetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  iRecordID: integer;
  sOptionID: String;
begin
  iRecordID:= tvSelections.Controller.SelectedRecords[0].RecordIndex;;
  sOptionID := VarToStr(tvSelections.DataController.GetValue(iRecordID, tvSelectionsOptionID.Index));

  qryChoices2.Close;
  qryChoices2.Parameters.ParamByName('OptionsCabinetsID').Value := StrToIntDef(sOptionID,0);
  qryChoices2.Open;

  AProperties := lcbChoice2.Properties;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsChoice2StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasChoice: String;
  sChoice: String;
begin
  inherited;
  sChoice := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasChoice2');
  sHasChoice := VarToStr(ARecord.Values[Column.Index]);
  if sHasChoice = 'False' then aStyle := dmProdSchedule.styNotRequired;

  sChoice := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('Choice2Disabled');
  sHasChoice := VarToStr(ARecord.Values[Column.Index]);
  if sHasChoice = 'True' then aStyle := dmProdSchedule.styDisabled;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
//  AAllow := False;
  if (AItem = tvSelectionsSelected) then AAllow := True;

  if (tvSelectionsSelected.EditValue = 'True') then
  begin
    if (AItem = tvSelectionsChoice1) or (AItem = tvSelectionsChoice2) or (AItem = tvSelectionsComments) then AAllow := True;
    if (tvSelectionsHasQty.EditValue = 'True') and (AItem = tvSelectionsQty) then AAllow := True;
    if (tvSelectionsHasLocation.EditValue = 'True') and (AItem = tvSelectionsLocationID) then AAllow := True;
  end;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsLocationIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasLocation: String;
  sLocation: String;
begin
  inherited;
  sLocation := VarToStr(ARecord.Values[Aitem.Index]);

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasLocation');
  sHasLocation := VarToStr(ARecord.Values[Column.Index]);

  if not(sHasLocation = 'True') then aStyle := dmProdSchedule.styNotRequired;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsPriceGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  fPrice: Double;
begin
  if TryStrToFloat(AText, fPrice) then
    AText := FormatCurr('$,0',fPrice);
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasQty: String;
  sQty: String;
begin
  inherited;
  sQty := VarToStr(ARecord.Values[Aitem.Index]);

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasQty');
  sHasQty := VarToStr(ARecord.Values[Column.Index]);

  if not(sHasQty = 'True') then aStyle := dmProdSchedule.styNotRequired;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsSelectedGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if ContainsText(VarToStr(ARecord.Values[tvSelectionOptionDisabled.Index]),'true') then
    AProperties := chkDisabled.Properties
  else
    AProperties := chkEnabled.Properties;
end;

procedure TfrmSelectionsProcessingDEF.tvSelectionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('OptionDisabled');

  if (UhOhColumn <> nil) and (ContainsText(VarToStr(ARecord.Values[UhOhColumn.Index]),'true')) then
    aStyle := dmProdSchedule.styDisabled;
end;

procedure TfrmSelectionsProcessingDEF.UpdateSelectedPackage(
  const aPackageID: integer);
begin
  updPackageSelected.Parameters.ParamByName('PackageID').Value := aPackageID;
  updPackageSelected.Execute;
end;

end.
