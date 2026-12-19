unit ufrmDeliverySchedWo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCheckBox, cxMemo, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, StdCtrls, cxDropDownEdit, cxDBEdit, cxMaskEdit,
  cxContainer, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
   dxPSContainerLnk, dxSkinscxPCPainter, cxCurrencyEdit,
  cxSpinEdit, cxTimeEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmDeliverySchedWo = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    pnlWorkorderInfo: TJvCaptionPanel;
    edCommittedDelivery: TcxDBDateEdit;
    lblCDD: TcxLabel;
    edTargetShop: TcxDBDateEdit;
    lblCCD: TcxLabel;
    edDelCommit: TcxDBDateEdit;
    lblComDelivery: TcxLabel;
    edInstCommit: TcxDBDateEdit;
    lblComInstall: TcxLabel;
    edDriver: TcxDBTextEdit;
    lblDelDriver: TcxLabel;
    memComments: TcxDBMemo;
    lblWoComments: TcxLabel;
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
    cbType: TcxDBComboBox;
    lblWoType: TcxLabel;
    edMfgMissingItems: TcxDBTextEdit;
    lblNumMissing: TcxLabel;
    lblMissingDescription: TcxLabel;
    memMfgMissingComments: TcxDBMemo;
    lblReasonForMissing: TcxLabel;
    memMfgMissingReasons: TcxDBMemo;
    lblLoggedInDate: TLabel;
    edLoggedInDateWO: TcxDBDateEdit;
    lblLoggedInBy: TLabel;
    edLoggedInByWO: TcxDBTextEdit;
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
    gvPartsInfoDeliveryCheck: TcxGridDBColumn;
    gvPartsInfoInstallCheck: TcxGridDBColumn;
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
    lblWoNum: TcxLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    pnlTruckSched: TJvCaptionPanel;
    Label5: TLabel;
    lblRoute: TLabel;
    lblVehicle: TLabel;
    lblDrivers: TLabel;
    lblHelper1: TLabel;
    lblHelper2: TLabel;
    lblStop: TLabel;
    lblDepartTime: TLabel;
    lblOnsiteTime: TLabel;
    lblCOD: TLabel;
    edShift: TcxDBComboBox;
    edRoute: TcxDBComboBox;
    edVehicle: TcxDBComboBox;
    edDrivers: TcxDBComboBox;
    edHelper1: TcxDBComboBox;
    edHelper2: TcxDBComboBox;
    edStop: TcxDBComboBox;
    edDepartTime: TcxDBTimeEdit;
    edOnsiteTime: TcxDBTimeEdit;
    edCOD: TcxDBCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edWoCompletedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    procedure gvPartsInfoMfgDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var sJobID, sWoID, sStart : String;
  end;

var
  frmDeliverySchedWo: TfrmDeliverySchedWo;

implementation
uses ufrmDeliverySchedule;
{$R *.dfm}

procedure TfrmDeliverySchedWo.btnCancelClick(Sender: TObject);
begin
  inherited;

  frmDeliverySchedule.qryWorkorders2.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmDeliverySchedWo.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crSQLWait;

  // Post Workorder Info
  with frmDeliverySchedule.qryWorkorders2 do begin
    Edit;
    Post;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  Screen.Cursor     := crArrow;
end;

procedure TfrmDeliverySchedWo.edWoCompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
  var sSql : String;
begin
  inherited;
  if edWoCompleted.Text <> '' then begin
    if (StrToDate(edCommittedDelivery.Text) > StrToDate(edTargetShop.Text)) then begin
        edWODelivered.Text  := '1/1/1900';
        //edWoInstalled.Text  := '1/1/1900';
        sSql := 'UPDATE Workorders SET Shipped = ''1/1/1900'', WO_Install_Complete = ''1/1/1900'' WHERE ID = '''+sWoID+''' ';
        frmDeliverySchedule.ADOCommand1.CommandText := sSql;
        frmDeliverySchedule.ADOCommand1.Execute;
    end;
  end;
  if edWoCompleted.Text = '' then begin
    edWODelivered.Clear;
    //edWoInstalled.Clear;
    sSql := 'UPDATE Workorders SET Shipped = NULL, WO_Install_Complete = NULL WHERE ID = '''+sWoID+''' ';
    frmDeliverySchedule.ADOCommand1.CommandText := sSql;
    frmDeliverySchedule.ADOCommand1.Execute;
  end;

end;

procedure TfrmDeliverySchedWo.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedWo.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmDeliverySchedWo.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  // Open Job Information
  with frmDeliverySchedule.qryDelivery do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM DelInstView ');
    Sql.Add('WHERE JobID = '''+sJobID+''' ');
    Open;
  end;

  // Open Workorder Information
  with frmDeliverySchedule.qryWorkorders2 do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Workorders ');
    Sql.Add('WHERE ID = '''+sWoID+''' ');
    Open;
  end;

  // Open Parts Informations
  with frmDeliverySchedule.qryPartsList do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Workorder_Instructions ');
    Sql.Add('WHERE wonum = '''+sWoID+''' ');
    Open;
  end;

  lblWoNum.Caption := 'WO #'+sWoID+'';
  dxComponentPrinter1Link1.ReportTitle.Text := 'Workorder #'+sWoID;

  Screen.Cursor := crArrow;

end;

procedure TfrmDeliverySchedWo.gvPartsInfoMfgDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
  AText := FormatDateTime('MM/DD/YY', StrToDateTime(AText));
end;

end.
