inherited frmAssignContact: TfrmAssignContact
  Left = 2222
  Top = 337
  Caption = 'Contact Management for Production Sales'
  ClientHeight = 466
  ClientWidth = 866
  ExplicitWidth = 880
  ExplicitHeight = 506
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 447
    Width = 866
    ExplicitTop = 446
    ExplicitWidth = 862
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 866
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 862
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnAllContacts: TToolButton
      Left = 94
      Top = 0
      Hint = 'View All Contacts'
      Caption = 'View All Contacts'
      ImageIndex = 20
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAllContactsClick
    end
    object ToolButton3: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object pnlContacts: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 866
    Height = 408
    Align = alTop
    Buttons = []
    Caption = 'Assign Contacts:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 862
    object Label8: TLabel
      Left = 34
      Top = 37
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
      Color = clActiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 250
      Top = 37
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project'
      Color = clActiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 92
      Top = 71
      Width = 95
      Height = 13
      Alignment = taRightJustify
      Caption = 'Currently Assigned:'
      Color = clActiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 468
      Top = 37
      Width = 93
      Height = 13
      Alignment = taRightJustify
      Caption = 'Available Contacts:'
      Color = clActiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object cbContractor: TcxComboBox
      Left = 92
      Top = 34
      ParentFont = False
      Properties.DropDownRows = 10
      Properties.OnCloseUp = cbContractorPropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.Kind = lfFlat
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfFlat
      StyleFocused.LookAndFeel.Kind = lfFlat
      StyleHot.Color = clSkyBlue
      StyleHot.LookAndFeel.Kind = lfFlat
      TabOrder = 0
      OnEnter = cbContractorEnter
      Width = 140
    end
    object cbOwner: TcxComboBox
      Left = 290
      Top = 34
      ParentFont = False
      Properties.DropDownRows = 10
      Properties.OnCloseUp = cbOwnerPropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.Kind = lfFlat
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfFlat
      StyleFocused.LookAndFeel.Kind = lfFlat
      StyleHot.Color = clSkyBlue
      StyleHot.LookAndFeel.Kind = lfFlat
      TabOrder = 1
      OnEnter = cbOwnerEnter
      Width = 140
    end
    object cxGrid1: TcxGrid
      Left = 92
      Top = 87
      Width = 338
      Height = 292
      TabOrder = 2
      LookAndFeel.Kind = lfFlat
      LookAndFeel.SkinName = ''
      object gvAssigned: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvAssignedEditing
        OnEditValueChanged = gvAssignedEditValueChanged
        DataController.DataSource = dmProdSchedule.dsAssigned
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object gvAssignedID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvAssignedContact: TcxGridDBColumn
          Caption = 'Name'
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 145
        end
        object gvAssignedTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 125
        end
        object gvAssignedAssignPD: TcxGridDBColumn
          DataBinding.FieldName = 'Remove'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Width = 50
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvAssigned
      end
    end
    object cxGrid2: TcxGrid
      Left = 466
      Top = 54
      Width = 372
      Height = 325
      TabOrder = 3
      LookAndFeel.Kind = lfFlat
      LookAndFeel.SkinName = ''
      object gvAvailable: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvAvailableEditing
        OnEditValueChanged = gvAvailableEditValueChanged
        DataController.DataSource = dmProdSchedule.dsAvailable
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.Header = dmProdSchedule.cxStyle4
        object gvAvailableID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvAvailableName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvAvailableTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvAvailableAssign: TcxGridDBColumn
          Caption = 'Assign'
          DataBinding.FieldName = 'AssignPD'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvAvailable
      end
    end
  end
  object pnlAllContacts: TJvCaptionPanel [3]
    Left = 532
    Top = 407
    Width = 845
    Height = 520
    Align = alCustom
    Buttons = []
    Caption = 'Assigned Contacts for <contractor>'
    CaptionColor = clMaroon
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = False
    Resizable = False
    TabOrder = 3
    object cxGrid3: TcxGrid
      Left = 1
      Top = 65
      Width = 837
      Height = 448
      Align = alClient
      TabOrder = 0
      LookAndFeel.Kind = lfFlat
      LookAndFeel.SkinName = ''
      object gvAllContacts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmProdSchedule.dsAllContacts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object gvAllContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvAllContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 125
        end
        object gvAllContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 125
        end
        object gvAllContactsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 100
        end
        object gvAllContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 100
        end
        object gvAllContactsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 100
        end
        object gvAllContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 250
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvAllContacts
      end
    end
    object ToolBar2: TToolBar
      Left = 1
      Top = 26
      Width = 837
      Height = 39
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar2'
      Images = dmProdSchedule.imgList
      TabOrder = 1
      object PCTPrint1: TPCTPrint
        Left = 0
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnClosePanel: TToolButton
        Left = 39
        Top = 0
        Caption = 'btnClosePanel'
        ImageIndex = 12
        OnClick = btnClosePanelClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 520
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 552
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 488
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 440
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid3
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45187.652778148150000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
