unit ufrmViewOptionsSelector;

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
  Vcl.DBGrids, Vcl.ComCtrls, AdvProgr, System.UITypes;

type
  TfrmViewOptionsSelector = class(TForm)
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
    pnlMain: TPanel;
    qryOptions: TFDQuery;
    Panel1: TPanel;
    Image1: TImage;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxDBLabel4: TcxDBLabel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    lbTemplatePrice: TcxLabel;
    lblTemplateOptionCode: TcxLabel;
    lblTemplateDescription: TcxLabel;
    lblTemplatePrice: TcxLabel;
    cxLabel4: TcxLabel;
    cxDBLabel5: TcxDBLabel;
    lblTemplateSubCategory: TcxLabel;
    lbTemplateSubCategory: TcxLabel;
    Panel2: TPanel;
    lblTemplateQty: TcxLabel;
    lblTemplateLocation: TcxLabel;
    lblTemplateChoice1: TcxLabel;
    lblTemplateChoice2: TcxLabel;
    btnClose: TcxButton;
    lblBaseAmount: TcxLabel;
    lblUpgradeAmount: TcxLabel;
    lblTotalAmount: TcxLabel;
    lblTemplateRetailPrice: TcxLabel;
    lbTemplateRetailPrice: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure AdvScrollBox1MouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnCloseClick(Sender: TObject);
  private
    FJobID: integer;
    FPlanID: integer;
    FMainPanelHeight: integer;
    FUserID: String;
    FShowButtons: boolean;
    FVersionID: integer;
    FRetailVersion: boolean;
    procedure CreatePanel(const aMainCategory: String; aMainCategoryID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property VersionID: integer read FVersionID write FVersionID;
    property UserID: String read FUserID write FUserID;
    property RetailVersion: boolean read FRetailVersion write FRetailVersion;
    property ShowButtons: boolean read FShowButtons write FShowButtons;
  end;

var
  frmViewOptionsSelector: TfrmViewOptionsSelector;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmViewOptionsSelector.AdvScrollBox1MouseWheel(Sender: TObject;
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

procedure TfrmViewOptionsSelector.CreatePanel(const aMainCategory: String;
  aMainCategoryID: integer);
var
  aPanel: TAdvPanel;
  aLabel, lbl: TcxLabel;
  iTop, iLastTop, iLastHeight: integer;
begin
  {$region 'Main Category Panels}
  aPanel := TAdvPanel.Create(Self);
  aPanel.Parent := pnlMain;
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
  aPanel.BorderStyle := pnlTemplate.BorderStyle;
  {$endregion}

  {$region 'Labels'}
  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  if not(FRetailVersion) then
    alabel.Caption := 'Option Code'
  else
    alabel.Caption := 'Location';
  aLabel.Top := lbTemplateOptionCode.Top;
  aLabel.Left := lbTemplateOptionCode.Left;
  aLabel.Properties.Alignment.Horz := taCenter;
  alabel.Style.Font := lbTemplateOptionCode.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateDescription.Caption;
  aLabel.Top := lbTemplateDescription.Top;
  aLabel.Left := lbTemplateDescription.Left;
  aLabel.Properties.Alignment.Horz := taLeftJustify;
  alabel.Style.Font := lbTemplateDescription.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  alabel.Caption := lbTemplateSubCategory.Caption;
  aLabel.Top := lbTemplateSubCategory.Top;
  aLabel.Left := lbTemplateSubCategory.Left;
  aLabel.Properties.Alignment.Horz := taCenter;
  alabel.Style.Font := lbTemplateSubCategory.Style.Font;

  aLabel := TcxLabel.Create(Self);
  aLabel.Parent := aPanel;
  if not(FRetailVersion) then
    alabel.Caption := 'Business Price'
  else
    alabel.Caption := 'Retail Price';  aLabel.Top := lbTemplatePrice.Top;
  aLabel.Left := lbTemplatePrice.Left;
  aLabel.Properties.Alignment.Horz := taRightJustify;
  alabel.Style.Font := lbTemplatePrice.Style.Font;

  {$endregion}

  iTop := lblTemplateOptionCode.Top;
  qryOptions.Filter := 'MainCategoryID = '+IntToStr(aMainCategoryID);
  qryOptions.Filtered := True;
  qryOptions.First;
  while not qryOptions.eof do
  begin

    {$region 'Has Qty and Has Location Labels}
    if (qryOptions.FieldByName('HasQty').AsBoolean) then
    begin
      aLabel := TcxLabel.Create(Self);
      aLabel.Parent := aPanel;
      alabel.Caption := lbTemplateQty.Caption;
      aLabel.Top := lbTemplateQty.Top;
      aLabel.Left := lbTemplateQty.Left;
      aLabel.Properties.Alignment.Horz := taRightJustify;
      alabel.Style.Font := lbTemplateQty.Style.Font;
    end;

    if (qryOptions.FieldByName('HasLocation').AsBoolean) then
    begin
      aLabel := TcxLabel.Create(Self);
      aLabel.Parent := aPanel;
      alabel.Caption := lbTemplateLocation.Caption;
      aLabel.Top := lbTemplateLocation.Top;
      aLabel.Left := lbTemplateLocation.Left;
      aLabel.Properties.Alignment.Horz := taCenter;
      alabel.Style.Font := lbTemplateLocation.Style.Font;
    end;
    {$endregion}

    {$region 'Has Choices Labels'}
    if (qryOptions.FieldByName('HasChoices').AsBoolean) then
    begin
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Wood / Finish') then
      begin
        aLabel := TcxLabel.Create(Self);
        aLabel.Parent := aPanel;
        alabel.Caption := 'Wood / Finish';
        aLabel.Top := lbTemplateChoice1.Top;
        aLabel.Left := lbTemplateChoice1.Left;
        aLabel.Properties.Alignment.Horz := taCenter;
        alabel.Style.Font := lbTemplateChoice1.Style.Font;

        aLabel := TcxLabel.Create(Self);
        aLabel.Parent := aPanel;
        alabel.Caption := 'Door Style';
        aLabel.Top := lbTemplateChoice2.Top;
        aLabel.Left := lbTemplateChoice2.Left;
        aLabel.Properties.Alignment.Horz := taCenter;
        alabel.Style.Font := lbTemplateChoice2.Style.Font;
      end;
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Hardware') then
      begin
        aLabel := TcxLabel.Create(Self);
        aLabel.Parent := aPanel;
        alabel.Caption := 'Stye && Size';
        aLabel.Top := lbTemplateChoice1.Top;
        aLabel.Left := lbTemplateChoice1.Left;
        aLabel.Properties.Alignment.Horz := taCenter;
        alabel.Style.Font := lbTemplateChoice1.Style.Font;

        aLabel := TcxLabel.Create(Self);
        aLabel.Parent := aPanel;
        alabel.Caption := 'Finish';
        aLabel.Top := lbTemplateChoice2.Top;
        aLabel.Left := lbTemplateChoice2.Left;
        aLabel.Properties.Alignment.Horz := taCenter;
        alabel.Style.Font := lbTemplateChoice2.Style.Font;
      end;
    end;
    {$endregion}

    {$region 'Option Code'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
//    lbl.Name := 'lblOptionCode'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Name := 'lblOptionCode'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateOptionCode.Left;
    lbl.Top := lblTemplateOptionCode.Top;
    lbl.Width := lblTemplateOptionCode.Width;
    lbl.AutoSize:= lblTemplateOptionCode.AutoSize;
    lbl.Properties.Alignment.Horz := taCenter;
    lbl.Caption := qryOptions.FieldByName('OptionCode').AsString;
//    lbl.Tag := qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Tag := qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
    lbl.Visible := not(FRetailVersion);
//    lbl.ShowHint := True;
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
    lbl.Caption := qryOptions.FieldByName('ProjectRoom').AsString;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
    lbl.Enabled := False;
    lbl.StyleDisabled.TextColor := clWindowText;
    lbl.Visible := FRetailVersion;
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
    lbl.Hint :=  IntToStr(lbl.Height);
//    lbl.ShowHint := True;
    iLastHeight := lbl.Height;
    iLastTop := lbl.Top;

//    lbl.ShowHint := True;
    {$endregion}

    {$region 'Sub Category'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblSubCategory'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplateSubCategory.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplateSubCategory.Width;
    lbl.Caption := qryOptions.FieldByName('SubCategory').AsString;
    lbl.Properties.Alignment.Horz := taRightJustify;
    lbl.AutoSize:= lblTemplateSubCategory.AutoSize;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Hint := lbl.Name;
//    lbl.ShowHint := True;
    {$endregion}

    {$region 'Price'}
    lbl := TcxLabel.Create(Self);
    lbl.Parent := aPanel;
    lbl.Name := 'lblPrice'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
    lbl.Left := lblTemplatePrice.Left;
    lbl.Top := iTop;
    lbl.Width := lblTemplatePrice.Width;
    lbl.Caption := qryOptions.FieldByName('Price').AsString;
    lbl.Anchors := lblTemplatePrice.Anchors;
    lbl.AutoSize := lblTemplatePrice.AutoSize;
    lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
    lbl.Properties.Alignment.Horz := taRightJustify;
    lbl.Hint := lbl.Name;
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
    lbl.StyleDisabled.TextColor := clWindowText;
    lbl.Visible := FRetailVersion;
//    lbl.ShowHint := True;
   {$endregion}

    {$region 'Qty'}
    if qryOptions.FieldByName('HasQty').AsBoolean then
    begin
      lbl := TcxLabel.Create(Self);
      lbl.Parent := aPanel;
      lbl.Name := 'lblQty'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
      lbl.Left := lblTemplateQty.Left;
      lbl.Top := iTop;
      lbl.Width := lblTemplateQty.Width;
      lbl.Caption := qryOptions.FieldByName('Qty').AsString;
      lbl.Properties.Alignment.Horz := taRightJustify;
      lbl.AutoSize:= lblTemplateQty.AutoSize;
      lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
      lbl.Hint := lbl.Name;
//      lbl.ShowHint := True;
    end;
    {$endregion}

    {$region 'Choice 1'}
    if (qryOptions.FieldByName('HasChoices').AsBoolean) then
    begin
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Wood / Finish') then
      begin
        lbl := TcxLabel.Create(Self);
        lbl.Parent := aPanel;
        lbl.Name := 'lblChoice1'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        lbl.Caption := qryOptions.FieldByName('WoodFinish').AsString;
        lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        lbl.Left := lblTemplateChoice1.Left;
        lbl.Top := iTop;
        lbl.Width := lblTemplateChoice1.Width;
        lbl.Properties.Alignment.Horz := taCenter;
        lbl.Hint := lbl.Name;
        lbl.ShowHint := True;
      end
      else
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Hardware') then
      begin
        lbl := TcxLabel.Create(Self);
        lbl.Parent := aPanel;
        lbl.Name := 'lblChoice1'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        lbl.Caption := qryOptions.FieldByName('StyleSizeCenter').AsString;
        lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        lbl.Left := lblTemplateChoice1.Left;
        lbl.Top := iTop;
        lbl.Width := lblTemplateChoice1.Width;
        lbl.Properties.Alignment.Horz := taCenter;
        lbl.Hint := lbl.Name;
//        lbl.ShowHint := True;
      end;
    end;
     
    {$endregion}

    {$region 'Choice 2'}
    if (qryOptions.FieldByName('HasChoices').AsBoolean) then
    begin
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Wood / Finish') then
      begin
        lbl := TcxLabel.Create(Self);
        lbl.Parent := aPanel;
        lbl.Name := 'lblChoice2'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        lbl.Caption := qryOptions.FieldByName('DoorStyle').AsString;
        lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        lbl.Left := lblTemplateChoice2.Left;
        lbl.Top := iTop;
        lbl.Width := lblTemplateChoice2.Width;
        lbl.Properties.Alignment.Horz := taCenter;
        lbl.Hint := lbl.Name;
//        lbl.ShowHint := True;
      end
      else
      if ContainsText(qryOptions.FieldByName('ChoiceType').AsString, 'Hardware') then
      begin
        lbl := TcxLabel.Create(Self);
        lbl.Parent := aPanel;
        lbl.Name := 'cbChoice2'+ qryOptions.FieldByName('ProjectOptionsID').AsString;
        lbl.Caption := qryOptions.FieldByName('HardwareFinish').AsString;
        lbl.Tag :=  qryOptions.FieldByName('ProjectOptionsID').AsInteger;
        lbl.Left := lblTemplateChoice2.Left;
        lbl.Top := iTop;
        lbl.Width := lblTemplateChoice2.Width;
        lbl.Properties.Alignment.Horz := taCenter;
        lbl.Hint := lbl.Name;
//        lbl.ShowHint := True;
      end;
    end;
    {$endregion}

    iTop := iLastTop + iLastHeight + 6;
    qryOptions.Next;
  end;

  aPanel.Height := iTop + 20;
  FMainPanelHeight := FMainPanelHeight + aPanel.Height;
  aPanel.Collaps := False;
end;

procedure TfrmViewOptionsSelector.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmViewOptionsSelector.FormShow(Sender: TObject);
begin
  FMainPanelHeight := 0;

  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;

  btnClose.Visible := FShowButtons;

  qryJobInfo.Close;
  qryJobinfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobinfo.ParamByName('VersionID').AsInteger := FVersionID;
  qryJobInfo.Open();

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

  qryMainCategories.First;
  while not qryMainCategories.eof do
  begin
    CreatePanel
      (qryMainCategories.FieldByName('MainCategory').AsString,
        qryMainCategories.FieldByName('MainCategoryID').AsInteger);
    qryMainCategories.Next;
  end;
  pnlMain.Height := FMainPanelHeight + 15;
end;

procedure TfrmViewOptionsSelector.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FPlanID := DataSet.FieldByName('PlanID').AsInteger;
  lblBaseAmount.Caption := FormatCurr('$#,###,##0', DataSet.FieldByName('BaseHouseAmount').AsCurrency);
  lblUpgradeAmount.Caption := FormatCurr('$#,###,##0', DataSet.FieldByName('UpgradeAmount').AsCurrency);
  lblTotalAmount.Caption := FormatCurr('$#,###,##0', DataSet.FieldByName('TotalContractAmount').AsCurrency);
end;

end.
