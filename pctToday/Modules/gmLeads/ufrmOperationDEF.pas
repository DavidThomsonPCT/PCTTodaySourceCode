unit ufrmOperationDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, cxStyles, cxClasses,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, Vcl.StdCtrls, System.StrUtils,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, cxGridBandedTableView, cxGridDBBandedTableView, dxScreenTip,
  dxCustomHint, cxHint, System.DateUtils, cxLabel, cxCheckBox, System.UITypes,
  cxMemo, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TfrmOperationDEF = class(TForm)
    datCounterTop: TADODataSet;
    datTile: TADODataSet;
    datWood: TADODataSet;
    datCarpet: TADODataSet;
    datWindow: TADODataSet;
    dsProduct: TDataSource;
    pnlStage5: TJvCaptionPanel;
    pnlStage6: TJvCaptionPanel;
    pnlStage7: TJvCaptionPanel;
    pnlStage9: TJvCaptionPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styFlooring: TcxStyle;
    ButtonImageList: TImageList;
    Label252: TLabel;
    edtMaterialsScheduledDate: TcxDBDateEdit;
    Label259: TLabel;
    edtDeliveryInstallComplete: TcxDBDateEdit;
    Label113: TLabel;
    edtInstallCompleteDate: TcxDBDateEdit;
    Label240: TLabel;
    edtInstallInspectedComplete: TcxDBDateEdit;
    Label2: TLabel;
    edtMaterialsReceivedDate: TcxDBDateEdit;
    Label3: TLabel;
    edtMaterialsReceivedBy: TcxDBTextEdit;
    Label4: TLabel;
    edtDeliveryInstallBy: TcxDBTextEdit;
    Label5: TLabel;
    edtMaterialDeliveryDate: TcxDBDateEdit;
    Label7: TLabel;
    edtInstallInspectedBy: TcxDBTextEdit;
    qryJobSchedule: TADODataSet;
    dsJobSchedule: TDataSource;
    lvSummary: TcxGridLevel;
    grdSummary: TcxGrid;
    pnlProductLine: TPanel;
    dsSummary: TDataSource;
    btvSummary: TcxGridDBBandedTableView;
    btvSummaryTitle: TcxGridDBBandedColumn;
    btvSummaryJobID: TcxGridDBBandedColumn;
    btvSummaryProductLineID: TcxGridDBBandedColumn;
    btvSummaryTotal: TcxGridDBBandedColumn;
    btvSummaryLabor: TcxGridDBBandedColumn;
    btvSummaryLaborPercComplete: TcxGridDBBandedColumn;
    btvSummaryMaterial: TcxGridDBBandedColumn;
    btvSummaryMaterialPercComplete: TcxGridDBBandedColumn;
    styOdd: TcxStyle;
    btnViewPOs: TButton;
    cxHintStyleController1: TcxHintStyleController;
    datAppliance: TADODataSet;
    qrySummary: TADODataSet;
    qryPOCompleted: TADODataSet;
    lbPONotComplete: TcxLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtInHouseBy: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    qryCanInstallComplete: TADODataSet;
    lbPONotCompleteIC: TcxLabel;
    pnlJobReview: TJvCaptionPanel;
    Label10: TLabel;
    edtJobReviewDate: TcxDBDateEdit;
    Label11: TLabel;
    edtJobReviewBy: TcxDBTextEdit;
    mJobReviewComments: TcxDBMemo;
    Label14: TLabel;
    edtMargin: TcxDBCurrencyEdit;
    qryGetPOTotal: TADODataSet;
    cxLabel1: TcxLabel;
    cbMOC: TcxCheckBox;
    edtOrderCompleteDate: TcxDBDateEdit;
    edtOrderCompleteBy: TcxDBTextEdit;
    Label104: TLabel;
    Label1: TLabel;
    cxPageControl1: TcxPageControl;
    tsNonAppliances: TcxTabSheet;
    tsAppliances: TcxTabSheet;
    pnlStage8: TJvCaptionPanel;
    Label9: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label385: TLabel;
    Label387: TLabel;
    Label386: TLabel;
    Label388: TLabel;
    edtActualInstallStartDate: TcxDBDateEdit;
    edtInstallStartDate: TcxDBDateEdit;
    edtInstallStartBy: TcxDBTextEdit;
    edtScheduledTemplateDate: TcxDBDateEdit;
    edtActualTemplateDate: TcxDBDateEdit;
    edtScheduledTemplateBy: TcxDBTextEdit;
    edtActualTemplateBy: TcxDBTextEdit;
    pnlStage8App: TJvCaptionPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    edtActualInstallStartDateApp: TcxDBDateEdit;
    edtInstallStartDateApp: TcxDBDateEdit;
    edtInstallStartByApp: TcxDBTextEdit;
    edtScheduledPreWalkDate: TcxDBDateEdit;
    edtActualPreWalkDate: TcxDBDateEdit;
    edtScheduledPreWalkBy: TcxDBTextEdit;
    edtActualPreWalkBy: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btvSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtMaterialsReceivedDatePropertiesCloseUp(Sender: TObject);
    procedure edtDeliveryInstallCompletePropertiesChange(Sender: TObject);
    procedure edtInstallInspectedCompletePropertiesChange(Sender: TObject);
    procedure btnViewPOsClick(Sender: TObject);
    procedure edtOrderCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure pnlProductLineDblClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure edtActualInstallStartDatePropertiesChange(Sender: TObject);
    procedure edtActualInstallStartDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtJobReviewDatePropertiesChange(Sender: TObject);
    procedure cbMOCClick(Sender: TObject);
    procedure edtScheduledTemplateDatePropertiesChange(Sender: TObject);
    procedure edtActualTemplateDatePropertiesChange(Sender: TObject);
    procedure datCounterTopAfterOpen(DataSet: TDataSet);
    procedure edtActualInstallStartDateAppPropertiesChange(Sender: TObject);
    procedure edtScheduledPreWalkDatePropertiesChange(Sender: TObject);
    procedure edtActualPreWalkDatePropertiesChange(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance: boolean;
    FProductLineID: integer;
    FLoadingData, FPOCompleted: Boolean;
    procedure GetProducts(const aJobID: integer);
    procedure GetJobSchedule(const aJobID, aProductLineID: integer);
    procedure GetSummary(const aJobID, aProductLineID: integer);
    function CanInstallComplete(const aJobID, aProductLineID: integer): boolean;
    function TotalPOAmount(const aJobID, aProductLineID: integer): real;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmOperationDEF: TfrmOperationDEF;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder, ufrmProductPurchaseOrders,
  ufrmProductPurchaseOrderDEF;

{ TfrmOperationDEF }

procedure TfrmOperationDEF.acCancelExecute(Sender: TObject);
begin
  datCounterTop.Cancel;
  datTile.Cancel;
  datWood.Cancel;
  datCarpet.Cancel;
  datWindow.Cancel;
  datAppliance.Cancel;
  FLoadingData := True;
  GetProducts(FJobID);
  FLoadingData := False;
end;

procedure TfrmOperationDEF.acSaveExecute(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;
  if datTile.State in [dsEdit, dsInsert] then datTile.Post;
  if datWood.State in [dsEdit, dsInsert] then datWood.Post;
  if datCarpet.State in [dsEdit, dsInsert] then datCarpet.Post;
  if datWindow.State in [dsEdit, dsInsert] then datWindow.Post;
  if datAppliance.State in [dsEdit, dsInsert] then datAppliance.Post;
end;

procedure TfrmOperationDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCounterTop.Active and (datCounterTop.State in [dsEdit, dsInsert])) or
     (datTile.Active and (datTile.State in [dsEdit, dsInsert])) or
      (datWood.Active and (datWood.State in [dsEdit, dsInsert])) or
       (datCarpet.Active and (datCarpet.State in [dsEdit, dsInsert])) or
        (datWindow.Active and (datWindow.State in [dsEdit, dsInsert])) or
         (datAppliance.Active and (datAppliance.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOperationDEF.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down then
  begin
//    edtOrderCompleteDate.Enabled := True;
//    edtMaterialsReceivedDate.Enabled := True;
//    edtDeliveryInstallComplete.Enabled := True;
//    cbMOC.Enabled := True;

    cbMOC.Enabled := True;
    edtOrderCompleteDate.Enabled := True;
    edtMargin.Enabled := True;
    edtMaterialsReceivedDate.Enabled := True;
    edtDeliveryInstallComplete.Enabled := True;
    edtActualInstallStartDate.Enabled := True;
    edtInstallInspectedComplete.Enabled := True;
    edtJobReviewDate.Enabled := True;
    mJobReviewComments.Enabled := True;
  end;
end;

procedure TfrmOperationDEF.btnViewPOsClick(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;

  FNewPO, FEditPO: Boolean;
  FPONum: Integer;
begin
  FNewPO := False;
  FEditPO := False;
  Screen.Cursor := crHourglass;

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.UserID := FUserID;
    frmProductPurchaseOrders.ProductLineID := FProductLineID;
    frmProductPurchaseOrders.ShowModal;
  finally
    FNewPO := frmProductPurchaseOrders.NewPO;
    FEditPO := frmProductPurchaseOrders.EditPO;
    FPONum := frmProductPurchaseOrders.PONum;
    frmProductPurchaseOrders.Release;

    if (FNewPO) or (FEditPO) then
    begin
      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.JobID := FJobID;
        frmProductPurchaseOrderDEF.UserID := FUserID;
        frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;

        if FNewPO then frmProductPurchaseOrderDEF.PONum := 0;
        if FEditPO then frmProductPurchaseOrderDEF.PONum := FPONum;

        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmOperationDEF.btvSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

function TfrmOperationDEF.CanInstallComplete(const aJobID,
  aProductLineID: integer): boolean;
begin
  Result := False;
  qryCanInstallComplete.Close;
  qryCanInstallComplete.Parameters.ParamByName('JobID').Value := aJobID;
  qryCanInstallComplete.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryCanInstallComplete.Open;
  if qryCanInstallComplete.RecordCount = 1 then
  begin
    Result := qryCanInstallComplete.FieldByName('CanInstallComplete').AsInteger = 1;
  end;
  qryCanInstallComplete.Close;
end;

procedure TfrmOperationDEF.cbMOCClick(Sender: TObject);
var
  dtToday, dtCompleteDate: string;
begin
  if FLoadingData then exit;

  if not(dsProduct.DataSet.State in [dsEdit, dsInsert]) then dsProduct.DataSet.Edit;
  if cbMOC.Checked then
  begin
    dsProduct.DataSet.FieldByName('OrderComplete_Date').AsDateTime := Now;
    dsProduct.DataSet.FieldByName('OrderComplete_By').AsString := FUserID;

    if not(dsProduct.DataSet.FieldByName('OrderComplete_Date').IsNull) and (dsProduct.DataSet.FieldByName('MarginPOComplete').IsNull) then
    begin
      if dsProduct.DataSet.FieldByName('Finalized_Amount').AsCurrency <> 0 then
      begin
        dsProduct.DataSet.FieldByName('MarginPOComplete').AsFloat :=
          ((dsProduct.DataSet.FieldByName('Finalized_Amount').AsCurrency - (TotalPOAmount(FJobID, FProductLineID))) /
            dsProduct.DataSet.FieldByName('Finalized_Amount').AsCurrency) * 100;
        if (dsProduct.DataSet.FieldByName('MarginPOComplete').AsFloat < 25) then edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
      end
      else
        dsProduct.DataSet.FieldByName('MarginPOComplete').AsFloat := 0;
    end;


    dtToday := FormatDateTime('yyyymmdd',Now);
    dtCompleteDate := FormatDateTime('yyyymmdd',dsProduct.DataSet.FieldByName('OrderComplete_Date').AsDateTime);

    if dtCompleteDate > dtToday then
    begin
      MessageDlg('You cannot future date the Material Ordered Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;

    if dtCompleteDate < dtToday then
    begin
      MessageDlg('You cannot back date the Material Ordered Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end
  else
  begin
    dsProduct.DataSet.FieldByName('OrderComplete_Date').Clear;
    dsProduct.DataSet.FieldByName('OrderComplete_By').Clear;
    dsProduct.DataSet.FieldByName('MarginPOComplete').Clear;
  end;
end;

procedure TfrmOperationDEF.datCounterTopAfterOpen(DataSet: TDataSet);
begin
  edtScheduledTemplateDate.Enabled := not(DataSet.FieldByName('Sold_Date').IsNull);
  edtActualTemplateDate.Enabled := not(DataSet.FieldByName('Sold_Date').IsNull);
end;

procedure TfrmOperationDEF.edtActualInstallStartDateAppPropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtActualInstallStartDateApp.Text) = 0 then
      dsProduct.DataSet.FieldByName('InstallStart_By').Clear
    else
      dsProduct.DataSet.FieldByName('InstallStart_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtActualInstallStartDatePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtActualInstallStartDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('InstallStart_By').Clear
    else
      dsProduct.DataSet.FieldByName('InstallStart_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtActualInstallStartDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if (Length(VarToStr(DisplayValue)) <> 0) and
   (DisplayValue < StartOfTheDay(Date)) then
  begin
    MessageDlg('Cannot Back Date "Actual Install Complete" date.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmOperationDEF.edtActualPreWalkDatePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtActualPreWalkDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('ActualPreWalkBy').Clear
    else
      dsProduct.DataSet.FieldByName('ActualPreWalkBy').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtActualTemplateDatePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtActualTemplateDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('ActualTemplateBy').Clear
    else
      dsProduct.DataSet.FieldByName('ActualTemplateBy').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtDeliveryInstallCompletePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDeliveryInstallComplete.Text) = 0 then
      dsProduct.DataSet.FieldByName('DeliveryInstall_By').Clear
    else
      dsProduct.DataSet.FieldByName('DeliveryInstall_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtInstallInspectedCompletePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtInstallInspectedComplete.Text) = 0 then
      dsProduct.DataSet.FieldByName('InstallInspected_By').Clear
    else
      dsProduct.DataSet.FieldByName('InstallInspected_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtJobReviewDatePropertiesChange(Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtJobReviewDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('JobReviewBy').Clear
    else
      dsProduct.DataSet.FieldByName('JobReviewBy').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtMaterialsReceivedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtMaterialsReceivedDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('Materials_Received_By').Clear
    else
      dsProduct.DataSet.FieldByName('Materials_Received_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtOrderCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtOrderCompleteDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('OrderComplete_By').Clear
    else
      dsProduct.DataSet.FieldByName('OrderComplete_By').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtScheduledPreWalkDatePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtScheduledPreWalkDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('ScheduledPreWalkBy').Clear
    else
      dsProduct.DataSet.FieldByName('ScheduledPreWalkBy').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.edtScheduledTemplateDatePropertiesChange(
  Sender: TObject);
begin
  if dsProduct.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtScheduledTemplateDate.Text) = 0 then
      dsProduct.DataSet.FieldByName('ScheduledTemplateBy').Clear
    else
      dsProduct.DataSet.FieldByName('ScheduledTemplateBy').AsString := FUserID;
  end;
end;

procedure TfrmOperationDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datCounterTop.State in [dsEdit, dsInsert]) or
      (datTile.State in [dsEdit, dsInsert]) or
       (datWood.State in [dsEdit, dsInsert]) or
        (datCarpet.State in [dsEdit, dsInsert]) or
         (datWindow.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCounterTop.Post;
      datTile.Post;
      datWood.Post;
      datCarpet.Post;
      datWindow.Post;
    end
    else
    begin
      datCounterTop.Cancel;
      datTile.Cancel;
      datWood.Cancel;
      datCarpet.Cancel;
      datWindow.Cancel;
    end;
  end;
end;

procedure TfrmOperationDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Visible := (FUserID = 'JakeS') or
      (FUserID = 'Mitchell') or
       (FUserID = 'DavidT') or
        (FUserID = 'Paul');

  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;

  if FAppliance then dsProduct.DataSet := datAppliance;
  if FSolidSurface then dsProduct.DataSet := datCounterTop;
  if FTile then dsProduct.DataSet := datTile;
  if FWood then dsProduct.DataSet := datWood;
  if FCarpet then dsProduct.DataSet := datCarpet;
  if FWindow then dsProduct.DataSet := datWindow;

  edtScheduledTemplateDate.Enabled := FSolidSurface;
  edtActualTemplateDate.Enabled := FSolidSurface;

  cxPageControl1.HideTabs := true;
  cxPageControl1.Height := cxPageControl1.Height - 18;
  Self.Height := Self.Height - 18;
  cxPageControl1.ActivePageIndex := 0;
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    cxPageControl1.ActivePageIndex := 1;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
  end;

  FLoadingData := True;
  GetProducts(FJobID);
  FLoadingData := False;
  GetJobSchedule(FJobID, FProductLineID);
  GetSummary(FJobID, FProductLineID);
end;

procedure TfrmOperationDEF.GetJobSchedule(const aJobID,
  aProductLineID: integer);
begin
  qryJobSchedule.Close;
  qryJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobSchedule.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryJobSchedule.Open;
end;

procedure TfrmOperationDEF.GetProducts(const aJobID: integer);
begin
  FPOCompleted := False;
  qryPOCompleted.Close;
  qryPOCompleted.Parameters.ParamByName('JobID').Value := aJobID;
  qryPOCompleted.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryPOCompleted.Open;
  if qryPOCompleted.RecordCount = 1 then
  begin
    FPOCompleted := qryPOCompleted.FieldByName('Completed').AsInteger = 1;
  end;
  lbPONotComplete.Visible := not(FPOCompleted);
  qryPOCompleted.Close;

  lbPONotCompleteIC.Visible := not(CanInstallComplete(aJobID, FProductLineID));
//  edtInstallInspectedComplete.Enabled := lbPONotCompleteIC.Visible;

  if FAppliance then
  begin
    datAppliance.Close;
    datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
    datAppliance.Open;

    cbMOC.Checked := not(datAppliance.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datAppliance.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datAppliance.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datAppliance.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datAppliance.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datAppliance.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datAppliance.FieldByName('MarginPOComplete').IsNull) and (datAppliance.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;

  if FSolidSurface then
  begin
    datCounterTop.Close;
    datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
    datCounterTop.Open;

    cbMOC.Checked := not(datCounterTop.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datCounterTop.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datCounterTop.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datCounterTop.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datCounterTop.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datCounterTop.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datCounterTop.FieldByName('MarginPOComplete').IsNull) and (datCounterTop.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;

  if FTile then
  begin
    datTile.Close;
    datTile.Parameters.ParamByName('JobID').Value := aJobID;
    datTile.Open;

    cbMOC.Checked := not(datTile.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datTile.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datTile.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datTile.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datTile.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datTile.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datTile.FieldByName('MarginPOComplete').IsNull) and (datTile.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;

  if FWood then
  begin
    datWood.Close;
    datWood.Parameters.ParamByName('JobID').Value := aJobID;
    datWood.Open;

    cbMOC.Checked := not(datWood.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datWood.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datWood.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datWood.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datWood.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datWood.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datWood.FieldByName('MarginPOComplete').IsNull) and (datWood.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;

  if FCarpet then
  begin
    datCarpet.Close;
    datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
    datCarpet.Open;

    cbMOC.Checked := not(datCarpet.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datCarpet.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datCarpet.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datCarpet.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datCarpet.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datCarpet.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datCarpet.FieldByName('MarginPOComplete').IsNull) and (datCarpet.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;

  if FWindow then
  begin
    datWindow.Close;
    datWindow.Parameters.ParamByName('JobID').Value := aJobID;
    datWindow.Open;

    cbMOC.Checked := not(datWindow.FieldByName('OrderComplete_Date').IsNull);
    cbMOC.Enabled := FPOCompleted and (datWindow.FieldByName('OrderComplete_Date').IsNull);
    edtMaterialsReceivedDate.Enabled := datWindow.FieldByName('Materials_Received_Date').IsNull;
    edtDeliveryInstallComplete.Enabled := datWindow.FieldByName('DeliveryInstall_Complete').IsNull;
    edtActualInstallStartDate.Enabled := datWindow.FieldByName('InstallStart_Date').IsNull;
    edtInstallInspectedComplete.Enabled := (datWindow.FieldByName('InstallInspected_Complete').IsNull) and not(lbPONotCompleteIC.Visible);

    if not(datWindow.FieldByName('MarginPOComplete').IsNull) and (datWindow.FieldByName('MarginPOComplete').AsFloat < 25) then
      edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  end;
end;

procedure TfrmOperationDEF.GetSummary(const aJobID, aProductLineID: integer);
begin
  qrySummary.Close;
  qrySummary.Parameters.ParamByName('JobID').Value := aJobID;
  qrySummary.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qrySummary.Open;
end;

procedure TfrmOperationDEF.pnlProductLineDblClick(Sender: TObject);
begin
  cbMOC.ShowHint := True;
  Label252.ShowHint := True;
  Label259.ShowHint := True;
  Label113.ShowHint := True;
  Label240.ShowHint := True;
  Label1.ShowHint := True;
  Label2.ShowHint := True;
  Label3.ShowHint := True;
  Label4.ShowHint := True;
  Label5.ShowHint := True;
  Label6.ShowHint := True;
  Label7.ShowHint := True;
end;

function TfrmOperationDEF.TotalPOAmount(const aJobID,
  aProductLineID: integer): real;
begin
  Result := 0;
  qryGetPOTotal.Close;
  qryGetPOTotal.Parameters.ParamByName('JobID').Value := aJobID;
  qryGetPOTotal.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryGetPOTotal.Open;
  if qryGetPOTotal.RecordCount = 1 then
    Result := qryGetPOTotal.FieldByName('TotalPOAmount').AsFloat;
  qryGetPOTotal.Close;
end;

end.
