unit ufrmInstallSchedWo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCheckBox, cxMemo, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxDropDownEdit, cxDBEdit, cxMaskEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, ADODB, dxSkinscxPCPainter, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmInstallSchedWo = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    pnlInstall: TJvCaptionPanel;
    lblLoggedInBy: TLabel;
    lblLoggedInDate: TLabel;
    lblNumMissing: TcxLabel;
    edMfgMissingItems: TcxDBTextEdit;
    lblMissingDescription: TcxLabel;
    memMfgMissingComments: TcxDBMemo;
    edLoggedInByWO: TcxDBTextEdit;
    edLoggedInDateWO: TcxDBDateEdit;
    edDelCommit: TcxDBDateEdit;
    lblReasonForMissing: TcxLabel;
    memMfgMissingReasons: TcxDBMemo;
    lblComDelivery: TcxLabel;
    lblComInstall: TcxLabel;
    edInstCommit: TcxDBDateEdit;
    lblDelDriver: TcxLabel;
    edDriver: TcxDBTextEdit;
    lblInstallCrew: TcxLabel;
    edInstallCrew: TcxDBTextEdit;
    edTargetShop: TcxDBDateEdit;
    lblCCD: TcxLabel;
    lblCDD: TcxLabel;
    edCommittedDelivery: TcxDBDateEdit;
    lblWoComments: TcxLabel;
    memComments: TcxDBMemo;
    lblWoType: TcxLabel;
    cbType: TcxDBComboBox;
    edWoReceivedMFG: TcxDBDateEdit;
    lblReceived: TcxLabel;
    edwoEngineered: TcxDBDateEdit;
    lblEngineered: TcxLabel;
    edwoManufactured: TcxDBDateEdit;
    lblManufactured: TcxLabel;
    edWOFinished: TcxDBDateEdit;
    lblFinished: TcxLabel;
    edWoCompleted: TcxDBDateEdit;
    lblCompleted: TcxLabel;
    edWODelivered: TcxDBDateEdit;
    lblDelivered: TcxLabel;
    edWoInstalled: TcxDBDateEdit;
    lblInstalled: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    lblJobName: TLabel;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    lblJobLocation: TLabel;
    edJobnum: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblContractor: TcxLabel;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    pnlPartsInfo: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvPartsInfo: TcxGridDBTableView;
    gvPartsInfoID: TcxGridDBColumn;
    gvPartsInfoJobID: TcxGridDBColumn;
    gvPartsInfoJobNum: TcxGridDBColumn;
    gvPartsInfoPart: TcxGridDBColumn;
    gvPartsInfoQuantity: TcxGridDBColumn;
    gvPartsInfoCategory: TcxGridDBColumn;
    gvPartsInfoParts: TcxGridDBColumn;
    gvPartsInfoInstructions: TcxGridDBColumn;
    gvPartsInfoWood_Type: TcxGridDBColumn;
    gvPartsInfoFinish_Type: TcxGridDBColumn;
    gvPartsInfoFinish_Color: TcxGridDBColumn;
    gvPartsInfoType: TcxGridDBColumn;
    gvPartsInfoMfgNotes: TcxGridDBColumn;
    gvPartsInfoFinishNotes: TcxGridDBColumn;
    gvPartsInfoMfgDate: TcxGridDBColumn;
    gvPartsInfoFinishDate: TcxGridDBColumn;
    gvPartsInfoMfgPLCom: TcxGridDBColumn;
    gvPartsInfoDelPLCom: TcxGridDBColumn;
    gvPartsInfoInstallPLCom: TcxGridDBColumn;
    gvPartsInfoLoggedInBy: TcxGridDBColumn;
    gvPartsInfoLoggedInDate: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    lblWoNum: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    procedure edWoCompletedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure gvPartsInfoMfgDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWoID : String;
  end;

var
  frmInstallSchedWo: TfrmInstallSchedWo;

implementation
uses ufrmInstallSchedule, udmInstallSchedule;
{$R *.dfm}

procedure TfrmInstallSchedWo.btnCancelClick(Sender: TObject);
begin
  inherited;

  frmInstallSchedule.qryWorkorders1.Cancel;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;

end;

procedure TfrmInstallSchedWo.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crSqlWait;

  // Post Workorder Info
  with frmInstallSchedule.qryWorkorders1 do begin
    Edit;
    Post;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  Screen.Cursor     := crArrow;
end;

procedure TfrmInstallSchedWo.edWoCompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
  var sSql : String;
begin
  inherited;
  if edWoCompleted.Text <> '' then begin
    if (StrToDate(edCommittedDelivery.Text) > StrToDate(edTargetShop.Text)) then begin
        edWODelivered.Text  := '1/1/1900';
        edWoInstalled.Text  := '1/1/1900';
        sSql := 'UPDATE Workorders SET Shipped = ''1/1/1900'' WHERE ID = '''+sWoID+''' ';
        frmInstallSchedule.ADOCommand1.CommandText := sSql;
        frmInstallSchedule.ADOCommand1.Execute;
    end;
  end;
  if edWoCompleted.Text = '' then begin
    edWODelivered.Clear;
    edWoInstalled.Clear;
    sSql := 'UPDATE Workorders SET Shipped = NULL WHERE ID = '''+sWoID+''' ';
    frmInstallSchedule.ADOCommand1.CommandText := sSql;
    frmInstallSchedule.ADOCommand1.Execute;
  end;

end;

procedure TfrmInstallSchedWo.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedWo.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmInstallSchedWo.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;


  // Load Job Information
  with frmInstallSchedule.qryInstall do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DelInstView ');
    Sql.Add('WHERE JobID = '''+sJobID+''' ');
    Open;
  end;
  // Load WO Information
  with frmInstallSchedule.qryWorkorders1 do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Workorders ');
    Sql.Add('WHERE ID = '''+sWoID+''' ');
    Open;
  end;
  // Load Parts Information
  with frmInstallSchedule.qryPartsList do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Workorder_Instructions ');
    Sql.Add('WHERE wonum = '''+sWoID+''' ');
    Open;
  end;

  lblWoNum.Caption := ' WO # '+sWoID+' ';
  dxComponentPrinter1Link1.ReportTitle.Text := 'Workorder #'+sWoID ;

  Screen.Cursor := crArrow;
end;

procedure TfrmInstallSchedWo.gvPartsInfoMfgDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
  AText := FormatDateTime('MM/DD/YY', StrToDateTime(AText));
end;

end.
