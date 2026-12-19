unit ufrmOptionsSelectorDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtCtrls, AdvPanel, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxLabel, dxBarBuiltInMenu, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCurrencyEdit, cxDBEdit, cxCheckBox, cxPC, AdvScrollBox, cxDBLabel,
  dxGDIPlusClasses, System.StrUtils, Vcl.Menus, cxButtons, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, AdvProgr, System.Generics.Collections,
  System.UITypes, cxClasses;

type
  TfrmOptionsSelectorDEF = class(TForm)
    qryMainCategories: TFDQuery;
    cxPageControl1: TcxPageControl;
    tsSelector: TcxTabSheet;
    tsTemplate: TcxTabSheet;
    pnlTemplate: TAdvPanel;
    lbTemplateOptionCode: TcxLabel;
    lbTemplateDescription: TcxLabel;
    lbTemplateQty: TcxLabel;
    lbTemplateLocation: TcxLabel;
    lbTemplateChoice1: TcxLabel;
    lbTemplateChoice2: TcxLabel;
    AdvScrollBox1: TAdvScrollBox;
    pnlRevision: TPanel;
    qryOptions: TFDQuery;
    ckTemplateSelected: TcxCheckBox;
    edtTemplateQty: TcxCurrencyEdit;
    cbTemplateLocations: TcxComboBox;
    pnlTop: TPanel;
    Image1: TImage;
    lbBaseAmount: TcxLabel;
    lbUpgradeAmount: TcxLabel;
    lbTotalAmount: TcxLabel;
    lbLotDescription: TcxDBLabel;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    qryWoodFinishChoices: TFDQuery;
    dsWoodFinishChoices: TDataSource;
    cbTemplateChoice1: TcxComboBox;
    cbTemplateChoice2: TcxComboBox;
    qryDoorStyleChoices: TFDQuery;
    dsDoorStyleChoices: TDataSource;
    qryHardwareStyleSizeCenterChoices: TFDQuery;
    dsHardwareStyleSizeCenterChoices: TDataSource;
    qryHardwareFinishChoices: TFDQuery;
    dsHardwareFinishChoices: TDataSource;
    lbTemplatePrice: TcxLabel;
    lbTemplateSelect: TcxLabel;
    Memo1: TMemo;
    lblTemplateOptionCode: TcxLabel;
    lblTemplateDescription: TcxLabel;
    lblTemplatePrice: TcxLabel;
    cxLabel4: TcxLabel;
    cxDBLabel5: TcxDBLabel;
    lblTemplateChoiceType: TcxLabel;
    updLotOptions: TFDCommand;
    qryFindWoodFinish: TFDQuery;
    qryFindStyleSizeCenter: TFDQuery;
    qryFindDoorStyle: TFDQuery;
    qryFindHardwareFinish: TFDQuery;
    lblTemplateSubCategory: TcxLabel;
    lbTemplateSubCategory: TcxLabel;
    Panel2: TPanel;
    btnViewSelected: TcxButton;
    lblUpgradeAmount: TcxLabel;
    lblTotalAmount: TcxLabel;
    lblBaseAmount: TcxLabel;
    qryCategoriesComplete: TFDQuery;
    updLotAllCategoryNotComplete: TFDCommand;
    btnPrint: TcxButton;
    cxCheckBox1: TcxCheckBox;
    btnCollapse: TcxButton;
    btnExpand: TcxButton;
    btnBillingSheet: TcxButton;
    qryAllSelectionsComplete: TFDQuery;
    PopupMenu1: TPopupMenu;
    ReOpen1: TMenuItem;
    edtFind: TEdit;
    btnFind: TButton;
    lbFind: TcxLabel;
    qryValuePackages: TFDQuery;
    Button1: TButton;
    qryPackageOptions: TFDQuery;
    lbVersionDescription: TcxLabel;
    qryVersion: TFDQuery;
    lbOCIPAmount: TcxLabel;
    lblOCIPAmount: TcxLabel;
    qryShowOCIP: TFDQuery;
    btnRetailCost: TcxButton;
    lbTemplateRetailPrice: TcxLabel;
    lblTemplateRetailPrice: TcxLabel;
    btnSave: TcxButton;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    lbLotNum: TcxDBLabel;
    lbPlan: TcxDBLabel;
    lbElevation: TcxDBLabel;
    btnApproval: TcxButton;
    pnlButtons: TPanel;
    btnCopy: TcxButton;
    btnSubmit: TcxButton;
    btnCustomerAppr: TcxButton;
    btnBuilderAppr: TcxButton;
    btnCancel: TcxButton;
    qryRevisionStatus: TFDQuery;
    lbRevisionStatus: TcxLabel;
    edtTemplateComments: TcxTextEdit;
    lbTemplateComments: TcxLabel;
    qryAffected: TFDQuery;
    qryGroups: TFDQuery;
    edtTemplateRetailPrice: TcxCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure btnViewSelectedClick(Sender: TObject);
    procedure AdvScrollBox1MouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnClearAllClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExpandClick(Sender: TObject);
    procedure btnCollapseClick(Sender: TObject);
    procedure btnBillingSheetClick(Sender: TObject);
    procedure ReOpen1Click(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure btnRetailCostClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnApprovalClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure btnSubmitClick(Sender: TObject);
    procedure btnCustomerApprClick(Sender: TObject);
    procedure btnBuilderApprClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure qryVersionAfterOpen(DataSet: TDataSet);
    procedure qryOptionsAfterOpen(DataSet: TDataSet);
  private
    FProjectID: integer;
    FJobID: integer;
    FProjectOptionsPricingProgramID: integer;
    FPlanID: integer;
    FMainPanelHeight: integer;
    FUserID: String;
    CategoryUpdated: TDictionary<integer, boolean>;
    HighLightOptionID: integer;
    FVersionID: integer;
    FShowingRetail: Boolean;
    FRetailVersion: boolean;
    FVersionStatus: String;
    FRetailFactor:  real;
    FHasEnteredPrice: boolean;
    procedure CreatePanel(const aMainCategory: String; aMainCategoryID: integer;
      aComplete: boolean; aHasQty, aHasLocation, aHasChoices: integer);
    procedure PopulateWoodFinishComboBox(aComboBox: TcxComboBox; aProjectOptionsID: integer);
    procedure PopulateDoorStyleComboBox(aComboBox: TcxComboBox; aProjectOptionsID:integer; aWoodFinish: string);
    procedure PopulateStyleSizeCenterComboBox(aComboBox: TcxComboBox; aProjectOptionsID: integer);
    procedure PopulateFinishComboBox(aComboBox: TcxComboBox; aProjectOptionsID: integer; aStyleSizeCenter: String);
    procedure SelectedOnClick(Sender: TObject);
    procedure PanelCaptionDoubleClick(Sender: TObject);
    procedure SaveLotOptions(const aPanelName: String);
    procedure ClearAllLotOptions();
    procedure RetailPriceExit(Sender: TObject);
    procedure QtyExit(Sender: TObject);
    procedure EdtExit(Sender: TObject);
    procedure cbExit(Sender: TObject);
    procedure OnWoodFinishChoice1Close(Sender: TObject);
    procedure OnHardwareChoice1Close(Sender: TObject);
    procedure CalculateTotalAmount;
    function IsPackageOption(const aTag: integer): boolean;
    procedure ClearLevelsIn4(const aCategoryID, aOptionID: integer);
    function ShowOCIP(const aProjectID: integer): boolean;
    procedure RemoveControls(aControl: TControl);
    procedure StatusButtons(const aJobID: integer);
    procedure BuildForm;
    procedure SetUpLinkedOptions(const aSelected: boolean; const aMainOptionID: integer);
    procedure SetUpGroupRules(const aChecked: boolean; const aOptionID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property VersionID: integer read FVersionID write FVersionID;
    property RetailVersion: boolean read FRetailVersion write FRetailVersion;
  end;

var
  frmOptionsSelectorDEF: TfrmOptionsSelectorDEF;

implementation

{$R *.dfm}

uses udmOptionsSelector, ufrmViewOptionsSelector, ufrmPrintSelections,
  ufrmBillingSheet, ufrmPrintCustomerApproval, ufrmVersionChangeLogDEF;

procedure TfrmOptionsSelectorDEF.AdvScrollBox1MouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
var
  I: Integer;
begin
  Handled := PtInRect(AdvScrollBox1.ClientRect, AdvScrollBox1.ScreenToClient(MousePos));
  if Handled then
    for I := 1 to Mouse.WheelScrollLines do
    try
      if WheelDelta > 0 then
        AdvScrollBox1.Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
        AdvScrollBox1.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
    finally
      AdvScrollBox1.Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
    end;
end;

procedure TfrmOptionsSelectorDEF.btnApprovalClick(Sender: TObject);
var
  frmPrintCustomerApproval: TfrmPrintCustomerApproval;
begin
  Screen.Cursor := crHourGlass;
  frmPrintCustomerApproval := TfrmPrintCustomerApproval.Create(self);
  try
    frmPrintCustomerApproval.JobID := FJobID;
    frmPrintCustomerApproval.VersionID := FVersionID;
    frmPrintCustomerApproval.ShowModal;
  finally
    frmPrintCustomerApproval.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsSelectorDEF.btnBillingSheetClick(Sender: TObject);
var
  frmBillingSheet: TfrmBillingSheet;
begin
  frmBillingSheet := TfrmBillingSheet.Create(self);
  try
    frmBillingSheet.JobID := FJobID;
    frmBillingSheet.UserID := FUserID;
    frmBillingSheet.Version := qryJobInfo.FieldByName('BillingSheetVersion').AsInteger;
    frmBillingSheet.VersionID := FVersionID;
    frmBillingSheet.ShowModal;
  finally
    frmBillingSheet.Release;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnBuilderApprClick(Sender: TObject);
var
  frmVersionChangeLogDEF : TfrmVersionChangeLogDEF;
  bSaved: boolean;
begin
  bSaved := False;
  frmVersionChangeLogDEF := TfrmVersionChangeLogDEF.Create(self);
  try
    frmVersionChangeLogDEF.JobID := FJobID;
    frmVersionChangeLogDEF.VersionID := FVersionID;
    frmVersionChangeLogDEF.UserID := FUserID;
    frmVersionChangeLogDEF.Status := 'Builder Approved';
    frmVersionChangeLogDEF.ShowModal;
    bSaved := frmVersionChangeLogDEF.Saved;
  finally
    frmVersionChangeLogDEF.Release;
    if bSaved then
    begin
      RemoveControls(pnlRevision);
      BuildForm;
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnCancelClick(Sender: TObject);
var
  frmVersionChangeLogDEF : TfrmVersionChangeLogDEF;
  bSaved: boolean;
begin
  bSaved := False;
  frmVersionChangeLogDEF := TfrmVersionChangeLogDEF.Create(self);
  try
    frmVersionChangeLogDEF.JobID := FJobID;
    frmVersionChangeLogDEF.VersionID := FVersionID;
    frmVersionChangeLogDEF.UserID := FUserID;
    frmVersionChangeLogDEF.Status := 'Cancelled';
    frmVersionChangeLogDEF.ShowModal;
    bSaved := frmVersionChangeLogDEF.Saved;
  finally
    frmVersionChangeLogDEF.Release;
    if bSaved then
    begin
      RemoveControls(pnlRevision);
      BuildForm;
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnClearAllClick(Sender: TObject);
begin
  ClearAllLotOptions;
  updLotAllCategoryNotComplete.ParamByName('JobID').AsInteger := FJobID;
  updLotAllCategoryNotComplete.ParamByName('VersionID').AsInteger := FVersionID;
  updLotAllCategoryNotComplete.Execute();

  qryJobInfo.Close;
  qryJobinfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobinfo.ParamByName('VersionID').AsInteger := FVersionID;
  qryJobInfo.Open();

  lblBaseAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', qryJobInfo.FieldByName('BaseHouseAmount').AsCurrency);
  lblUpgradeAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', 0);
  lblOCIPAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', qryJobInfo.FieldByName('OCIPAmount').AsCurrency);
  lblTotalAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', qryJobInfo.FieldByName('TotalContractAmount').AsCurrency);
end;

procedure TfrmOptionsSelectorDEF.btnCollapseClick(Sender: TObject);
var
  I: Integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TAdvPanel) then TAdvPanel(components[i]).Collaps := True;
  end;
  AdvScrollBox1.HorzScrollBar.Position := 0;
end;

procedure TfrmOptionsSelectorDEF.btnCopyClick(Sender: TObject);
var
  frmVersionChangeLogDEF : TfrmVersionChangeLogDEF;
begin
  if (MessageDlg('This will copy the select version to a new version.'+#13+#10+'Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    frmVersionChangeLogDEF := TfrmVersionChangeLogDEF.Create(self);
    try
      frmVersionChangeLogDEF.JobID := FJobID;
      frmVersionChangeLogDEF.VersionID := FVersionID;
      frmVersionChangeLogDEF.UserID := FUserID;
      frmVersionChangeLogDEF.Status := 'Active';
      frmVersionChangeLogDEF.IsCopy := True;
      frmVersionChangeLogDEF.ShowModal;
      if frmVersionChangeLogDEF.ModalResult = mrOK then
        FVersionID := frmVersionChangeLogDEF.NewVersionID;
    finally
      frmVersionChangeLogDEF.Release;
      RemoveControls(pnlRevision);
      BuildForm;
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnCustomerApprClick(Sender: TObject);
var
  frmVersionChangeLogDEF : TfrmVersionChangeLogDEF;
  bSaved: boolean;
begin
  bSaved := False;
  frmVersionChangeLogDEF := TfrmVersionChangeLogDEF.Create(self);
  try
    frmVersionChangeLogDEF.JobID := FJobID;
    frmVersionChangeLogDEF.VersionID := FVersionID;
    frmVersionChangeLogDEF.UserID := FUserID;
    frmVersionChangeLogDEF.Status := 'Customer Approved';
    frmVersionChangeLogDEF.ShowModal;
    bSaved := frmVersionChangeLogDEF.Saved;
  finally
    frmVersionChangeLogDEF.Release;
    if bSaved then
    begin
      RemoveControls(pnlRevision);
      BuildForm;
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnExpandClick(Sender: TObject);
var
  I: Integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TAdvPanel) then TAdvPanel(components[i]).Collaps := False;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnPrintClick(Sender: TObject);
var
  frmPrintSelections: TfrmPrintSelections;
begin
  Screen.Cursor := crHourGlass;
  frmPrintSelections := TfrmPrintSelections.Create(self);
  try
    frmPrintSelections.JobID := FJobID;
    frmPrintSelections.VersionID := FVersionID;
    frmPrintSelections.ShowModal;
  finally
    frmPrintSelections.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsSelectorDEF.btnRetailCostClick(Sender: TObject);
var
  i : integer;
  prc: TcxLabel;
begin
  if FShowingRetail then
    FShowingRetail := False
  else
    FShowingRetail := True;

  if FShowingRetail then
  begin
    btnRetailCost.Caption := 'Show Builder Cost';
  end
  else
  begin
    btnRetailCost.Caption := 'Show Retail Price';
  end;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxLabel) then
    begin

      if ((components[i].Tag = 1) or (components[i].Tag = 2)) or (ContainsText(components[i].name, 'Price')) then
      begin
        prc := TcxLabel(components[i]);
        if (ContainsText(prc.name, 'Retail')) or (components[i].Tag = 2) then
        begin
          prc.Visible  := FShowingRetail;
          if prc.Parent.Tag = 1 then prc.Visible := False; // Structural Options
        end
        else
        begin
          prc.Visible := not(FShowingRetail);
        end;

      end;

      if ContainsText(components[i].name, 'Amount') and not(ContainsText(components[i].name, 'Upgrade')) then
      begin
        prc := TcxLabel(components[i]);
        prc.Visible := not(FShowingRetail);
      end;
    end;
  end;
  CalculateTotalAmount;
end;

procedure TfrmOptionsSelectorDEF.btnSaveClick(Sender: TObject);
var
  FMainCategoryID: integer;
  FCategories: String;
  pnl: TAdvPanel;
begin
  FCategories := '';
  if CategoryUpdated.Count > 0 then
  begin
    for FMainCategoryID in CategoryUpdated.Keys do
    begin
      if qryMainCategories.Locate('MainCategoryID',FMainCategoryID,[]) then
      begin
        FCategories := FCategories + qryMainCategories.FieldByName('MainCategory').AsString+#13+#10
      end;
    end;

    for FMainCategoryID in CategoryUpdated.Keys do
    begin
      pnl := TAdvPanel(FindComponent('pnl'+IntToStr(FMainCategoryID)));
      SaveLotOptions(pnl.Name);
    end;
  end;
  CategoryUpdated.Clear;
end;

procedure TfrmOptionsSelectorDEF.btnSubmitClick(Sender: TObject);
var
  frmVersionChangeLogDEF : TfrmVersionChangeLogDEF;
  bSaved: boolean;
begin
  bSaved := False;
  frmVersionChangeLogDEF := TfrmVersionChangeLogDEF.Create(self);
  try
    frmVersionChangeLogDEF.JobID := FJobID;
    frmVersionChangeLogDEF.VersionID := FVersionID;
    frmVersionChangeLogDEF.UserID := FUserID;
    frmVersionChangeLogDEF.Status := 'Submitted';
    frmVersionChangeLogDEF.ShowModal;
    bSaved := frmVersionChangeLogDEF.Saved;
  finally
    frmVersionChangeLogDEF.Release;
    if bSaved then
    begin
      RemoveControls(pnlRevision);
      BuildForm;
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.CalculateTotalAmount;
var
  i, iQty: integer;
  fPrice, fExtPrice: Currency;
  fUpgradeAmount, fTotalAmount: Currency;
  qty: TcxCurrencyEdit;
  rtl: TcxCurrencyEdit;
  prc: TcxLabel;
  ck: TcxCheckBox;
  sPrice: String;
  sUsePrice: String;
begin
  iQty := 0;
  fUpgradeAmount := 0;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxLabel) or (components[i] is TcxCurrencyEdit) then
    begin
      if FShowingRetail then
        sUsePrice := 'RetailPrice'
      else
        sUsePrice := 'lblPrice';

      if ContainsText(components[i].name, sUsePrice) then
      begin
        ck := TcxCheckBox(FindComponent('ckSelected'+IntToStr(components[i].Tag)));
        if (ck <> nil) and ck.Checked then
        begin
          iQty := 1;
          fPrice := 0;

          if (components[i] is TcxLabel) then
          begin
            prc := TcxLabel(components[i]);
            if prc <> nil then
            begin
              if (prc.Parent.Tag = 1) and (FShowingRetail) then
              begin
                fPrice := 0;
              end
              else
              begin
                sPrice := StringReplace(prc.Caption, '$', '', [rfReplaceAll]);
                fPrice := StrToFloatDef(StringReplace(sPrice, ',', '', [rfReplaceAll]),0);
              end;
            end;
          end;

          if (components[i] is TcxCurrencyEdit) then
          begin
            rtl := TcxCurrencyEdit(components[i]);
            if rtl <> nil then
            begin
              if (rtl.Parent.Tag = 1) then
              begin
                fPrice := 0;
              end
              else
              begin
                fPrice := rtl.Value;
              end;
            end;
          end;


          qty := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(components[i].Tag)));
          if qty <> nil then iQty := Round(qty.Value);
          if iQty = 0 then iQty := 1;

          fExtPrice := iQty * fPrice;

          fUpgradeAmount := fUpgradeAmount + fExtPrice;
        end;
      end;
    end;
  end;
  fTotalAmount := fUpgradeAmount + qryJobInfo.FieldByName('BaseHouseAmount').AsCurrency;

  if FShowingRetail then
    lblUpgradeAmount.Caption :=
      FormatCurr('$#,###,##0.00', fUpgradeAmount)
  else
    lblUpgradeAmount.Caption := FormatCurr('$#,###,##0.00', fUpgradeAmount);

  lblTotalAmount.Caption := FormatCurr('$#,###,##0.00', fTotalAmount);
end;

procedure TfrmOptionsSelectorDEF.cbExit(Sender: TObject);
var
  FUpdated: boolean;
begin
  if CategoryUpdated.TryGetValue(TcxComboBox(Sender).Parent.Tag, FUpdated) = False then
  begin
    CategoryUpdated.Add(TcxComboBox(Sender).Parent.Tag, FUpdated);
  end;
end;

procedure TfrmOptionsSelectorDEF.ClearAllLotOptions;
var
  i,FProjectOptionsID : integer;
  cur: TcxCurrencyEdit;
  cb : TcxComboBox;
  edt: TcxTextEdit;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxCheckBox) then
    begin
      {$region 'Clear Selections'}
      FProjectOptionsID := TcxCheckBox(components[i]).Tag;
      if FProjectOptionsID = 0 then continue;

      TcxCheckBox(components[i]).Checked := False;

      // Get Retail Price
      cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) then
      begin
        cur.Value := 0;
      end;

      // Get Qty
      cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) then
      begin
        cur.Value := 0;
      end;

      // Get Location
      cb := TcxComboBox(FindComponent('cbLocations'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) then
      begin
        cb.Text := '';
      end;

      // Get Wood/Finish Choice 1
      cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) then
      begin
        cb.Text := '';
      end;

      // Get Wood/Finish Choice 2
      cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) then
      begin
       cb.Text := '';
      end;

      // Get Comments
      edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(FProjectOptionsID)));
      if (edt <> nil) then
      begin
        edt.Clear;
      end;
      {$endRegion}
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.ClearLevelsIn4(const aCategoryID, aOptionID: integer);
var
  i, j, OptionFound: integer;
  pnl: TAdvPanel;
  ck: TcxCheckBox;
  cur: TcxCurrencyEdit;
  cb: TcxComboBox;
  edt: TcxTextEdit;
  IDs: TList<integer>;
begin
  IDs := TList<integer>.Create;
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TAdvPanel) and (TAdvPanel(components[i]).Tag = aCategoryID) then
    begin
      pnl := TAdvPanel(components[i]);

      for j := 0 to TWinControl(pnl).ControlCount - 1 do
      begin
        if (TWinControl(pnl).Controls[j] is TcxLabel) and
            ((ContainsText(TcxLabel(TWinControl(pnl).Controls[j]).Caption,'Level')) or
              (ContainsText(TcxLabel(TWinControl(pnl).Controls[j]).Caption,'Group'))) then
        begin
//          if TcxLabel(TWinControl(pnl).Controls[j]).Tag <> aOptionID then
          begin
            if not(IDs.BinarySearch(TcxLabel(TWinControl(pnl).Controls[j]).Tag,OptionFound)) then
              IDs.Add(TcxLabel(TWinControl(pnl).Controls[j]).Tag);
          end;
        end;
      end;
    end;
  end;

  for i := 0 to IDs.Count - 1 do
  begin
    // Get Qty
    ck := TcxCheckBox(FindComponent('ckSelected'+IntToStr(IDs[i])));
    if (ck <> nil)  then
    begin
      ck.OnClick := nil;
      ck.Checked := IDs[i] = aOptionID;
      ck.OnClick := SelectedOnClick;
    end;

    // Get Retail Price
    cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(IDs[i])));
    if (cur <> nil)  then
    begin
      cur.Value := 0;
    end;

    // Get Qty
    cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(IDs[i])));
    if (cur <> nil)  then
    begin
      cur.Value := 0;
    end;

    // Get Location
    cb := TcxComboBox(FindComponent('cbLocations'+IntToStr(IDs[i])));
    if (cb <> nil) then
    begin
      cb.Text := '';
    end;

    // Get Wood/Finish Choice 1
    cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(IDs[i])));
    if (cb <> nil) then
    begin
      cb.Text := '';
    end;

   // Get Wood/Finish Choice 2
    cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(IDs[i])));
    if (cb <> nil) then
    begin
      cb.Text := '';
    end;

    // Get Comments
    edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(IDs[i])));
    if (edt <> nil)  then
    begin
      edt.Clear;
    end;
  end;

  IDs.Clear;
  IDs.Free;
end;

procedure TfrmOptionsSelectorDEF.CreatePanel(const aMainCategory: String;
  aMainCategoryID: integer; aComplete: boolean; aHasQty, aHasLocation, aHasChoices: integer);
var
  aPanel: TAdvPanel;
  aLabel, lbl: TcxLabel;
  ck: TcxCheckBox;
  cur: TcxCurrencyEdit;
  cb: TcxComboBox;
  edt: TcxTextEdit;
  iTop, iLastTop, iLastHeight: integer;
  sWoodFinish, sStyleSizeCenter: String;
begin
  {$region 'Main Category Panels}
  aPanel := TAdvPanel.Create(Self);
  aPanel.Parent := pnlRevision;
  aPanel.Name := 'pnl'+ IntToStr(aMainCategoryID);
  aPanel.Caption.MinMaxButton := pnlTemplate.Caption.MinMaxButton;
  aPanel.Caption.MinMaxButtonColor := pnlTemplate.Caption.MinMaxButtonColor;
  aPanel.Caption.Text := '<IND x="5"><B><FONT size="12">'+aMainCategory+'</FONT></B>';
  aPanel.Caption.Visible := pnlTemplate.Visible;
  aPanel.Caption.Height := pnlTemplate.Caption.Height;
  aPanel.Caption.Color := pnlTemplate.Caption.Color;
  aPanel.BevelInner := pnlTemplate.BevelInner;
  aPanel.BevelOuter := pnlTemplate.BevelOuter;
  aPanel.Align := pnlTemplate.Align;
  aPanel.Color := pnlTemplate.Color;
  aPanel.Tag := aMainCategoryID;
  aPanel.BorderStyle := pnlTemplate.BorderStyle;
  aPanel.OnCaptionDblClick := PanelCaptionDoubleClick;
  aPanel.PopupMenu := PopupMenu1;
  {$endregion}

  {$region 'Labels'}
  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateSelect.Caption;
  aLabel.Top := lbTemplateSelect.Top;
  aLabel.Left := lbTemplateSelect.Left;
  alabel.Style.Font := lbTemplateSelect.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  if not(FRetailVersion) then
    alabel.Caption := 'Option Code'
  else
    alabel.Caption := 'Location';
  aLabel.Top := lbTemplateOptionCode.Top;
  aLabel.Left := lbTemplateOptionCode.Left;
  alabel.Style.Font := lbTemplateOptionCode.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateDescription.Caption;
  aLabel.Top := lbTemplateDescription.Top;
  aLabel.Left := lbTemplateDescription.Left;
  alabel.Style.Font := lbTemplateDescription.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateSubCategory.Caption;
  aLabel.Top := lbTemplateSubCategory.Top;
  aLabel.Left := lbTemplateSubCategory.Left;
  alabel.Style.Font := lbTemplateSubCategory.Style.Font;
  alabel.Visible := not(FRetailVersion);

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  if not(FRetailVersion) then
    alabel.Caption := 'Business Price'
  else
    alabel.Caption := 'Retail Price';
  aLabel.Top := lbTemplatePrice.Top;
  aLabel.Tag := lbTemplatePrice.Tag;
  aLabel.Left := lbTemplatePrice.Left;
  alabel.Style.Font := lbTemplatePrice.Style.Font;

  if aHasQty <> 0 then
  begin
    aLabel := TcxLabel.Create(Self);
    aLabel.Parent := aPanel;
    alabel.Caption := lbTemplateQty.Caption;
    aLabel.Top := lbTemplateQty.Top;
    aLabel.Left := lbTemplateQty.Left;
    alabel.Style.Font := lbTemplateQty.Style.Font;
  end;

  if aHasLocation <> 0 then
  begin
    aLabel := TcxLabel.Create(Self);
    aLabel.Parent := aPanel;
    alabel.Caption := lbTemplateLocation.Caption;
    aLabel.Top := lbTemplateLocation.Top;
    aLabel.Left := lbTemplateLocation.Left;
    alabel.Style.Font := lbTemplateLocation.Style.Font;
  end;

  if aHasChoices <> 0  then
  begin
    aLabel := TcxLabel.Create(Self);
    aLabel.Parent := aPanel;
    alabel.Caption := lbTemplateChoice1.Caption;
    aLabel.Top := lbTemplateChoice1.Top;
    aLabel.Left := lbTemplateChoice1.Left;
    alabel.Style.Font := lbTemplateChoice1.Style.Font;

    aLabel := TcxLabel.Create(Self);
    aLabel.Parent := aPanel;
    alabel.Caption := lbTemplateChoice2.Caption;
    aLabel.Top := lbTemplateChoice2.Top;
    aLabel.Left := lbTemplateChoice2.Left;
    alabel.Style.Font := lbTemplateChoice2.Style.Font;
  end;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateComments.Caption;
  aLabel.Top := lbTemplateComments.Top;
  aLabel.Left := lbTemplateComments.Left;
  alabel.Style.Font := lbTemplateComments.Style.Font;
//  alabel.Visible := False;

  {$endregion}

  iTop := lblTemplateOptionCode.Top;
  qryOptions.Filter := 'MainCategoryID = '+IntToStr(aMainCategoryID);
  qryOptions.Filtered := True;
  qryOptions.First;
  while not qryOptions.eof do
  begin
    {$region 'Selected'}
    ck := TcxCheckBox.Create(Self);
    ck.Parent := aPanel;
    ck.Name := 'ckSelected'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    ck.Caption := ckTemplateSelected.Caption;
    ck.Left := ckTemplateSelected.Left;
    ck.StyleDisabled.TextColor := clWindowText;
    ck.Top := iTop;
    ck.Checked := qryOptions.FieldByName('Selected').AsBoolean;
    ck.Properties.NullStyle := nssUnchecked;
    ck.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    ck.Hint := ck.Name;
    ck.Enabled := not(aComplete);
    ck.OnClick := SelectedOnClick;
//    ck.ShowHint := True;
    {$endregion}

    {$region 'Option Code'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblOptionCode'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateOptionCode.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplateOptionCode.Width;
    lbl.AutoSize:= lblTemplateOptionCode.AutoSize;
    lbl.Properties.Alignment.Horz := taCenter;
    lbl.Caption := qryOptions.FieldByName('OptionCode').AsString;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
//    lbl.Enabled := False;
//    lbl.StyleDisabled.TextColor := clWindowText;
    lbl.Visible := not(FRetailVersion);
    lbl.ShowHint := True;
    {$endregion}

    {$region 'Location'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblProjectRoom'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateOptionCode.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplateOptionCode.Width;
    lbl.AutoSize:= lblTemplateOptionCode.AutoSize;
    lbl.Properties.Alignment.Horz := taCenter;
//    lbl.Caption := qryOptions.FieldByName('ProjectOptionsID').AsString; //Testing
    lbl.Caption := qryOptions.FieldByName('ProjectRoom').AsString;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
//    lbl.Enabled := False;
//    lbl.StyleDisabled.TextColor := clWindowText;
    lbl.Visible := FRetailVersion;
    {$endregion}

    {$region 'Sub Category'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblSubCategory'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateSubCategory.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplateSubCategory.Width;
    lbl.Caption := qryOptions.FieldByName('SubCategory').AsString;
    lbl.Properties.Alignment.Horz := taCenter;
    lbl.Properties.ShowAccelChar := False;
    lbl.AutoSize:= lblTemplateSubCategory.AutoSize;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
//    lbl.Enabled := not(aComplete);
//    lbl.StyleDisabled.TextColor := clWindowText;
    lbl.Properties.Alignment := lblTemplateSubCategory.Properties.Alignment;
//    lbl.ShowHint := True;
    lbl.Visible := not(FRetailVersion);
    {$endregion}

    {$region 'Description'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblDescription'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateDescription.Left;
    lbl.Top := iTop;
    lbl.Properties.WordWrap := True;
    lbl.Caption := qryOptions.FieldByName('Description').AsString;
    lbl.Width := 375;
    lbl.AutoSize:= True;
    lbl.Properties.Alignment.Horz := taLeftJustify;
    lbl.Properties.ShowAccelChar := False;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Anchors := lblTemplateDescription.Anchors;
    lbl.Hint :=  lbl.Name;
//    lbl.Enabled := not(aComplete);
//    lbl.StyleDisabled.TextColor := clWindowText;
//    lbl.ShowHint := True;
    iLastHeight := lbl.Height;
    iLastTop := lbl.Top;
    {$endregion}

    {$region 'ChoiceType'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblChoiceType'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateChoiceType.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplateChoiceType.Width;
    lbl.Caption := qryOptions.FieldByName('ChoiceType').AsString;
    lbl.Properties.Alignment := lblTemplateChoiceType.Properties.Alignment;
    lbl.AutoSize:= lblTemplateChoiceType.AutoSize;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
    lbl.Visible := False;
//    lbl.ShowHint := True;
    {$endregion}

    {$region 'Enter Retail Price'}
    if qryOptions.FieldByName('HasPrice').AsBoolean then
    begin
      FHasEnteredPrice := True;
      cur := TcxCurrencyEdit.Create(Self);
      cur.Parent := aPanel;
      cur.Name := 'edtRetailPrice'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
      cur.Properties.DecimalPlaces := 2;
      cur.Properties.DisplayFormat := '$,0.00;($,0.00)';
      cur.Left := edtTemplateRetailPrice.Left;
      cur.Top := iTop;
      cur.Width := edtTemplateRetailPrice.Width;
//      cur.Value := StrToFloatDEF(StringReplace(qryOptions.FieldByName('Price').AsString,'$','',[]) ,0);
      cur.Value := StrToFloatDEF(StringReplace(qryOptions.FieldByName('RetailPrice').AsString,'$','',[]) ,0);
      cur.Enabled := qryOptions.FieldByName('Selected').AsBoolean;
      cur.Properties.Alignment.Horz := taRightJustify;
      cur.StyleDisabled.Color := clBtnFace;
      cur.StyleDisabled.TextColor := clWindowText;
      cur.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
      cur.Hint := cur.Name;
      cur.OnExit := RetailPriceExit;
      cur.Enabled := not(aComplete);
      cur.StyleDisabled.TextColor := clWindowText;
//      cur.ShowHint := True;
    end
    else
    {$endregion}
    begin
      {$region 'Price'}
      lbl := TcxLabel.Create(Self);
      lbl.Parent := aPanel;
      lbl.Name := 'lblPrice'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
      lbl.Left := lblTemplatePrice.Left;
      lbl.Top := iTop;
      lbl.Width := lblTemplatePrice.Width;
      lbl.Caption := qryOptions.FieldByName('Price').AsString;
      lbl.AutoSize := lblTemplatePrice.AutoSize;
      lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
      lbl.Properties.Alignment.Horz := taRightJustify;
      lbl.Hint := lbl.Name;
  //    lbl.Enabled := not(aComplete);
  //    lbl.StyleDisabled.TextColor := clWindowText;
      lbl.Visible := not(FRetailVersion);
  //    lbl.ShowHint := True;
      {$endregion}

      {$region 'Retail Price'}
      lbl := TcxLabel.Create(Self);
      lbl.Parent := aPanel;
      lbl.Name := 'lblRetailPrice'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
      lbl.Left := lblTemplatePrice.Left;
      lbl.Top := iTop;
      lbl.Width := lblTemplatePrice.Width;
      lbl.Caption := qryOptions.FieldByName('RetailPrice').AsString;
      lbl.AutoSize := lblTemplatePrice.AutoSize;
      lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
      lbl.Properties.Alignment.Horz := taRightJustify;
      lbl.Hint := lbl.Name;
  //    lbl.Enabled := not(aComplete);
  //    lbl.StyleDisabled.TextColor := clWindowText;
      lbl.Visible := FRetailVersion and (aPanel.Tag <> 1);
  //    lbl.ShowHint := True;
      {$endregion}
    end;

    {$region 'Qty'}
    if qryOptions.FieldByName('HasQty').AsBoolean then
    begin
      cur := TcxCurrencyEdit.Create(Self);
      cur.Parent := aPanel;
      cur.Name := 'edtQty'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
      cur.Properties.DecimalPlaces := 0;
      cur.Properties.DisplayFormat := '0';
      cur.Left := edtTemplateQty.Left;
      cur.Top := iTop;
      cur.Width := edtTemplateQty.Width;
      cur.Value := qryOptions.FieldByName('Qty').AsInteger;
      cur.Enabled := qryOptions.FieldByName('Selected').AsBoolean;
      cur.Properties.Alignment.Horz := taRightJustify;
      cur.StyleDisabled.Color := clBtnFace;
      cur.StyleDisabled.TextColor := clWindowText;
      cur.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
      cur.Hint := cur.Name;
      cur.OnExit := QtyExit;
      cur.Enabled := not(aComplete);
      cur.StyleDisabled.TextColor := clWindowText;

//      cur.ShowHint := True;
    end;
    {$endregion}

    {$region 'Location'}
//    if qryOptions.FieldByName('HasLocation').AsBoolean then
//    begin
//      cb := TcxComboBox.Create(Self);
//      cb.Parent := aPanel;
//      cb.Name := 'cbLocations'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
//      cb.Properties.Items.Clear;
//      cb.Text := '* Select a location *';
//      PopulateLocationComboBox(cb);
//      cb.Enabled := qryOptions.FieldByName('Selected').AsBoolean;
//      cb.Properties.Alignment := cbTemplateLocations.Properties.Alignment;
//      cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
//      cb.Left := cbTemplateLocations.Left;
//      cb.Top := iTop;
//      cb.Width := cbTemplateLocations.Width;
//      cb.Hint := cb.Name;
//      cb.Enabled := not(aComplete);
//      cb.StyleDisabled.TextColor := clWindowText;
////      cb.ShowHint := True;
//    end;
    {$endregion}

    {$region 'Choice 1'}
    if (qryOptions.FieldByName('HasChoices').AsBoolean) then
    begin
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Wood / Finish') then
      begin
        cb := TcxComboBox.Create(Self);
        cb.Parent := aPanel;
        cb.Name := 'cbChoice1'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        cb.Properties.Items.Clear;
        cb.Text := '';
        PopulateWoodFinishComboBox(cb,qryOptions.FieldByName('ProjectOptionsID').AsInteger);
        sWoodFinish := cb.Text;
        cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        cb.Left := cbTemplateChoice1.Left;
        cb.Top := iTop;
        cb.Width := cbTemplateChoice1.Width;
        cb.Properties.Alignment := cbTemplateChoice1.Properties.Alignment;
        cb.Properties.OnCloseUp := OnWoodFinishChoice1Close;
        cb.Hint := cb.Name;
        cb.OnExit := cbExit;
        cb.Enabled := not(aComplete);
        cb.StyleDisabled.TextColor := clWindowText;
        cb.ShowHint := True;
      end
      else
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Hardware') then
      begin
        cb := TcxComboBox.Create(Self);
        cb.Parent := aPanel;
        cb.Name := 'cbChoice1'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        cb.Properties.Items.Clear;
//        cb.Text := '* Select a Choice *';
        cb.Text := '';
        PopulateStyleSizeCenterComboBox(cb,qryOptions.FieldByName('ProjectOptionsID').AsInteger);
        sStyleSizeCenter := cb.Text;
//        cb.Enabled := qryOptions.FieldByName('Selected').AsBoolean;
        cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        cb.Left := cbTemplateChoice1.Left;
        cb.Top := iTop;
        cb.Width := cbTemplateChoice1.Width;
        cb.Properties.Alignment := cbTemplateChoice1.Properties.Alignment;
        cb.Properties.OnCloseUp := OnHardwareChoice1Close;
        cb.Hint := cb.Name;
        cb.OnExit := cbExit;
        cb.Enabled := not(aComplete);
        cb.StyleDisabled.TextColor := clWindowText;
        cb.ShowHint := True;
      end;
    end;

    {$endregion}

    {$region 'Choice 2'}
    if (qryOptions.FieldByName('HasChoices').AsBoolean) then
    begin
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Wood / Finish') then
      begin
        cb := TcxComboBox.Create(Self);
        cb.Parent := aPanel;
        cb.Name := 'cbChoice2'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        cb.Properties.Items.Clear;
        cb.Text := '';
        PopulateDoorStyleComboBox(cb,qryOptions.FieldByName('ProjectOptionsID').AsInteger, sWoodFinish);
        cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        cb.Left := cbTemplateChoice2.Left;
        cb.Top := iTop;
        cb.Width := cbTemplateChoice2.Width;
        cb.Properties.Alignment := cbTemplateChoice2.Properties.Alignment;
        cb.Hint := cb.Name;
        cb.OnExit := cbExit;
        cb.Enabled := not(aComplete);
        cb.StyleDisabled.TextColor := clWindowText;
        cb.ShowHint := True;
      end
      else
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Hardware') then
      begin
        cb := TcxComboBox.Create(Self);
        cb.Parent := aPanel;
        cb.Name := 'cbChoice2'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        cb.Properties.Items.Clear;
        cb.Text := '';
        PopulateFinishComboBox(cb,qryOptions.FieldByName('ProjectOptionsID').AsInteger, sStyleSizeCenter);
        cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        cb.Left := cbTemplateChoice2.Left;
        cb.Top := iTop;
        cb.Width := cbTemplateChoice2.Width;
        cb.Properties.Alignment := cbTemplateChoice2.Properties.Alignment;
        cb.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        cb.Hint := cb.Name;
        cb.OnExit := cbExit;
        cb.Enabled := not(aComplete);
        cb.StyleDisabled.TextColor := clWindowText;
//        cb.ShowHint := True;
      end;
    end;
    {$endregion}

    {$region 'Comments'}
    edt := TcxTextEdit.Create(Self);
    edt.Parent := aPanel;
    edt.Name := 'edtComments'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    edt.Left := edtTemplateComments.Left;
    edt.Top := iTop;
    edt.Width := edtTemplateComments.Width;
    edt.Text := qryOptions.FieldByName('Comments').AsString;
    edt.Enabled := qryOptions.FieldByName('Selected').AsBoolean and not(aComplete);
    edt.Properties.Alignment.Horz := edtTemplateComments.Properties.Alignment.Horz;
    edt.StyleDisabled.Color := clBtnFace;
    edt.StyleDisabled.TextColor := clWindowText;
    edt.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    edt.Hint := edt.Name;
    edt.OnExit := EdtExit;
    edt.StyleDisabled.TextColor := clWindowText;
//    edt.Enabled := not(aComplete);
//      edt.ShowHint := True;
//    edt.Visible := False;
    {$endregion}

    iTop := iLastTop + iLastHeight + 6;

    qryOptions.Next;
  end;

  aPanel.Height := lbl.Top + lbl.Height + 15;

  FMainPanelHeight := FMainPanelHeight + aPanel.Height;
end;

procedure TfrmOptionsSelectorDEF.EdtExit(Sender: TObject);
var
  FUpdated: boolean;
begin
  if CategoryUpdated.TryGetValue(TcxTextEdit(Sender).Parent.Tag, FUpdated) = False then
  begin
    CategoryUpdated.Add(TcxTextEdit(Sender).Parent.Tag, FUpdated);
  end;
end;

procedure TfrmOptionsSelectorDEF.edtFindKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtFind.Text) > 0) then
  begin
    btnFind.Click;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnViewSelectedClick(Sender: TObject);
var
  frmViewOptionsSelector: TfrmViewOptionsSelector;
begin
  frmViewOptionsSelector := TfrmViewOptionsSelector.Create(Self);
  try
    frmViewOptionsSelector.JobID := FJobID;
    frmViewOptionsSelector.VersionID := FVersionID;
    frmViewOptionsSelector.UserID := FUserID;
    frmViewOptionsSelector.ShowButtons := True;
    frmViewOptionsSelector.RetailVersion := FRetailVersion;
    frmViewOptionsSelector.ShowModal;
  finally
    frmViewOptionsSelector.Release;
  end;
end;

procedure TfrmOptionsSelectorDEF.BuildForm;
begin
  FShowingRetail := False;
  FHasEnteredPrice := False;

  pnlRevision.Visible := False;
  FMainPanelHeight := 0;
  HighLightOptionID := 0;
  pnlTop.SetFocus;

  CategoryUpdated := TDictionary<integer, boolean>.Create;

  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;

  qryJobInfo.Close;
  qryJobinfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobinfo.ParamByName('VersionID').AsInteger := FVersionID;
  qryJobInfo.Open();

  lbOCIPAmount.Visible := ShowOCIP(FProjectID);
  lblOCIPAmount.Visible := ShowOCIP(FProjectID);

  qryWoodFinishChoices.Close;
  qryWoodFinishChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  qryWoodFinishChoices.Open();

  qryDoorStyleChoices.Close;
  qryDoorStyleChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  qryDoorStyleChoices.Open();

  qryHardwareStyleSizeCenterChoices.Close;
  qryHardwareStyleSizeCenterChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  qryHardwareStyleSizeCenterChoices.Open();

  qryHardwareFinishChoices.Close;
  qryHardwareFinishChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  qryHardwareFinishChoices.Open();

  qryFindWoodFinish.Close;
  qryFindWoodFinish.ParamByName('ProjectID').AsInteger := FProjectID;
  qryFindWoodFinish.Open();

  qryFindStyleSizeCenter.Close;
  qryFindStyleSizeCenter.ParamByName('ProjectID').AsInteger := FProjectID;
  qryFindStyleSizeCenter.Open();

  qryFindDoorStyle.Close;
  qryFindDoorStyle.ParamByName('ProjectID').AsInteger := FProjectID;
  qryFindDoorStyle.Open();

  qryFindHardwareFinish.Close;
  qryFindHardwareFinish.ParamByName('ProjectID').AsInteger := FProjectID;
  qryFindHardwareFinish.Open();

  cbTemplateLocations.Properties.Items.Clear;
  qryLocations.Close;
  qryLocations.Open();
  while not qryLocations.eof do
  begin
    cbTemplateLocations.Properties.Items.Add(qryLocations.FieldByName('Description').AsString);
    qryLocations.Next;
  end;

  qryMainCategories.Close;
  qryMainCategories.ParamByName('JobID').AsInteger := FJobID;
  qryMainCategories.ParamByName('PlanID').AsInteger := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryMainCategories.ParamByName('ProjectOptionsPricingProgramID').AsInteger := qryJobInfo.FieldByName('ProjectOptionsPricingProgramID').AsInteger;
  qryMainCategories.ParamByName('VersionID').AsInteger := FVersionID;
  qryMainCategories.Open();

  qryOptions.Close;
  qryOptions.ParamByName('JobID').AsInteger := FJobID;
  qryOptions.ParamByName('PlanID').AsInteger := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryOptions.ParamByName('ProjectOptionsPricingProgramID').AsInteger := qryJobInfo.FieldByName('ProjectOptionsPricingProgramID').AsInteger;
  qryOptions.ParamByName('VersionID').AsInteger := FVersionID;
  qryOptions.Open();

  qryVersion.Close;
  qryVersion.ParamByName('VersionID').AsInteger := FVersionID;
  qryVersion.Open();
  lbVersionDescription.Caption := 'Version ' +qryVersion.FieldByName('VersionNumber').AsString;
  lbRevisionStatus.Caption := qryVersion.FieldByName('RevisionStatus').AsString;
  qryVersion.Close;

  StatusButtons(FJobID);

  if lbRevisionStatus.Caption = 'Active' then lbRevisionStatus.Style.Color := dmOptionsSelector.styActive.Color
  else
  if lbRevisionStatus.Caption = 'Submitted' then lbRevisionStatus.Style.Color := dmOptionsSelector.stySubmitted.Color
  else
  if lbRevisionStatus.Caption = 'Customer Approved' then lbRevisionStatus.Style.Color := dmOptionsSelector.styCustomerApproved.Color
  else
  if lbRevisionStatus.Caption = 'Builder Approved' then lbRevisionStatus.Style.Color := dmOptionsSelector.styBuilderApproved.Color
  else
  if lbRevisionStatus.Caption = 'Cancelled' then lbRevisionStatus.Style.Color := dmOptionsSelector.styCancelled.Color;

  qryAllSelectionsComplete.Close;
  qryAllSelectionsComplete.ParamByName('JobID').AsInteger := FJobID;
  qryAllSelectionsComplete.Open();

  qryMainCategories.First;
  while not qryMainCategories.eof do
  begin
    CreatePanel
      (qryMainCategories.FieldByName('MainCategory').AsString,
        qryMainCategories.FieldByName('MainCategoryID').AsInteger,
         lbRevisionStatus.Caption <> 'Active', //qryMainCategories.FieldByName('Complete').AsBoolean,
          qryMainCategories.FieldByName('HasQty').AsInteger,
           qryMainCategories.FieldByName('HasLocation').AsInteger,
            qryMainCategories.FieldByName('HasChoices').AsInteger);
    qryMainCategories.Next;
  end;
  pnlRevision.Height := FMainPanelHeight + 15;
  btnCollapse.Click;

  if FRetailVersion then
  begin
    btnRetailCost.Visible := False;
    btnBillingSheet.Visible := False;
    btnRetailCost.Click;
    lbFind.Visible := False;
    edtFind.Visible := False;
    btnFind.Visible := False;
    btnPrint.Visible := False;
    btnViewSelected.Visible := False;
  end;

  qryAffected.Close;
  qryAffected.ParamByName('ProjectID').AsInteger := FProjectID;
  qryAffected.Open();

  qryGroups.Close;
  qryGroups.ParamByName('ProjectID').AsInteger := FProjectID;
  qryGroups.Open();

  pnlRevision.Visible := True;
  CalculateTotalAmount;
end;

procedure TfrmOptionsSelectorDEF.Button1Click(Sender: TObject);
var
  i, j: integer;
  pnl: TAdvPanel;
begin
  qryValuePackages.Close;
  qryValuePackages.ParamByName('ProjectID').AsInteger := FProjectID;
  qryValuePackages.Open();

  while not qryValuePackages.eof do
  begin
    for i := 0 to Componentcount - 1 do
    begin
      if (components[i] is TAdvPanel) then
      begin
        pnl := TAdvPanel(components[i]);
        if pnl.Tag = qryValuePackages.FieldByName('MainCategoryID').AsInteger then pnl.Caption.Text := pnl.Caption.Text + ' **';
        for j := 0 to Componentcount - 1 do
        begin
          if (components[j] is TcxCheckBox) and (TcxCheckBox(components[j]).Parent = pnl) then
          begin
            TcxCheckBox(components[j]).Checked := IsPackageOption(TcxCheckBox(components[j]).Tag);
            TcxCheckBox(components[j]).Enabled := IsPackageOption(TcxCheckBox(components[j]).Tag);
          end;
          if (components[j] is TcxCurrencyEdit) and (TcxCurrencyEdit(components[j]).Parent = pnl) then
          begin
            TcxCurrencyEdit(components[j]).Value := 0;
            TcxCurrencyEdit(components[j]).Enabled := IsPackageOption(TcxCheckBox(components[j]).Tag);
          end;
          if (components[j] is TcxComboBox) and (TcxComboBox(components[j]).Parent = pnl) then
          begin
            TcxComboBox(components[j]).ItemIndex := -1;
            TcxComboBox(components[j]).Enabled := IsPackageOption(TcxCheckBox(components[j]).Tag);
          end;
        end;
      end;
    end;
    qryValuePackages.Next;
  end;
end;

procedure TfrmOptionsSelectorDEF.btnFindClick(Sender: TObject);
var
  i: integer;
  lb: TcxLabel;
  pnl: TAdvPanel;
  FoundIt : boolean;
begin
  Foundit := False;
  if HighLightOptionID <> 0 then
  begin
    {$region 'Clear Row'}
    lb := TcxLabel(FindComponent('lblOptionCode'+IntToStr(HighLightOptionID)));
    if lb <> nil then
    begin
      lb.Style.TextStyle := [];
    end;

    lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(HighLightOptionID)));
    if lb <> nil then
    begin
      lb.Style.TextStyle := [];
    end;

    lb := TcxLabel(FindComponent('lblDescription'+IntToStr(HighLightOptionID)));
    if lb <> nil then
    begin
      lb.Style.TextStyle := [];
    end;
    {$endregion}
  end;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxLabel) then
    begin
      lb := TcxLabel(components[i]);
      if lb.Caption = edtFind.Text then
      begin
        Foundit := True;
        HighLightOptionID := lb.Tag;
        //Position
        AdvScrollBox1.HorzScrollBar.Position := lb.Parent.Left;
        AdvScrollBox1.VertScrollBar.Position := lb.Parent.Top;
        pnl := TAdvPanel(lb.Parent);
        if pnl.Collaps then pnl.Collaps := False;

        {$region 'Highlight Row'}
        lb := TcxLabel(FindComponent('lblOptionCode'+IntToStr(HighLightOptionID)));
        if lb <> nil then
        begin
          lb.Style.TextStyle := [fsUnderline];
        end;


        lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(HighLightOptionID)));
        if lb <> nil then
        begin
          lb.Style.TextStyle := [fsUnderline];
        end;

        lb := TcxLabel(FindComponent('lblDescription'+IntToStr(HighLightOptionID)));
        if lb <> nil then
        begin
          lb.Style.TextStyle := [fsUnderline];
        end;
        {$endregion}
      end;
    end;
  end;

  if not(FoundIT) then MessageDlg('Option Code not Found.', mtInformation, [mbOK], 0);
end;

procedure TfrmOptionsSelectorDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  FMainCategoryID: integer;
  FCategories: String;
  pnl: TAdvPanel;
begin
  FCategories := '';
  if CategoryUpdated.Count > 0 then
  begin
    for FMainCategoryID in CategoryUpdated.Keys do
    begin
      if qryMainCategories.Locate('MainCategoryID',FMainCategoryID,[]) then
      begin
        FCategories := FCategories + qryMainCategories.FieldByName('MainCategory').AsString+#13+#10
      end;
    end;
    if (MessageDlg('Save Changes to;'+#13+#10+FCategories, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      for FMainCategoryID in CategoryUpdated.Keys do
      begin
        pnl := TAdvPanel(FindComponent('pnl'+IntToStr(FMainCategoryID)));
        SaveLotOptions(pnl.Name);
      end;
    end;
  end;
  CategoryUpdated.Free;
end;

procedure TfrmOptionsSelectorDEF.FormShow(Sender: TObject);
begin
  BuildForm;
end;

procedure TfrmOptionsSelectorDEF.SetUpGroupRules(const aChecked: boolean;
  const aOptionID: integer);
  {$region 'EnableAllGroupMembers'}
  procedure EnableAllGroupMembers(const aOptionID: integer);
  var
    ck: TcxCheckBox;
    lb: TcxLabel;
    cur: TcxCurrencyEdit;
    cb: TcxComboBox;
    edt: TcxTextEdit;  begin
    ck := TcxCheckBox(FindComponent('ckSelected'+IntToStr(aOptionID)));
    if (ck <> nil) then
    begin
      ck.Enabled := True;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(aOptionID)));
    if (cur <> nil) then
    begin
      cur.Enabled := True;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(aOptionID)));
    if (cur <> nil) then
    begin
      cur.Enabled := True;
    end;

    cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(aOptionID)));
    if (cb <> nil) then
    begin
      cb.Enabled := True;
    end;

    cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(aOptionID)));
    if (cb <> nil) then
    begin
      cb.Enabled := True;
    end;

    edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(aOptionID)));
    if (edt <> nil) then
    begin
      edt.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblOptionCode'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblProjectRoom'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblDescription'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblPrice'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;

    lb := TcxLabel(FindComponent('lblRetailPrice'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := True;
    end;
  end;
  {$endregion}
  {$region 'DisableAllGroupMembers'}
  procedure DisableOtherGroupMembers(const aOptionID: integer);
  var
    ck: TcxCheckBox;
    lb: TcxLabel;
    cur: TcxCurrencyEdit;
    cb: TcxComboBox;
    edt: TcxTextEdit;
  begin
    ck := TcxCheckBox(FindComponent('ckSelected'+IntToStr(aOptionID)));
    if (ck <> nil) then
    begin
      ck.OnClick := nil;
      ck.Checked := False;
      ck.Enabled := False;
      ck.OnClick := SelectedOnClick;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(aOptionID)));
    if (cur <> nil) then
    begin
      cur.Value := 0;
      cur.Enabled := False;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(aOptionID)));
    if (cur <> nil) then
    begin
      cur.Value := 0;
      cur.Enabled := False;
    end;

    cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(aOptionID)));
    if (cb <> nil) then
    begin
      cb.Text := '';
      cb.Enabled := False;
    end;

    cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(aOptionID)));
    if (cb <> nil) then
    begin
      cb.Text := '';
      cb.Enabled := False;
    end;

    edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(aOptionID)));
    if (edt <> nil) then
    begin
      edt.Text := '';
      edt.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblOptionCode'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblProjectRoom'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblDescription'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblPrice'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;

    lb := TcxLabel(FindComponent('lblRetailPrice'+IntToStr(aOptionID)));
    if (lb <> nil) then
    begin
      lb.Enabled := False;
    end;
  end;
  {$endregion}
begin
  var aGroupID := 0;
  qryGroups.Filtered := False;
  if qryGroups.Locate('ProjectOptionID',aOptionID,[]) then
  begin
    aGroupID := qryGroups.FieldByName('GroupID').AsInteger;
    qryGroups.Filter := 'GroupID = '+IntToStr(aGroupID) +' AND ProjectOptionID <> '+IntToStr(aOptionID);
    qryGroups.Filtered := True;
    qryGroups.First;
    while not qryGroups.eof do
    begin
      if aChecked then
        DisableOtherGroupMembers(qryGroups.FieldByName('ProjectOptionID').AsInteger)
      else
        EnableAllGroupMembers(qryGroups.FieldByName('ProjectOptionID').AsInteger);

      qryGroups.Next;
    end;
  end;
end;

function TfrmOptionsSelectorDEF.IsPackageOption(const aTag: integer): boolean;
begin
  Result := False;
  if not(qryPackageOptions.Active) then
  begin
    qryPackageOptions.Close;
    qryPackageOptions.ParamByName('ProjectID').AsInteger := FProjectID;
    qryPackageOptions.Open();
  end;
  Result := qryPackageOptions.Locate('ProjectOptionsID',aTag,[]);
end;

procedure TfrmOptionsSelectorDEF.SelectedOnClick(Sender: TObject);
var
  cb :TcxComboBox;
  cr :TcxCurrencyEdit;
  lb :TcxLabel;
  ed :TcxTextEdit;
  FUpdated: boolean;
  iCategoryID, iOptionID: integer;
begin
  FUpdated := True;

  iCategoryID := TcxCheckBox(Sender).Parent.Tag;
  iOptionID := TcxCheckBox(Sender).Tag;

  if CategoryUpdated.TryGetValue(TcxCheckBox(Sender).Parent.Tag, FUpdated) = False then
  begin
    CategoryUpdated.Add(TcxCheckBox(Sender).Parent.Tag, FUpdated);
  end;

  cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(TcxCheckBox(Sender).Tag)));
  if cb <> nil then
  begin
    if not(TcxCheckBox(Sender).Checked) then cb.Text := '';
  end;

  cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(TcxCheckBox(Sender).Tag)));
  if cb <> nil then
  begin
    if not(TcxCheckBox(Sender).Checked) then cb.Text := '';
  end;

  cb := TcxComboBox(FindComponent('cbLocations'+IntToStr(TcxCheckBox(Sender).Tag)));
  if cb <> nil then
  begin
    cb.Enabled := TcxCheckBox(Sender).Checked;
    if not(TcxCheckBox(Sender).Checked) then cb.Text := '';
  end;

  cr := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(TcxCheckBox(Sender).Tag)));
  if cr <> nil then
  begin
    cr.Enabled := TcxCheckBox(Sender).Checked;
    if not(TcxCheckBox(Sender).Checked) then cr.Value := 0;
  end;

  cr := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(TcxCheckBox(Sender).Tag)));
  if cr <> nil then
  begin
    cr.Enabled := TcxCheckBox(Sender).Checked;
    if not(TcxCheckBox(Sender).Checked) then cr.Value := 0;
  end;

  ed := TcxTextEdit(FindComponent('edtComments'+IntToStr(TcxCheckBox(Sender).Tag)));
  if ed <> nil then
  begin
    ed.Enabled := TcxCheckBox(Sender).Checked;
    if not(TcxCheckBox(Sender).Checked) then ed.Clear;
  end;


  lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(TcxCheckBox(Sender).Tag)));

  if (iCategoryID = 4) or (iCategoryID = 5) or (iCategoryID = 7) then
  begin
    if (ContainsText(lb.Caption,'Level')) or (ContainsText(lb.Caption,'Group')) then
    begin
      ClearLevelsIn4(iCategoryID,iOptionID);
    end;
  end;

  SetUpLinkedOptions(TcxCheckBox(Sender).Checked, (TcxCheckBox(Sender).Tag));
  SetUpGroupRules(TcxCheckBox(Sender).Checked, (TcxCheckBox(Sender).Tag));

  CalculateTotalAmount;
end;

procedure TfrmOptionsSelectorDEF.OnHardwareChoice1Close(Sender: TObject);
var
  iProjectOptionsID: integer;
  cbFinish: TcxComboBox;
begin
  iProjectOptionsID := TcxComboBox(Sender).Tag;
  cbFinish := TcxComboBox(FindComponent('cbChoice2'+IntToStr(TcxComboBox(Sender).Tag)));
  if cbFinish <> nil then
  begin
    PopulateFinishComboBox(cbFinish,iProjectOptionsID, TcxComboBox(Sender).Text);
  end;
end;

procedure TfrmOptionsSelectorDEF.OnWoodFinishChoice1Close(Sender: TObject);
var
  iProjectOptionsID: integer;
  cbDoorStyle: TcxComboBox;
begin
  iProjectOptionsID := TcxComboBox(Sender).Tag;
  cbDoorStyle := TcxComboBox(FindComponent('cbChoice2'+IntToStr(TcxComboBox(Sender).Tag)));
  if cbDoorStyle <> nil then
  begin
    PopulateDoorStyleComboBox(cbDoorStyle,iProjectOptionsID, TcxComboBox(Sender).Text);
  end;
end;

procedure TfrmOptionsSelectorDEF.PanelCaptionDoubleClick(Sender: TObject);
begin
  if Sender is TAdvPanel then
  begin
    if TAdvPanel(Sender).Collaps then
      TAdvPanel(Sender).Collaps := False
    else
      TAdvPanel(Sender).Collaps := True;
  end;
end;

procedure TfrmOptionsSelectorDEF.PopulateDoorStyleComboBox(aComboBox: TcxComboBox;
  aProjectOptionsID: integer; aWoodFinish: string);
begin
  aComboBox.Properties.Items.Clear;
  if qryWoodFinishChoices.Locate('WoodFinish',aWoodFinish,[]) then
  begin
    qryDoorStyleChoices.Filter :=
      'ProjectOptionsID = '+ IntToStr(aProjectOptionsID)+
       ' AND WoodTypeID = '+qryWoodFinishChoices.FieldByName('WoodTypeID').AsString;
    qryDoorStyleChoices.Filtered := True;
    qryDoorStyleChoices.First;
    while not qryDoorStyleChoices.eof do
    begin
      aComboBox.Properties.Items.Add(qryDoorStyleChoices.FieldByName('DoorStyle').AsString);
      qryDoorStyleChoices.Next;
    end;

    var idx := aComboBox.Properties.Items.IndexOf(qryOptions.FieldByName('DoorStyle').AsString);
    aComboBox.ItemIndex := idx;
  end;
end;

procedure TfrmOptionsSelectorDEF.PopulateFinishComboBox(aComboBox: TcxComboBox;
  aProjectOptionsID: integer; aStyleSizeCenter: String);
begin
  aComboBox.Properties.Items.Clear;
  if qryHardwareStyleSizeCenterChoices.Locate('StyleSizeCenter',aStyleSizeCenter,[]) then
  begin
    qryHardwareFinishChoices.Filter :=
      'ProjectOptionsID = '+ IntToStr(aProjectOptionsID)+
        ' AND StyleSizeCenter = '+QuotedStr(aStyleSizeCenter)+
        ' AND HardwareChoiceID = '+qryHardwareStyleSizeCenterChoices.FieldByName('HardwareChoiceID').AsString;

    qryHardwareFinishChoices.Filtered := True;
    qryHardwareFinishChoices.First;
    while not qryHardwareFinishChoices.eof do
    begin
      aComboBox.Properties.Items.Add(qryHardwareFinishChoices.FieldByName('HardwareFinish').AsString);
      qryHardwareFinishChoices.Next;
    end;

    var idx := aComboBox.Properties.Items.IndexOf(qryOptions.FieldByName('HardwareFinish').AsString);
    aComboBox.ItemIndex := idx;
  end;
end;

procedure TfrmOptionsSelectorDEF.PopulateStyleSizeCenterComboBox(
  aComboBox: TcxComboBox; aProjectOptionsID: integer);
begin
  aComboBox.Properties.Items.Clear;
  qryHardwareStyleSizeCenterChoices.Filter := 'ProjectOptionsID = '+ IntToStr(aProjectOptionsID);
  qryHardwareStyleSizeCenterChoices.Filtered := True;
  qryHardwareStyleSizeCenterChoices.First;
  while not qryHardwareStyleSizeCenterChoices.eof do
  begin
    aComboBox.Properties.Items.Add(qryHardwareStyleSizeCenterChoices.FieldByName('StyleSizeCenter').AsString);
    qryHardwareStyleSizeCenterChoices.Next;
  end;

  var idx := aComboBox.Properties.Items.IndexOf(qryOptions.FieldByName('StyleSizeCenter').AsString);
  aComboBox.ItemIndex := idx;
  qryHardwareStyleSizeCenterChoices.Filtered := False;
end;

procedure TfrmOptionsSelectorDEF.PopulateWoodFinishComboBox(aComboBox: TcxComboBox;
  aProjectOptionsID: integer);
begin
  aComboBox.Properties.Items.Clear;
  qryWoodFinishChoices.Filter := 'ProjectOptionsID = '+ IntToStr(aProjectOptionsID);
  qryWoodFinishChoices.Filtered := True;
  qryWoodFinishChoices.First;
  while not qryWoodFinishChoices.eof do
  begin
    aComboBox.Properties.Items.Add(qryWoodFinishChoices.FieldByName('WoodFinish').AsString);
    qryWoodFinishChoices.Next;
  end;

  var idx := aComboBox.Properties.Items.IndexOf(qryOptions.FieldByName('WoodFinish').AsString);
  aComboBox.ItemIndex := idx;
  qryWoodFinishChoices.Filtered := False;
end;

procedure TfrmOptionsSelectorDEF.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FProjectOptionsPricingProgramID := DataSet.FieldByName('ProjectOptionsPricingProgramID').AsInteger;
  FPlanID := DataSet.FieldByName('PlanID').AsInteger;
  FProjectID := DataSet.FieldByName('ProjectID').AsInteger;

  lblBaseAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', DataSet.FieldByName('BaseHouseAmount').AsCurrency);
  lblUpgradeAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', DataSet.FieldByName('UpgradeAmount').AsCurrency);
  lblTotalAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', DataSet.FieldByName('TotalContractAmount').AsCurrency);
  lblOCIPAmount.Caption := FormatCurr('$#,##0.00;($#,##0.00)', DataSet.FieldByName('OCIPAmount').AsCurrency);

  btnBillingSheet.Enabled := not(DataSet.FieldByName('AllSelectionsCompleteDate').IsNull);
end;

procedure TfrmOptionsSelectorDEF.qryOptionsAfterOpen(DataSet: TDataSet);
begin
  FRetailFactor :=
    1-((DataSet.FieldByName('MarkUp').AsFloat/100.00)/(1+(DataSet.FieldByName('MarkUp').AsFloat/100.00)));
end;

procedure TfrmOptionsSelectorDEF.qryVersionAfterOpen(DataSet: TDataSet);
begin
  FVersionStatus := DataSet.FieldByName('RevisionStatus').AsString;
end;

procedure TfrmOptionsSelectorDEF.QtyExit(Sender: TObject);
begin
  CalculateTotalAmount;
end;

procedure TfrmOptionsSelectorDEF.RemoveControls(aControl: TControl);
var
  i : integer;
  Item : TControl;
begin
  if AControl is TWinControl then

  for i := (TWinControl(aControl).ControlCount - 1) downto 0 do
  begin
    Item := TWinControl(aControl).controls[i];
    Item.Free;
  end;

  CategoryUpdated.Free;
end;

procedure TfrmOptionsSelectorDEF.ReOpen1Click(Sender: TObject);
var
  pnl: TAdvPanel;
  cur: TcxCurrencyEdit;
  cb: TcxComboBox;
  edt: TcxTextEdit;
  i, FMainCateroyID, FProjectOptionsID: integer;
  aPanelName: String;
begin
  FMainCateroyID := ((Sender as TMenuItem).GetParentMenu as TPopupMenu).PopupComponent.Tag;
  aPanelName :=  ((Sender as TMenuItem).GetParentMenu as TPopupMenu).PopupComponent.Name;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxCheckBox) then
    begin
      {$region 'Clear Selections'}
      FProjectOptionsID := TcxCheckBox(components[i]).Tag;
      if FProjectOptionsID = 0 then continue;
      if TcxCheckBox(components[i]).Parent.Name <> aPanelName then continue;

      TcxCheckBox(components[i]).Enabled := True;

      // Get Panel
      pnl := TAdvPanel(FindComponent(aPanelName));
      if (pnl <> nil) then FMainCateroyID := pnl.Tag;

      // Get Retail Price
      cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) and (cur.Parent.Name = aPanelName) then
      begin
        cur.Value := 0;
        cur.Enabled := True;
      end;

      // Get Qty
      cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) and (cur.Parent.Name = aPanelName) then
      begin
        cur.Value := 0;
        cur.Enabled := True;
      end;

      // Get Location
      cb := TcxComboBox(FindComponent('cbLocations'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) and (cb.Parent.Name = aPanelName) then
      begin
        cb.Text := '';
        cb.Enabled := True
      end;

      // Get Wood/Finish Choice 1
      cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) and (cb.Parent.Name = aPanelName) then
      begin
        cb.Text := '';
        cb.Enabled := True;
      end;

     // Get Wood/Finish Choice 2
      cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(FProjectOptionsID)));
      if (cb <> nil) and (cb.Parent.Name = aPanelName) then
      begin
        cb.Text := '';
        cb.Enabled := True;
      end;

      // Get Comments
      edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(FProjectOptionsID)));
      if (edt <> nil) and (edt.Parent.Name = aPanelName) then
      begin
        edt.Clear;
        edt.Enabled := True;
      end;
      {$endRegion}
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.RetailPriceExit(Sender: TObject);
var
  FUpdated: boolean;
begin
  if CategoryUpdated.TryGetValue(TcxTextEdit(Sender).Parent.Tag, FUpdated) = False then
  begin
    CategoryUpdated.Add(TcxTextEdit(Sender).Parent.Tag, FUpdated);
  end;
  CalculateTotalAmount;
end;

procedure TfrmOptionsSelectorDEF.SaveLotOptions(const aPanelName: String);
var
  i, FProjectOptionsID, FWoodTypeID : integer;
  FFinishID, FDoorStyleID, FStyleID, FSizeID, FCenterID, FHardwareFinishID: integer;
  FQty, FPrice: real;
  cur: TcxCurrencyEdit;
  cb: TcxComboBox;
  lb : TcxLabel;
  edt: TcxTextEdit;
  sPrice, sComments: String;
begin
  Memo1.Lines.Clear;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxCheckBox) then
    begin

      FProjectOptionsID := 0;
      FWoodTypeID := 0;
      FFinishID := 0;
      FDoorStyleID := 0;
      FStyleID := 0;
      FSizeID := 0;
      FCenterID := 0;
      FHardwareFinishID := 0;
      FQty := 0;
      FPrice := 0;
      sPrice := '';
      sComments := '';

      FProjectOptionsID := TcxCheckBox(components[i]).Tag;
      if FProjectOptionsID = 0 then continue;
      if TcxCheckBox(components[i]).Parent.Name <> aPanelName then continue;


      // Get Qty
      cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) and (cur.Parent.Name = aPanelName) then
      begin
        FQty := cur.Value;
      end;

      // Get Price
      cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(FProjectOptionsID)));
      if (cur <> nil) and (cur.Parent.Name = aPanelName) then
      begin
        FPrice := cur.Value * FRetailFactor;
      end
      else
      begin
        lb := TcxLabel(FindComponent('lblPrice'+IntToStr(FProjectOptionsID)));
        if (lb <> nil) and (lb.Parent.Name = aPanelName) then
        begin
          sPrice := StringReplace(lb.Caption,'$','',[]);
          sPrice := StringReplace(sPrice,',','',[]);
          FPrice := StrToFloatDef(sPrice,0);
        end;
      end;

      // Get ChoiceType
      lb := TcxLabel(FindComponent('lblChoiceType'+IntToStr(FProjectOptionsID)));
      if lb <> nil then
      begin
        if ContainsText(lb.Caption,'Wood / Finish') then
        begin
          // Get Wood/Finish Choice 1
          cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(FProjectOptionsID)));
          if (cb <> nil) and (cb.Parent.Name = aPanelName) then
          begin
            if qryFindWoodFinish.Locate('WoodFinish',cb.Text,[]) then
            begin
              FWoodTypeID := qryFindWoodFinish.FieldByName('WoodTypeID').AsInteger;
              FFinishID := qryFindWoodFinish.FieldByName('FinishID').AsInteger;
            end;
          end;

          // Get Wood/Finish Choice 2
          cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(FProjectOptionsID)));
          if (cb <> nil) and (cb.Parent.Name = aPanelName) then
          begin
            if qryFindDoorStyle.Locate('DoorStyle',cb.Text,[]) then
            begin
              FDoorStyleID := qryFindDoorStyle.FieldByName('DoorStyleID').AsInteger;
            end;
          end;
        end;
        if ContainsText(lb.Caption,'Hardware') then
        begin
          // Get Hardware Choice 1
          cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(FProjectOptionsID)));
          if (cb <> nil) and (cb.Parent.Name = aPanelName) then
          begin
            if qryFindStyleSizeCenter.Locate('ProjectOptionsID;StyleSizeCenter',VarArrayOf([FProjectOptionsID,cb.Text]),[]) then
            begin
              FStyleID := qryFindStyleSizeCenter.FieldByName('StyleID').AsInteger;
              FSizeID := qryFindStyleSizeCenter.FieldByName('SizeID').AsInteger;
              FCenterID := qryFindStyleSizeCenter.FieldByName('CenterID').AsInteger;
            end;
          end;

          // Get Hardware Choice 2
          cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(FProjectOptionsID)));
          if (cb <> nil) and (cb.Parent.Name = aPanelName) then
          begin
            if qryFindHardwareFinish.Locate('HardwareFinish',cb.Text,[]) then
            begin
              FHardwareFinishID := qryFindHardwareFinish.FieldByName('FinishID').AsInteger;
            end;
          end;
        end;
      end;

      // Get Comments
      edt := TcxTExtEdit(FindComponent('edtComments'+IntToStr(FProjectOptionsID)));
      if (edt <> nil) and (edt.Parent.Name = aPanelName) then
      begin
        sComments := edt.Text;
      end;

      updLotOptions.ParamByName('Selected').AsBoolean := TcxCheckBox(components[i]).Checked;
      updLotOptions.ParamByName('JobID').AsInteger := FJobID;
      updLotOptions.ParamByName('ProjectOptionsPricingProgramID').AsInteger := FProjectOptionsPricingProgramID;
      updLotOptions.ParamByName('PlanID').AsInteger := FPlanID;
      updLotOptions.ParamByName('VersionID').AsInteger := FVersionID;
      updLotOptions.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
      updLotOptions.ParamByName('Qty').AsFloat := FQty;
      updLotOptions.ParamByName('Price').AsFloat := FPrice;
      updLotOptions.ParamByName('WoodTypeID').AsInteger := FWoodTypeID;
      updLotOptions.ParamByName('FinishID').AsInteger := FFinishID;
      updLotOptions.ParamByName('DoorStyleID').AsInteger := FDoorStyleID;
      updLotOptions.ParamByName('StyleID').AsInteger := FStyleID;
      updLotOptions.ParamByName('SizeID').AsInteger := FSizeID;
      updLotOptions.ParamByName('CenterID').AsInteger := FCenterID;
      updLotOptions.ParamByName('HardwareFinishID').AsInteger := FHardwareFinishID;
      updLotOptions.ParamByName('Comments').AsString := sComments;
      updLotOptions.Execute();
    end;
  end;
end;

procedure TfrmOptionsSelectorDEF.SetUpLinkedOptions(const aSelected: boolean;
  const aMainOptionID: integer);
var
  ck: TcxCheckBox;
  lb: TcxLabel;
  cur: TcxCurrencyEdit;
  cb: TcxComboBox;
  edt: TcxTextEdit;
begin
  qryAffected.Filtered := False;
  qryAffected.Filter := 'MainProjectOptionID = '+ IntToStr(aMainOptionID);
  qryAffected.Filtered := True;
  qryAffected.First;
  while not qryAffected.eof do
  begin
    ck := TcxCheckBox(FindComponent('ckSelected'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (ck <> nil) then
    begin
      ck.OnClick := nil;
      if not(aSelected) then ck.Checked := False;
      ck.Enabled := aSelected;
      ck.OnClick := SelectedOnClick;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtRetailPrice'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (cur <> nil) then
    begin
      if not(aSelected) then cur.Value := 0;
      cur.Enabled := aSelected;
    end;

    cur := TcxCurrencyEdit(FindComponent('edtQty'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (cur <> nil) then
    begin
      if not(aSelected) then cur.Value := 0;
      cur.Enabled := aSelected;
    end;

    cb := TcxComboBox(FindComponent('cbChoice1'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (cb <> nil) then
    begin
      if not(aSelected) then cb.Text := '';
      cb.Enabled := aSelected;
    end;

    cb := TcxComboBox(FindComponent('cbChoice2'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (cb <> nil) then
    begin
      if not(aSelected) then cb.Text := '';
      cb.Enabled := aSelected;
    end;

    edt := TcxTextEdit(FindComponent('edtComments'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (edt <> nil) then
    begin
      if not(aSelected) then edt.Text := '';
      edt.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblOptionCode'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblProjectRoom'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblSubCategory'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblDescription'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblPrice'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;

    lb := TcxLabel(FindComponent('lblRetailPrice'+IntToStr(qryAffected.FieldByName('AffectedProjectOptionID').AsInteger)));
    if (lb <> nil) then
    begin
      lb.Enabled := aSelected;
    end;
    qryAffected.Next;
  end;
end;


function TfrmOptionsSelectorDEF.ShowOCIP(const aProjectID: integer): boolean;
begin
  Result := False;
  qryShowOCIP.Close;
  qryShowOCIP.ParamByName('ProjectID').AsInteger := aProjectID;
  qryShowOCIP.Open();
  if qryShowOCIP.RecordCount = 1 then
    Result := qryShowOCIP.FieldByName('OCIPRequired').AsBoolean;
  qryShowOCIP.Close;
end;

procedure TfrmOptionsSelectorDEF.StatusButtons(const aJobID: integer);
var
  bHasActive, bHasSubmitted, bHasCustomerAppr, bHasBuilderAppr, bHasCancelled: boolean;
  bIsActive, bIsSubmitted, bIsCustomerAppr, bIsBuilderAppr, bIsCancelled: boolean;
begin
  bHasActive := False;
  bHasSubmitted := False;
  bHasCustomerAppr := False;
  bHasBuilderAppr := False;
  bHasCancelled := False;
  bIsActive := False;
  bIsSubmitted := False;
  bIsCustomerAppr := False;
  bIsBuilderAppr := False;
  bIsCancelled := False;

  qryRevisionStatus.Close;
  qryRevisionStatus.ParamByName('JobID').AsInteger := aJobID;
  qryRevisionStatus.Open();
  if qryRevisionStatus.RecordCount = 1 then
  begin
    bHasActive := qryRevisionStatus.FieldByName('ActiveCount').AsInteger > 0;
    bHasSubmitted := qryRevisionStatus.FieldByName('SubmittedCount').AsInteger > 0;
    bHasCustomerAppr := qryRevisionStatus.FieldByName('CustomerApprovedCount').AsInteger > 0;
    bHasBuilderAppr := qryRevisionStatus.FieldByName('BuilderApprovedCount').AsInteger > 0;
    bHasCancelled := qryRevisionStatus.FieldByName('CancelledCount').AsInteger > 0;
  end;
  qryRevisionStatus.Close;

  if ContainsText(FVersionStatus,'Active') then bIsActive := True
  else
  if ContainsText(FVersionStatus,'Submitted') then bIsSubmitted := True
  else
  if ContainsText(FVersionStatus,'Customer Approved') then bIsCustomerAppr := True
  else
  if ContainsText(FVersionStatus,'Builder Approved') then bIsBuilderAppr := True
  else
  if ContainsText(FVersionStatus,'Cancelled') then bIsCancelled := True;

  if bIsActive then
  begin
    btnCopy.Enabled := not(bHasActive) and (bHasSubmitted) and (not(bHasCustomerAppr) and not(bHasBuilderAppr));
    btnSubmit.Enabled := not(bHasBuilderAppr);// and not(bHasCancelled);
    btnCustomerAppr.Enabled := False;
    btnBuilderAppr.Enabled := False;
    btnCancel.Enabled := True;
  end
  else
  if bIsSubmitted then
  begin
    btnCopy.Enabled := not(bHasActive) and (not(bHasCustomerAppr) and not(bHasBuilderAppr));
    btnSubmit.Enabled := False;
    btnCustomerAppr.Enabled := not(bHasBuilderAppr);// and not(bHasCancelled);
    btnBuilderAppr.Enabled := False;
    btnCancel.Enabled := False;
  end
  else
  if bIsCustomerAppr then
  begin
    btnCopy.Enabled := False;
    btnSubmit.Enabled := False;
    btnCustomerAppr.Enabled := False;
    btnBuilderAppr.Enabled := not(bHasBuilderAppr);
    btnCancel.Enabled := True;
  end
  else
  if bIsBuilderAppr then
  begin
    btnCopy.Enabled := False;
    btnSubmit.Enabled := False;
    btnCustomerAppr.Enabled := False;
    btnBuilderAppr.Enabled := False;
    btnCancel.Enabled := False;
  end
  else
  if bIsCancelled then
  begin
    btnCopy.Enabled := not(bHasActive) and not(bHasCustomerAppr) and not(bHasBuilderAppr);
    btnSubmit.Enabled := False;
    btnCustomerAppr.Enabled := False;
    btnBuilderAppr.Enabled := False;
    btnCancel.Enabled := False;
  end;
end;

end.
