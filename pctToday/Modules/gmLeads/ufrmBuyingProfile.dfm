inherited frmBuyingProfile: TfrmBuyingProfile
  Left = 2052
  Top = 35
  Caption = 'Customer Buying Profile'
  ClientHeight = 899
  ClientWidth = 710
  ExplicitWidth = 728
  ExplicitHeight = 940
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 877
    Width = 710
    Height = 22
    ExplicitTop = 877
    ExplicitWidth = 710
    ExplicitHeight = 22
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 710
    Height = 43
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 1
    Transparent = False
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 19
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 41
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 18
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 82
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 36
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 126
      Top = 0
      Caption = 'btnPrint'
      ImageIndex = 3
      OnClick = btnPrintClick
    end
    object btnPreview: TToolButton
      Left = 167
      Top = 0
      Caption = 'btnPreview'
      ImageIndex = 4
      OnClick = btnPreviewClick
    end
    object btnConfigureReport: TToolButton
      Left = 208
      Top = 0
      Caption = 'btnConfigureReport'
      ImageIndex = 6
      OnClick = btnConfigureReportClick
    end
    object btnPageSetup: TToolButton
      Left = 249
      Top = 0
      Caption = 'btnPageSetup'
      ImageIndex = 5
      OnClick = btnPageSetupClick
    end
    object ToolButton9: TToolButton
      Left = 290
      Top = 0
      Width = 36
      Caption = 'ToolButton9'
      ImageIndex = 5
      Style = tbsSeparator
    end
  end
  object gbReport: TcxGroupBox [2]
    Left = 0
    Top = 43
    Align = alClient
    ParentBackground = False
    ParentColor = False
    Style.Color = clBtnFace
    TabOrder = 2
    Height = 834
    Width = 710
    object gbCabinetDesign: TJvgGroupBox
      Left = 2
      Top = 18
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Cabinet Design'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 0
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memCabinetDesign: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Cabinet_Design'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbCabinetMaterial: TJvgGroupBox
      Left = 2
      Top = 108
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Cabinet Material'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 1
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memCabinetMaterial: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Cabinet_Material'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbCabinetUpgrades: TJvgGroupBox
      Left = 2
      Top = 198
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Cabinet Upgrades'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 2
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 84
      object memCabinetUpgrades: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Cabinet_Upgrades'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbCabinetFinish: TJvgGroupBox
      Left = 2
      Top = 288
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Cabinet Finish'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 3
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memCabinetFinish: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Cabinet_Finish'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbServices: TJvgGroupBox
      Left = 2
      Top = 378
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Services'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 4
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memServices: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Services'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbPricingDisclosures: TJvgGroupBox
      Left = 2
      Top = 468
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Pricing'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 5
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memPricing: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Pricing'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object JvgGroupBox1: TJvgGroupBox
      Left = 2
      Top = 558
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Disclosures  '
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 6
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memDisclosures: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Disclosures'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbPrecautions: TJvgGroupBox
      Left = 2
      Top = 738
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Precautions'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 7
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memPrecautions: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Precautions'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
    object gbFavorsGiveaways: TJvgGroupBox
      Left = 2
      Top = 648
      Width = 706
      Height = 90
      Align = alTop
      Caption = 'Favors/Giveaways'
      Color = clActiveBorder
      ParentColor = False
      TabOrder = 8
      Border.Inner = bvSpace
      Border.Outer = bvNone
      Border.Bold = False
      CaptionBorder.Inner = bvSpace
      CaptionBorder.Outer = bvNone
      CaptionBorder.Bold = False
      CaptionGradient.Active = False
      CaptionGradient.Orientation = fgdHorizontal
      CaptionShift.X = 8
      CaptionShift.Y = 0
      Colors.Text = clHighlightText
      Colors.TextActive = clHighlightText
      Colors.Caption = clBtnShadow
      Colors.CaptionActive = clBtnShadow
      Colors.Client = clBtnFace
      Colors.ClientActive = clBtnFace
      Gradient.FromColor = clBlack
      Gradient.ToColor = clGray
      Gradient.Active = False
      Gradient.Orientation = fgdHorizontal
      Options = [fgoCanCollapse, fgoFilledCaption, fgoFluentlyCollapse, fgoFluentlyExpand, fgoHideChildrenWhenCollapsed, fgoSaveChildFocus]
      FullHeight = 0
      object memFavorsGiveaways: TcxDBRichEdit
        Left = 2
        Top = 16
        Align = alClient
        DataBinding.DataField = 'Favors_Giveaways'
        DataBinding.DataSource = dmLeads.dsBuyingProfile
        StyleFocused.Color = clInfoBk
        TabOrder = 0
        Height = 72
        Width = 702
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 448
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 520
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Buying Profile'
    Version = 0
    Left = 572
    Top = 5
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44475.449974710650000000
      ReportTitle.Text = 'Buying Profile for'
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        7063745365637572655374617475734261720D0A546F6F6C426172310D0A546F
        6F6C427574746F6E310D0A546F6F6C427574746F6E340D0A62746E5072696E74
        0D0A62746E507265766965770D0A62746E436F6E6669677572655265706F7274
        0D0A62746E5061676553657475700D0A546F6F6C427574746F6E390D0A62746E
        506F73740D0A62746E43616E63656C0D0A}
      AggregatedReportLinks = {}
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 656
    Top = 10
    PixelsPerInch = 96
    object styEdit: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styNormal: TcxStyle
      AssignedValues = [svColor]
      Color = clWhite
    end
  end
end
