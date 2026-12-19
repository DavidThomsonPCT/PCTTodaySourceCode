unit ufrmCalDoorsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxSkinsCore, cxGraphics, StdCtrls, cxDropDownEdit,
  cxMemo, cxDBEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxControls, cxContainer, cxEdit, cxTextEdit, cxCalendar,
  cxCheckBox, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxRichEdit,
  cxDBRichEdit, JvButton, JvTransparentButton, cxHyperLinkEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.Win.ADODB, System.Actions, Vcl.ActnList, System.UITypes, dxUIAClasses,
  cxImageComboBox, cxCurrencyEdit, Vcl.Grids, Vcl.DBGrids;

type
  TfrmCalDoorsDEF = class(TForm)
    pnlItem: TJvCaptionPanel;
    pnlVendor: TJvCaptionPanel;
    edVendorPart: TcxDBTextEdit;
    lblVendor: TLabel;
    lblVendorDesc: TLabel;
    lblVendorPart: TLabel;
    memVendorDesc: TcxDBMemo;
    gbItemInfo: TGroupBox;
    lblDescription: TLabel;
    lblTerminology: TLabel;
    lblOPID: TLabel;
    memDescription: TcxDBMemo;
    edtTerminology: TcxDBTextEdit;
    edOPID: TcxDBTextEdit;
    Label13: TLabel;
    cbType: TcxDBLookupComboBox;
    edVendor: TcxDBTextEdit;
    Label6: TLabel;
    edDist: TcxDBTextEdit;
    Label7: TLabel;
    edDistLeadTime: TcxDBTextEdit;
    Label8: TLabel;
    cbDistStock: TcxDBComboBox;
    Label9: TLabel;
    edDistCost: TcxDBTextEdit;
    Label10: TLabel;
    edDistCostDate: TcxDBDateEdit;
    datOptions: TADODataSet;
    dsOptions: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    gbRequirements: TGroupBox;
    memRequirements: TcxDBRichEdit;
    gbGrids: TGroupBox;
    memTips: TcxDBRichEdit;
    Panel1: TPanel;
    pnlMisc: TJvCaptionPanel;
    gbDims: TGroupBox;
    Label1: TLabel;
    lblHeight: TLabel;
    lblDepth: TLabel;
    edWidth: TcxDBTextEdit;
    edHeight: TcxDBTextEdit;
    edDepth: TcxDBTextEdit;
    tvPrices: TcxGridDBTableView;
    lvPrices: TcxGridLevel;
    grdPrices: TcxGrid;
    Label3: TLabel;
    cbCalDoorConstructionID: TcxDBLookupComboBox;
    Label4: TLabel;
    cbCalDoorPanelID: TcxDBLookupComboBox;
    Label11: TLabel;
    Label5: TLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label2: TLabel;
    edtDiscontinued: TcxDBDateEdit;
    Label12: TLabel;
    cbCalDoorAppliedMoldings: TcxDBImageComboBox;
    datWoodTypePrices: TADODataSet;
    dsWoodTypePrices: TDataSource;
    FontDialog1: TFontDialog;
    popRichEdits: TPopupMenu;
    mitmFormatText: TMenuItem;
    qryConstructions: TADODataSet;
    dsConstructions: TDataSource;
    qryPanels: TADODataSet;
    dsPanels: TDataSource;
    qryWoodTypes: TADODataSet;
    dsWoodTypes: TDataSource;
    tvPricesWoodTypeID: TcxGridDBColumn;
    tvPricesPrice: TcxGridDBColumn;
    qryStyleSizes: TADODataSet;
    dsStyleSizes: TDataSource;
    qryRailSizes: TADODataSet;
    dsRailSizes: TDataSource;
    cbCalDoorStyleSizesID: TcxDBLookupComboBox;
    cbCalDoorRailSizesID: TcxDBLookupComboBox;
    dsTypes: TDataSource;
    qryTypes: TADODataSet;
    qryPricingSheet: TADODataSet;
    dsPricingSheet: TDataSource;
    datWoodTypePricesID: TAutoIncField;
    datWoodTypePricesOPID: TIntegerField;
    datWoodTypePricesPricingSheetID: TIntegerField;
    datWoodTypePricesWoodTypeID: TIntegerField;
    datWoodTypePricesPrice: TCurrencyField;
    tvPricesID: TcxGridDBColumn;
    tvPricesOPID: TcxGridDBColumn;
    tvPricesPricingSheetID: TcxGridDBColumn;
    Label14: TLabel;
    procedure FormShow(Sender: TObject);
    procedure mitmFormatTextClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datWoodTypePricesNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvPricesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datOptionsAfterOpen(DataSet: TDataSet);
    procedure qryPricingSheetAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    FOptionPricingID: integer;
    FPricingSheetID: integer;
    procedure OpenLookupData;
    procedure GetOptions(const aOptionPricingID: integer);
  public
    { Public declarations }
    property OptionPricingID: integer read FOptionPricingID write FOptionPricingID;
  end;

var
  frmCalDoorsDEF: TfrmCalDoorsDEF;

implementation

uses udmOptionsPricing, uGasBinder;

{$R *.dfm}

procedure TfrmCalDoorsDEF.acCancelExecute(Sender: TObject);
begin
  datOptions.Cancel;
  datWoodTypePrices.Cancel;
end;

procedure TfrmCalDoorsDEF.acSaveExecute(Sender: TObject);
begin
  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
  if datWoodTypePrices.State in [dsEdit, dsInsert] then datWoodTypePrices.Post;
end;

procedure TfrmCalDoorsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptions.Active and (datOptions.State in [dsEdit, dsInsert])) or
    (datWoodTypePrices.Active and (datWoodTypePrices.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCalDoorsDEF.datOptionsAfterOpen(DataSet: TDataSet);
begin
  qryPricingSheet.Close;
  qryPricingSheet.Open;
  FPricingSheetID := qryPricingSheet.FieldByName('ID').AsInteger;
end;

procedure TfrmCalDoorsDEF.datWoodTypePricesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OPID').AsInteger := FOptionPricingID;
  DataSet.FieldByName('PricingSheetID').AsInteger := FPricingSheetID;
end;

procedure TfrmCalDoorsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datOptions.State in [dsEdit, dsinsert]) or (datWoodTypePrices.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
      if datWoodTypePrices.State in [dsEdit, dsInsert] then datWoodTypePrices.Post;
    end
    else
    begin
      datOptions.Cancel;
      datWoodTypePrices.Cancel;
    end;
  end;
end;

procedure TfrmCalDoorsDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  OpenLookupData;

  GetOptions(FOptionPricingID);
end;

procedure TfrmCalDoorsDEF.GetOptions(const aOptionPricingID: integer);
begin
  datOptions.Close;
  datOptions.Parameters.ParamByName('OPID').Value := aOptionPricingID;
  datOptions.Open;

  datWoodTypePrices.Close;
  datWoodTypePrices.Parameters.ParamByName('OPID').Value := aOptionPricingID;
  datWoodTypePrices.Open;
end;

procedure TfrmCalDoorsDEF.mitmFormatTextClick(Sender: TObject);
var
  WasChanged : boolean;
begin
  with TcxDBRichEdit(popRichEdits.PopupComponent).SelAttributes do
  begin
    FontDialog1.Font.Name := Name;
    FontDialog1.Font.Color:= Color;
    FontDialog1.Font.Charset:= Charset;
    FontDialog1.Font.Size:= Size;
    FontDialog1.Font.Pitch:= Pitch;
    FontDialog1.Font.Style:= Style;
    if FontDialog1.Execute(self.Handle) then
    begin
      WasChanged := (FontDialog1.Font.Name <> Name)
                    or (FontDialog1.Font.Color <> Color)
                    or (FontDialog1.Font.Charset <> Charset)
                    or (FontDialog1.Font.Size <> Size)
                    or (FontDialog1.Font.Pitch <> Pitch)
                    or (FontDialog1.Font.Style <> Style);
      if WasChanged then
      begin
        Name := FontDialog1.Font.Name;
        Color:= FontDialog1.Font.Color;
        Charset:= FontDialog1.Font.Charset;
        Size:= FontDialog1.Font.Size;
        Pitch:= FontDialog1.Font.Pitch;
        Style:= FontDialog1.Font.Style;
      end;
    end;
  end;
end;

procedure TfrmCalDoorsDEF.OpenLookupData;
begin
  qryConstructions.Close;
  qryConstructions.Open;

  qryPanels.Close;
  qryPanels.Open;

  qryWoodTypes.Close;
  qryWoodTypes.Open;

  qryStyleSizes.Close;
  qryStyleSizes.Open;

  qryRailSizes.Close;
  qryRailSizes.Open;

  qryTypes.Close;
  qryTypes.Open;
end;

procedure TfrmCalDoorsDEF.qryPricingSheetAfterScroll(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0 then
    pnlMisc.Caption := 'Pricing Info - Pricing Sheet found'
  else
    pnlMisc.Caption := 'Pricing Info - No Pricing Sheet';

  grdPrices.Enabled := DataSet.RecordCount > 0;
end;

procedure TfrmCalDoorsDEF.tvPricesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  AAllow := False;
end;

end.
