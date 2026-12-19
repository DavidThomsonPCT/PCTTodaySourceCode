unit ufrmOptionsPricingForm;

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
  Data.Win.ADODB, System.Actions, Vcl.ActnList, System.UITypes, dxUIAClasses;

type
  TfrmOptionsPricingForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlItem: TJvCaptionPanel;
    pnlVendor: TJvCaptionPanel;
    pnlMisc: TJvCaptionPanel;
    edVendorPart: TcxDBTextEdit;
    edPCTMatCost: TcxDBTextEdit;
    edPCTLaborCost: TcxDBTextEdit;
    lblVendor: TLabel;
    lblVendorDesc: TLabel;
    lblVendorPart: TLabel;
    lblPCTMatCost: TLabel;
    lblPCTLaborCost: TLabel;
    memVendorDesc: TcxDBMemo;
    cbDiscontinued: TcxDBDateEdit;
    lblDiscontinued: TLabel;
    gbDims: TGroupBox;
    edWidth: TcxDBTextEdit;
    edHeight: TcxDBTextEdit;
    edDepth: TcxDBTextEdit;
    Label1: TLabel;
    lblHeight: TLabel;
    lblDepth: TLabel;
    gbItemInfo: TGroupBox;
    lblUOM: TLabel;
    lblStockItem: TLabel;
    lblDescription: TLabel;
    lblTerminology: TLabel;
    lblCategory: TLabel;
    lblListPrice: TLabel;
    lblOPID: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    memDescription: TcxDBMemo;
    edUOM: TcxDBTextEdit;
    cbStockItem: TcxDBComboBox;
    edTerminology: TcxDBTextEdit;
    cbCategory: TcxDBLookupComboBox;
    edListPrice: TcxDBTextEdit;
    edOPID: TcxDBTextEdit;
    edtUnitOfMeasure2: TcxDBTextEdit;
    edtListPrice2: TcxDBTextEdit;
    Label13: TLabel;
    cbType: TcxDBLookupComboBox;
    Label4: TLabel;
    cbPriceUpdated: TcxDBDateEdit;
    memTips: TcxDBRichEdit;
    lblTips: TLabel;
    popRichEdits: TPopupMenu;
    mitmFormatText: TMenuItem;
    FontDialog1: TFontDialog;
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
    edHyperlink: TcxDBHyperLinkEdit;
    datOptions: TADODataSet;
    datWoodMain: TADODataSet;
    datFinishMain: TADODataSet;
    dsOptions: TDataSource;
    dsWoodMain: TDataSource;
    dsFinishMain: TDataSource;
    qryWood: TADODataSet;
    qryFinish: TADODataSet;
    dsWood: TDataSource;
    dsFinish: TDataSource;
    qryType: TADODataSet;
    qryCategory: TADODataSet;
    dsType: TDataSource;
    dsCategory: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    gbRequirements: TGroupBox;
    memRequirements: TcxDBRichEdit;
    gbGrids: TGroupBox;
    cxGrid1: TcxGrid;
    gvWoodMain: TcxGridDBTableView;
    gvWoodMainID: TcxGridDBColumn;
    gvWoodMainOptionsID: TcxGridDBColumn;
    gvWoodMainWood: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    gvFinishMain: TcxGridDBTableView;
    gvFinishMainID: TcxGridDBColumn;
    gvFinishMainOptionsID: TcxGridDBColumn;
    gvFinishMainFinish: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure mitmFormatTextClick(Sender: TObject);
    procedure gvWoodMainKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvWoodMainCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvWoodMainColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvWoodMainEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWoodMainEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishMainKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishMainEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datWoodMainNewRecord(DataSet: TDataSet);
    procedure datFinishMainNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datOptionsNewRecord(DataSet: TDataSet);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxGrid2Enter(Sender: TObject);
  private
    { Private declarations }
    FOPID: string;
    procedure SetOPID(const Value: string);
    procedure OpenLookupData;
    procedure GetOptions(const aOPID: string);
    procedure GetFinishes(const aOPID: string);
    procedure GetWoods(const aOPID: string);
  public
    { Public declarations }
    property OPID: string read FOPID write SetOPID;
  end;

var
  frmOptionsPricingForm: TfrmOptionsPricingForm;

implementation

uses udmOptionsPricing, uGasBinder;

{$R *.dfm}

procedure TfrmOptionsPricingForm.acCancelExecute(Sender: TObject);
begin
  datOptions.Cancel;
  datWoodMain.Cancel;
  datFinishMain.Cancel;
end;

procedure TfrmOptionsPricingForm.acSaveExecute(Sender: TObject);
var
  IsInsert: Boolean;
begin
  IsInsert := datOptions.State in [dsInsert];

  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
  if datWoodMain.State in [dsEdit, dsInsert] then datWoodMain.Post;
  if datFinishMain.State in [dsEdit, dsInsert] then datFinishMain.Post;

  if IsInsert then
  begin
    FOPID := datOptions.FieldByName('OPID').AsString;
    Caption :=  'Options Pricing Data Entry Form for ID #' + FOPID + '';

    datWoodMain.Edit;
    datWoodMain.FieldByName('OptionsID').AsString := FOPID;
    datWoodMain.Post
  end;
end;

procedure TfrmOptionsPricingForm.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptions.Active and (datOptions.State in [dsEdit, dsInsert])) or
    (datWoodMain.Active and (datWoodMain.State in [dsEdit, dsInsert])) or
    (datFinishMain.Active and (datFinishMain.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOptionsPricingForm.cxGrid1Enter(Sender: TObject);
begin
  if datOptions.State in [dsinsert] then datOptions.Post;
  FOPID := datOptions.FieldByName('OPID').AsString;
end;

procedure TfrmOptionsPricingForm.cxGrid2Enter(Sender: TObject);
begin
  if datOptions.State in [dsinsert] then datOptions.Post;
  FOPID := datOptions.FieldByName('OPID').AsString;
end;

procedure TfrmOptionsPricingForm.datFinishMainNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OptionsID').AsString := FOPID;
end;

procedure TfrmOptionsPricingForm.datOptionsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
end;

procedure TfrmOptionsPricingForm.datWoodMainNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OptionsID').AsString := FOPID;
end;

procedure TfrmOptionsPricingForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  if FOPID <> '0' then
  begin
    Caption :=  'Options Pricing Data Entry Form for ID #' + FOPID + '';
  end;

  OpenLookupData;

  GetOptions(FOPID);
  GetWoods(FOPID);
  GetFinishes(FOPID);
end;

procedure TfrmOptionsPricingForm.GetFinishes(const aOPID: string);
begin
  datFinishMain.Close;
  datFinishMain.Parameters.ParamByName('OptionsID').Value := aOPID;
  datFinishMain.Open;
end;

procedure TfrmOptionsPricingForm.GetOptions(const aOPID: string);
begin
  datOptions.Close;
  datOptions.Parameters.ParamByName('OPID').Value := aOPID;
  datOptions.Open;
end;

procedure TfrmOptionsPricingForm.GetWoods(const aOPID: string);
begin
  datWoodMain.Close;
  datWoodMain.Parameters.ParamByName('OptionsID').Value := aOPID;
  datWoodMain.Open;
end;

procedure TfrmOptionsPricingForm.gvFinishMainEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if gvFinishMain.Controller.SelectedRowCount <> 0 then AAllow:= False;
end;

procedure TfrmOptionsPricingForm.gvFinishMainKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if gvFinishMain.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmOptionsPricingForm.gvWoodMainCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmOptionsPricingForm.gvWoodMainColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmOptionsPricingForm.gvWoodMainEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if gvWoodMain.Controller.SelectedRowCount <> 0 then AAllow:= False;
end;

procedure TfrmOptionsPricingForm.gvWoodMainEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmOptionsPricingForm.gvWoodMainKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if gvWoodMain.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmOptionsPricingForm.mitmFormatTextClick(Sender: TObject);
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

procedure TfrmOptionsPricingForm.OpenLookupData;
begin
  qryType.Close;
  qryType.Open;
  qryCategory.Close;
  qryCategory.Open;
  qryWood.Close;
  qryWood.Open;
  qryFinish.Close;
  qryFinish.Open;
end;

procedure TfrmOptionsPricingForm.SetOPID(const Value: string);
begin
  FOPID := Value;
end;

end.
