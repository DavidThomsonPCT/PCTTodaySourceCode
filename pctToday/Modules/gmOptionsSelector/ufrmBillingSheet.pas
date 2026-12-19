unit ufrmBillingSheet;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, System.Actions,
  Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxMemo, cxCurrencyEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  frxClass, frxDBSet, frCoreClasses, System.UITypes, dxBarBuiltInMenu, cxPC,
  dxmdaset;

type
  TfrmBillingSheet = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    Panel1: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel3: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel11: TcxLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    cxLabel15: TcxLabel;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    cxLabel17: TcxLabel;
    cxDBTextEdit17: TcxDBTextEdit;
    pnlBilling: TJvCaptionPanel;
    cxLabel18: TcxLabel;
    cxDBTextEdit18: TcxDBTextEdit;
    cxLabel19: TcxLabel;
    cxDBTextEdit19: TcxDBTextEdit;
    cxLabel20: TcxLabel;
    cxDBTextEdit20: TcxDBTextEdit;
    pnlNotes: TJvCaptionPanel;
    datBillingNotes: TFDQuery;
    dsBillingNotes: TDataSource;
    JvCaptionPanel6: TJvCaptionPanel;
    qryProcess: TFDQuery;
    dsProcess: TDataSource;
    mInvoiceProcess: TcxDBMemo;
    mNotes: TcxDBMemo;
    cxLabel25: TcxLabel;
    btnPrint: TToolButton;
    frxBillingSheet1: TfrxReport;
    frxDBBillingDetails: TfrxDBDataset;
    frxDBBilling: TfrxDBDataset;
    frxDBJobInfo: TfrxDBDataset;
    frxDBProcess: TfrxDBDataset;
    qrySelectedOptions: TFDQuery;
    dsSelectedOptions: TDataSource;
    cxPageControl1: TcxPageControl;
    tsVersion1: TcxTabSheet;
    JvCaptionPanel4: TJvCaptionPanel;
    cxLabel22: TcxLabel;
    edtBaseHouseAmount: TcxDBCurrencyEdit;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    cxLabel26: TcxLabel;
    grdSelectedOptions: TcxGrid;
    tvSelectedOptions: TcxGridDBTableView;
    tvSelectedOptionsJobID: TcxGridDBColumn;
    tvSelectedOptionsProjectOptionsPricingProgramID: TcxGridDBColumn;
    tvSelectedOptionsOptionCode: TcxGridDBColumn;
    tvSelectedOptionsOptionDescription: TcxGridDBColumn;
    tvSelectedOptionsChoice1: TcxGridDBColumn;
    tvSelectedOptionsChoice2: TcxGridDBColumn;
    tvSelectedOptionsQty: TcxGridDBColumn;
    tvSelectedOptionsPrice: TcxGridDBColumn;
    tvSelectedOptionsOptionSortOrder: TcxGridDBColumn;
    tvSelectedOptionsCalcPrice: TcxGridDBColumn;
    lvSelectedOptions: TcxGridLevel;
    edtUpgradeAmount: TcxDBCurrencyEdit;
    edtTotalContractAmount: TcxDBCurrencyEdit;
    edtOCIPAmount: TcxDBCurrencyEdit;
    tsVersion2: TcxTabSheet;
    tsVersion3: TcxTabSheet;
    tsVersion4: TcxTabSheet;
    tsVersion5: TcxTabSheet;
    tsVersion6: TcxTabSheet;
    cxLabel10: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxLabel21: TcxLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxLabel27: TcxLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxLabel28: TcxLabel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxLabel29: TcxLabel;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxLabel30: TcxLabel;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxLabel31: TcxLabel;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxLabel32: TcxLabel;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxLabel33: TcxLabel;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxLabel34: TcxLabel;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    cxLabel35: TcxLabel;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxLabel36: TcxLabel;
    cxDBCurrencyEdit12: TcxDBCurrencyEdit;
    cxLabel37: TcxLabel;
    cxDBCurrencyEdit13: TcxDBCurrencyEdit;
    cxLabel38: TcxLabel;
    cxDBCurrencyEdit14: TcxDBCurrencyEdit;
    grdBillingSheets: TcxGrid;
    tvBillingSheets: TcxGridDBTableView;
    lvBillingSheets: TcxGridLevel;
    cxLabel39: TcxLabel;
    cxDBCurrencyEdit15: TcxDBCurrencyEdit;
    cxLabel40: TcxLabel;
    cxDBCurrencyEdit16: TcxDBCurrencyEdit;
    cxLabel41: TcxLabel;
    cxDBCurrencyEdit17: TcxDBCurrencyEdit;
    tvBillingSheetsID: TcxGridDBColumn;
    tvBillingSheetsJobID: TcxGridDBColumn;
    tvBillingSheetsPONumber: TcxGridDBColumn;
    tvBillingSheetsAmount: TcxGridDBColumn;
    tvBillingSheetsComment: TcxGridDBColumn;
    tvBillingSheetsInvoiceDate: TcxGridDBColumn;
    tvBillingSheetsInvoiceNumber: TcxGridDBColumn;
    tvBillingSheetsInvoiceAmount: TcxGridDBColumn;
    frxDBBillingSheet: TfrxDBDataset;
    frxBillingSheet2: TfrxReport;
    frxBillingSheet3: TfrxReport;
    frxBillingSheet4: TfrxReport;
    frxBillingSheet5: TfrxReport;
    frxBillingSheet6: TfrxReport;
    datBillingSheetDetails: TFDQuery;
    dsBillingSheetDetails: TDataSource;
    tsVersion7: TcxTabSheet;
    cxLabel42: TcxLabel;
    cxDBCurrencyEdit18: TcxDBCurrencyEdit;
    cxLabel43: TcxLabel;
    cxDBCurrencyEdit19: TcxDBCurrencyEdit;
    cxLabel44: TcxLabel;
    cxDBCurrencyEdit20: TcxDBCurrencyEdit;
    cxLabel45: TcxLabel;
    cxDBCurrencyEdit21: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxLabel46: TcxLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    cxLabel47: TcxLabel;
    cxDBTextEdit15: TcxDBTextEdit;
    cxLabel48: TcxLabel;
    cxDBTextEdit21: TcxDBTextEdit;
    cxLabel49: TcxLabel;
    cxDBTextEdit22: TcxDBTextEdit;
    cxLabel50: TcxLabel;
    cxDBTextEdit23: TcxDBTextEdit;
    cxLabel51: TcxLabel;
    cxDBTextEdit24: TcxDBTextEdit;
    JvCaptionPanel7: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    tvOptions: TcxGridDBTableView;
    lvOptions: TcxGridLevel;
    grdOptions: TcxGrid;
    tvOptionsJobID: TcxGridDBColumn;
    tvOptionsProjectOptionsPricingProgramID: TcxGridDBColumn;
    tvOptionsOptionCode: TcxGridDBColumn;
    tvOptionsOptionDescription: TcxGridDBColumn;
    tvOptionsExtPrice: TcxGridDBColumn;
    frxBillingSheet7: TfrxReport;
    frxDBSelectedOptions: TfrxDBDataset;
    mPOs: TdxMemData;
    mPOsPONumber: TStringField;
    mPOsAmount: TCurrencyField;
    mPOsComment: TStringField;
    mPOsInvoiceDate: TStringField;
    mPOsInvoiceNumber: TStringField;
    mPOsInvoiceAmount: TCurrencyField;
    mPOssAmount: TStringField;
    datBillingSheetDetailsID: TFDAutoIncField;
    datBillingSheetDetailsJobID: TIntegerField;
    datBillingSheetDetailsPONumber: TStringField;
    datBillingSheetDetailsAmount: TCurrencyField;
    datBillingSheetDetailsComment: TStringField;
    datBillingSheetDetailsInvoiceDate: TSQLTimeStampField;
    datBillingSheetDetailsInvoiceNumber: TStringField;
    datBillingSheetDetailsInvoiceAmount: TCurrencyField;
    datBillingSheetDetailssAmount: TStringField;
    cxLabel52: TcxLabel;
    cxDBCurrencyEdit22: TcxDBCurrencyEdit;
    cxLabel53: TcxLabel;
    cxDBCurrencyEdit23: TcxDBCurrencyEdit;
    cxLabel54: TcxLabel;
    cxDBCurrencyEdit24: TcxDBCurrencyEdit;
    cxLabel55: TcxLabel;
    cxDBCurrencyEdit25: TcxDBCurrencyEdit;
    cxLabel56: TcxLabel;
    cxDBCurrencyEdit26: TcxDBCurrencyEdit;
    mPOsID: TIntegerField;
    mPOsJobID: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datBillingNotesNewRecord(DataSet: TDataSet);
    procedure btnPrintClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure datBillingSheetDetailsNewRecord(DataSet: TDataSet);
    procedure tvOptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure mPOsCalcFields(DataSet: TDataSet);
    procedure datBillingSheetDetailsCalcFields(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    FVersion: integer;
    FVersionID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property Version: integer read FVersion write FVersion;
    property VersionID: integer read FVersionID write FVersionID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmBillingSheet: TfrmBillingSheet;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmBillingSheet.acCancelExecute(Sender: TObject);
begin
  datBillingNotes.Cancel;
  datBillingSheetDetails.Cancel;
end;

procedure TfrmBillingSheet.acSaveExecute(Sender: TObject);
begin
  if datBillingNotes.State in [dsEdit, dsinsert] then datBillingNotes.Post;
  if datBillingSheetDetails.State in [dsEdit, dsinsert] then datBillingSheetDetails.Post;
end;

procedure TfrmBillingSheet.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBillingNotes.Active and (datBillingNotes.State in [dsEdit, dsInsert])) or
     (datBillingSheetDetails.Active and (datBillingSheetDetails.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBillingSheet.btnPrintClick(Sender: TObject);
var
  I: integer;
begin
  if datBillingNotes.State in [dsEdit, dsinsert] then datBillingNotes.Post;
  if datBillingSheetDetails.State in [dsEdit, dsinsert] then datBillingSheetDetails.Post;

  datBillingSheetDetails.DisableControls;
  mPOs.Close;
  mPOs.Open;

  datBillingSheetDetails.First;
  while not datBillingSheetDetails.eof do
  begin
    mPOs.Insert;
    mPOs.FieldByName('PONumber').AsString := datBillingSheetDetails.FieldByName('PONumber').AsString;
    mPOs.FieldByName('Amount').AsCurrency := datBillingSheetDetails.FieldByName('Amount').AsCurrency;
    mPOs.FieldByName('Comment').AsString := datBillingSheetDetails.FieldByName('Comment').AsString;
    mPOs.Post;
    datBillingSheetDetails.Next;
  end;

  for i := datBillingSheetDetails.RecordCount to 6 do
  begin
    mPOs.Append;
    mPOs.Post;
  end;

  datBillingSheetDetails.First;
  datBillingSheetDetails.EnableControls;

  if FVersion = 0 then
  begin
    MessageDlg('No Billing Sheet assigned to this Contractor/Developer', mtError, [mbOK], 0);
  end
  else
  begin
    if FVersion = 7 then frxDBBillingSheet.DataSet := mPOs;

    case FVersion of
      1: if frxBillingSheet1.PrepareReport then frxBillingSheet1.ShowPreparedReport;
      2: if frxBillingSheet2.PrepareReport then frxBillingSheet2.ShowPreparedReport;
      3: if frxBillingSheet3.PrepareReport then frxBillingSheet3.ShowPreparedReport;
      4: if frxBillingSheet4.PrepareReport then frxBillingSheet4.ShowPreparedReport;
      5: if frxBillingSheet5.PrepareReport then frxBillingSheet5.ShowPreparedReport;
      6: if frxBillingSheet6.PrepareReport then frxBillingSheet6.ShowPreparedReport;
      7: if frxBillingSheet7.PrepareReport then frxBillingSheet7.ShowPreparedReport;
    end;
  end;
end;

procedure TfrmBillingSheet.datBillingNotesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmBillingSheet.datBillingSheetDetailsCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Amount').AsCurrency = 0 then
    DataSet.FieldByName('sAmount').AsString := ''
  else
    DataSet.FieldByName('sAmount').AsString := FormatCurr('$#,##0.00',DataSet.FieldByName('Amount').AsCurrency);
end;

procedure TfrmBillingSheet.datBillingSheetDetailsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmBillingSheet.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datBillingNotes.State in [dsEdit, dsinsert]) or (datBillingSheetDetails.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datBillingNotes.State in [dsEdit, dsinsert] then datBillingNotes.Post;
      if datBillingSheetDetails.State in [dsEdit, dsinsert] then datBillingSheetDetails.Post;
    end
    else
    begin
      datBillingNotes.Cancel;
      datBillingSheetDetails.Cancel;
    end;
   end;
end;

procedure TfrmBillingSheet.FormCreate(Sender: TObject);
begin
  if FVersion = 0 then FVersion := 1;
end;

procedure TfrmBillingSheet.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs := True;
  cxPageControl1.Height := cxPageControl1.Height - 25;
  case FVersion of
    1: begin
        cxPageControl1.ActivePageIndex := 0;
        Self.Caption := 'Billing (Version 1)';
    end;
    2: begin
        cxPageControl1.ActivePageIndex := 1;
        Self.Caption := 'Billing (Version 2)';
    end;
    3: begin
        cxPageControl1.ActivePageIndex := 2;
        Self.Caption := 'Billing (Version 3)';
    end;
    4: begin
        cxPageControl1.ActivePageIndex := 3;
        Self.Caption := 'Billing (Version 4)';
    end;
    5: begin
        cxPageControl1.ActivePageIndex := 4;
        Self.Caption := 'Billing (Version 5)';
    end;
    6: begin
        cxPageControl1.ActivePageIndex := 5;
        Self.Caption := 'Billing (Version 6)';
    end;
    7: begin
        cxPageControl1.ActivePageIndex := 6;
        Self.Caption := 'Billing (Version 7)';
    end;
  end;

  datBillingSheetDetails.Close;
  datBillingSheetDetails.ParamByName('JobID').AsInteger := FJobID;
  datBillingSheetDetails.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.ParamByName('VersionID').AsInteger := FVersionID;
  qryJobInfo.Open();

  datBillingNotes.Close;
  datBillingNotes.ParamByName('JobID').AsInteger := FJobID;
  datBillingNotes.Open();

  qrySelectedOptions.Close;
  qrySelectedOptions.ParamByName('JobID').AsInteger := FJobID;
  qrySelectedOptions.ParamByName('VersionID').AsInteger := FVersionID;
  qrySelectedOptions.Open();

  qryProcess.Close;
  qryProcess.ParamByName('BuilderID').AsInteger := qryJobInfo.FieldByName('BuilderID').AsInteger;
  qryProcess.Open();
  ToolBar1.SetFocus;
end;

procedure TfrmBillingSheet.mPOsCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Amount').AsCurrency = 0 then
    DataSet.FieldByName('sAmount').AsString := ''
  else
    DataSet.FieldByName('sAmount').AsString := FormatCurr('$#,##0.00',DataSet.FieldByName('Amount').AsCurrency);
end;

procedure TfrmBillingSheet.tvOptionsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
