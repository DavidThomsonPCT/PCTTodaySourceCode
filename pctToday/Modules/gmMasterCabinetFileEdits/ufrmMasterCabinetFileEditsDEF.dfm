object frmMasterCabinetFileEditsDEF: TfrmMasterCabinetFileEditsDEF
  Left = 2104
  Top = 53
  Caption = 'Master File Edit DEF'
  ClientHeight = 863
  ClientWidth = 848
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 848
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMasterCabinetFileEdits.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnCancelEdit: TcxButton
      Left = 723
      Top = 10
      Width = 105
      Height = 25
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelEditClick
    end
  end
  object pnlMasterCabinetFileEdits: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 848
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'General Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 46
      Top = 24
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 82
    end
    object edtBuilder: TcxDBTextEdit
      Left = 88
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object cxLabel2: TcxLabel
      Left = 14
      Top = 51
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 82
    end
    object edtProjectName: TcxDBTextEdit
      Left = 88
      Top = 50
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object cxLabel3: TcxLabel
      Left = 338
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 370
    end
    object edtJobNum: TcxDBTextEdit
      Left = 376
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 97
    end
    object cxLabel4: TcxLabel
      Left = 340
      Top = 51
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 370
    end
    object edtLotNumber: TcxDBTextEdit
      Left = 376
      Top = 50
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 97
    end
    object cxLabel5: TcxLabel
      Left = 535
      Top = 24
      Caption = 'Submitted By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 602
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 608
      Top = 23
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 113
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 608
      Top = 50
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 113
    end
    object cxLabel6: TcxLabel
      Left = 524
      Top = 51
      Caption = 'Submitted Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 602
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 848
    Height = 200
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Master File Edits'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel7: TcxLabel
      Left = 9
      Top = 24
      Caption = 'Master File Ver.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 88
    end
    object edtVersion: TcxDBTextEdit
      Left = 94
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsMasterFile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 82
    end
    object cxLabel8: TcxLabel
      Left = 239
      Top = 24
      Caption = 'Link to Master File'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 329
    end
    object edtMasterFileLink: TcxDBHyperLinkEdit
      Left = 335
      Top = 23
      DataBinding.DataField = 'MasterFileLink'
      DataBinding.DataSource = dsMasterFile
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 410
    end
    object cxLabel9: TcxLabel
      Left = 169
      Top = 54
      Caption = 'Update Category:'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 260
    end
    object ckWalls: TcxDBCheckBox
      Left = 267
      Top = 55
      Caption = 'Walls'
      DataBinding.DataField = 'Walls'
      DataBinding.DataSource = dsEdit
      Properties.Alignment = taLeftJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 5
    end
    object ckCabinets: TcxDBCheckBox
      Left = 363
      Top = 55
      Caption = 'Cabinets'
      DataBinding.DataField = 'Cabinets'
      DataBinding.DataSource = dsEdit
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 6
    end
    object ckDrawingNotes: TcxDBCheckBox
      Left = 467
      Top = 55
      Caption = 'Drawing Notes'
      DataBinding.DataField = 'DrawingNotes'
      DataBinding.DataSource = dsEdit
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 7
    end
    object cxLabel10: TcxLabel
      Left = 31
      Top = 80
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 88
    end
    object mDescription: TcxDBMemo
      Left = 94
      Top = 79
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsEdit
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 82
      Width = 651
    end
    object cxLabel16: TcxLabel
      Left = 39
      Top = 168
      Caption = 'Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 88
    end
    object cbCategoryID: TcxDBLookupComboBox
      Left = 94
      Top = 167
      DataBinding.DataField = 'CategoryID'
      DataBinding.DataSource = dsEdit
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCategories
      TabOrder = 11
      Width = 200
    end
    object cxLabel18: TcxLabel
      Left = 501
      Top = 168
      Caption = 'Priority'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 539
    end
    object cbPriority: TcxDBComboBox
      Left = 545
      Top = 167
      DataBinding.DataField = 'Priority'
      DataBinding.DataSource = dsEdit
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1- High'
        '2 - Medium'
        '3 - Low')
      TabOrder = 13
      Width = 200
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 657
    Width = 848
    Height = 144
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Completed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object cxLabel12: TcxLabel
      Left = 42
      Top = 24
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 69
    end
    object edtCompletedDate: TcxDBDateEdit
      Left = 75
      Top = 23
      DataBinding.DataField = 'CompletedDate'
      DataBinding.DataSource = dsEdit
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.OnChange = edtCompletedDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 113
    end
    object cxLabel13: TcxLabel
      Left = 246
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 262
    end
    object edtCompletedBy: TcxDBTextEdit
      Left = 268
      Top = 23
      DataBinding.DataField = 'CompletedBy'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 95
    end
    object mCompletedComments: TcxDBMemo
      Left = 75
      Top = 50
      DataBinding.DataField = 'CompletedComments'
      DataBinding.DataSource = dsEdit
      Properties.ScrollBars = ssVertical
      TabOrder = 4
      Height = 87
      Width = 702
    end
    object cxLabel14: TcxLabel
      Left = 15
      Top = 51
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 69
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 329
    Width = 848
    Height = 328
    Align = alTop
    TabOrder = 4
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 353
      Height = 326
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Plans Affected'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel11: TcxLabel
        Left = 41
        Top = 21
        Caption = 'Layout:'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 82
      end
      object ckStandard: TcxDBCheckBox
        Left = 111
        Top = 22
        Caption = 'Standard'
        DataBinding.DataField = 'Standard'
        DataBinding.DataSource = dsEdit
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object ckReverse: TcxDBCheckBox
        Left = 216
        Top = 22
        Caption = 'Reverse'
        DataBinding.DataField = 'Reverse'
        DataBinding.DataSource = dsEdit
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object grdPlans: TcxGrid
        Left = 41
        Top = 42
        Width = 254
        Height = 262
        TabOrder = 3
        object tvPlans: TcxGridDBTableView
          DataController.DataSource = dsPlans
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'PlanID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPlansPlan
            end
            item
              Format = ',0'
              Kind = skSum
              FieldName = 'AffectedCount'
              Column = tvPlansAffected
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMasterCabinetFileEdits.styOddRow
          Styles.Header = dmMasterCabinetFileEdits.styBold
          object tvPlansID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPlansMasterCabinetFileID: TcxGridDBColumn
            Caption = 'Master Cabinet File ID'
            DataBinding.FieldName = 'MasterCabinetFileID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPlansPlanID: TcxGridDBColumn
            Caption = 'Plan ID'
            DataBinding.FieldName = 'PlanID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPlansPlan: TcxGridDBColumn
            DataBinding.FieldName = 'Plan'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 113
          end
          object tvPlansAffected: TcxGridDBColumn
            DataBinding.FieldName = 'Affected'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taCenter
            Properties.NullStyle = nssUnchecked
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvPlansAffectedCount: TcxGridDBColumn
            Caption = 'Affected Count'
            DataBinding.FieldName = 'AffectedCount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
        end
        object lvPlans: TcxGridLevel
          GridView = tvPlans
        end
      end
    end
    object JvCaptionPanel3: TJvCaptionPanel
      Left = 354
      Top = 1
      Width = 493
      Height = 326
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Images'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object DBAdvSmoothImageListBox1: TDBAdvSmoothImageListBox
        Left = 1
        Top = 24
        Width = 485
        Height = 295
        ScrollType = stNormal
        ZoomAnimationFactor = 1.500000000000000000
        Items = <>
        TopLayerItems = <>
        ItemAppearance.AutoSize = True
        ItemAppearance.ImageWidth = 150
        ItemAppearance.ImageHeight = 150
        ItemAppearance.ItemWidth = 170
        ItemAppearance.ItemHeight = 170
        ItemAppearance.Fill.Color = clWhite
        ItemAppearance.Fill.ColorTo = clNone
        ItemAppearance.Fill.ColorMirror = clNone
        ItemAppearance.Fill.ColorMirrorTo = clNone
        ItemAppearance.Fill.GradientType = gtVertical
        ItemAppearance.Fill.GradientMirrorType = gtVertical
        ItemAppearance.Fill.BorderColor = clWhite
        ItemAppearance.Fill.Rounding = 0
        ItemAppearance.Fill.ShadowOffset = 0
        ItemAppearance.Fill.Glow = gmNone
        ItemAppearance.SelectedFill.Color = 14925219
        ItemAppearance.SelectedFill.ColorTo = clNone
        ItemAppearance.SelectedFill.ColorMirror = clNone
        ItemAppearance.SelectedFill.ColorMirrorTo = clNone
        ItemAppearance.SelectedFill.GradientType = gtVertical
        ItemAppearance.SelectedFill.GradientMirrorType = gtVertical
        ItemAppearance.SelectedFill.BorderColor = 14925219
        ItemAppearance.SelectedFill.Rounding = 0
        ItemAppearance.SelectedFill.ShadowOffset = 0
        ItemAppearance.SelectedFill.Glow = gmNone
        ItemAppearance.SelectedFill.GlowGradientColor = clNone
        ItemAppearance.DisabledFill.Color = clWhite
        ItemAppearance.DisabledFill.ColorTo = clNone
        ItemAppearance.DisabledFill.ColorMirror = clNone
        ItemAppearance.DisabledFill.ColorMirrorTo = clNone
        ItemAppearance.DisabledFill.GradientType = gtVertical
        ItemAppearance.DisabledFill.GradientMirrorType = gtVertical
        ItemAppearance.DisabledFill.BorderColor = 13948116
        ItemAppearance.DisabledFill.Rounding = 0
        ItemAppearance.DisabledFill.ShadowOffset = 0
        ItemAppearance.DisabledFill.Glow = gmNone
        ItemAppearance.HoverFill.Color = 15917525
        ItemAppearance.HoverFill.ColorTo = clNone
        ItemAppearance.HoverFill.ColorMirror = clNone
        ItemAppearance.HoverFill.ColorMirrorTo = clNone
        ItemAppearance.HoverFill.GradientType = gtVertical
        ItemAppearance.HoverFill.GradientMirrorType = gtVertical
        ItemAppearance.HoverFill.BorderColor = 15917525
        ItemAppearance.HoverFill.Rounding = 0
        ItemAppearance.HoverFill.ShadowOffset = 0
        ItemAppearance.HoverFill.Glow = gmNone
        ItemAppearance.Splitter.Fill.Color = 15917525
        ItemAppearance.Splitter.Fill.ColorTo = 15917525
        ItemAppearance.Splitter.Fill.ColorMirror = clNone
        ItemAppearance.Splitter.Fill.ColorMirrorTo = clNone
        ItemAppearance.Splitter.Fill.GradientType = gtHorizontal
        ItemAppearance.Splitter.Fill.GradientMirrorType = gtSolid
        ItemAppearance.Splitter.Fill.BorderColor = 15917525
        ItemAppearance.Splitter.Fill.Rounding = 0
        ItemAppearance.Splitter.Fill.ShadowOffset = 0
        ItemAppearance.Splitter.Fill.Glow = gmNone
        ItemAppearance.Splitter.TextFont.Charset = DEFAULT_CHARSET
        ItemAppearance.Splitter.TextFont.Color = clWindowText
        ItemAppearance.Splitter.TextFont.Height = -12
        ItemAppearance.Splitter.TextFont.Name = 'Segoe UI'
        ItemAppearance.Splitter.TextFont.Style = []
        ItemAppearance.Splitter.ExpanderColor = clWhite
        ItemAppearance.Splitter.ExpanderBorderColor = 12895944
        ItemAppearance.Splitter.ExpanderDownColor = 14925219
        ItemAppearance.Splitter.ExpanderHoverColor = 15917525
        Header.Font.Charset = DEFAULT_CHARSET
        Header.Font.Color = 4474440
        Header.Font.Height = -13
        Header.Font.Name = 'Segoe UI'
        Header.Font.Style = []
        Header.Height = 40
        Header.Fill.Color = clWhite
        Header.Fill.ColorTo = clNone
        Header.Fill.ColorMirror = clNone
        Header.Fill.ColorMirrorTo = clNone
        Header.Fill.GradientType = gtVertical
        Header.Fill.GradientMirrorType = gtSolid
        Header.Fill.BorderColor = 12895944
        Header.Fill.Rounding = 0
        Header.Fill.ShadowOffset = 0
        Header.Fill.Glow = gmNone
        Header.Navigator.Visible = False
        Header.Navigator.Color = 15790320
        Header.Navigator.HintNext = 'Next Item'
        Header.Navigator.HintPrevious = 'Previous Item'
        Header.Navigator.HintNextPage = 'Next Page'
        Header.Navigator.HintPreviousPage = 'Previous Page'
        Header.Navigator.DisabledColor = clWhite
        Header.Navigator.HoverColor = 16444643
        Header.Navigator.DownColor = 11565130
        Header.Navigator.BorderColor = 12895944
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = 4474440
        Footer.Font.Height = -13
        Footer.Font.Name = 'Segoe UI'
        Footer.Font.Style = []
        Footer.Fill.Color = clWhite
        Footer.Fill.ColorTo = clNone
        Footer.Fill.ColorMirror = clNone
        Footer.Fill.ColorMirrorTo = clNone
        Footer.Fill.GradientType = gtVertical
        Footer.Fill.GradientMirrorType = gtSolid
        Footer.Fill.BorderColor = 12895944
        Footer.Fill.Rounding = 0
        Footer.Fill.ShadowOffset = 0
        Footer.Fill.Glow = gmNone
        Footer.Navigator.Visible = True
        Footer.Navigator.Color = 15790320
        Footer.Navigator.HintNext = 'Next Item'
        Footer.Navigator.HintPrevious = 'Previous Item'
        Footer.Navigator.HintNextPage = 'Next Page'
        Footer.Navigator.HintPreviousPage = 'Previous Page'
        Footer.Navigator.DisabledColor = clWhite
        Footer.Navigator.HoverColor = 16444643
        Footer.Navigator.DownColor = 11565130
        Footer.Navigator.BorderColor = 12895944
        Footer.Navigator.Size = 40
        Fill.Color = clWhite
        Fill.ColorMirror = clNone
        Fill.ColorMirrorTo = clNone
        Fill.GradientType = gtSolid
        Fill.GradientMirrorType = gtSolid
        Fill.BorderColor = clNone
        Fill.Rounding = 0
        Fill.ShadowOffset = 0
        Fill.Glow = gmNone
        DefaultHTMLText.Location = cpTopLeft
        DefaultHTMLText.Font.Charset = DEFAULT_CHARSET
        DefaultHTMLText.Font.Color = clWindowText
        DefaultHTMLText.Font.Height = -12
        DefaultHTMLText.Font.Name = 'Segoe UI'
        DefaultHTMLText.Font.Style = []
        Rows = 2
        Align = alClient
        TabOrder = 0
        OnDblClick = DBAdvSmoothImageListBox1DblClick
        DataBinding.ImageField = 'EditImage'
        DataSource = dsImages
        TMSStyle = 0
        object btnNewImage: TcxButton
          Left = 5
          Top = 3
          Width = 44
          Height = 36
          OptionsImage.ImageIndex = 0
          OptionsImage.Images = dmMasterCabinetFileEdits.ButtonImageList
          OptionsImage.Spacing = 1
          TabOrder = 1
          OnClick = btnNewImageClick
        end
        object btnDelete: TcxButton
          Left = 55
          Top = 3
          Width = 44
          Height = 36
          OptionsImage.ImageIndex = 1
          OptionsImage.Images = dmMasterCabinetFileEdits.ButtonImageList
          OptionsImage.Spacing = 1
          TabOrder = 2
          OnClick = btnDeleteClick
        end
      end
    end
  end
  object JvCaptionPanel5: TJvCaptionPanel
    Left = 0
    Top = 801
    Width = 848
    Height = 62
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Reviewed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object btnAffected: TcxButton
      Left = 39
      Top = 23
      Width = 105
      Height = 25
      Caption = 'View Lots Affected'
      TabOrder = 0
      OnClick = btnAffectedClick
    end
    object cxLabel15: TcxLabel
      Left = 211
      Top = 26
      Caption = 'Reviewed By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 277
    end
    object edtReviewedBy: TcxDBTextEdit
      Left = 283
      Top = 25
      DataBinding.DataField = 'ReviewedBy'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 113
    end
    object cxLabel17: TcxLabel
      Left = 423
      Top = 26
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 450
    end
    object edtReviewedDate: TcxDBDateEdit
      Left = 456
      Top = 25
      DataBinding.DataField = 'ReviewedDate'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 113
    end
  end
  object alDB: TActionList
    Images = dmMasterCabinetFileEdits.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 320
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsEdit: TDataSource
    DataSet = datEdit
    Left = 240
    Top = 232
  end
  object datEdit: TFDQuery
    BeforePost = datEditBeforePost
    AfterPost = datEditAfterPost
    OnNewRecord = datEditNewRecord
    Connection = dmMasterCabinetFileEdits.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MasterCabinetFileEdits'
      'WHERE ID = :ID')
    Left = 200
    Top = 233
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Lot_Num'
      #9',C.Name AS Builder'
      #9',P.ProjectName'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE JD.ID = :JobID')
    Left = 296
    Top = 73
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 414434
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 328
    Top = 73
  end
  object qryMasterFile: TFDQuery
    AfterOpen = qryMasterFileAfterOpen
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'DECLARE @PCOID INT'
      'DECLARE @PLANID INT'
      
        'SELECT @PCOID = PCOID, @PLANID = PlanID FROM PCProductionData WH' +
        'ERE JobID = @JOBID'
      ''
      'DECLARE @MASTERFILECABINETID INT'
      'DECLARE @VERSION INT'
      
        'SELECT @MASTERFILECABINETID = MasterCabinetFileID, @VERSION = Ma' +
        'sterCabinetFile FROM PCOProjectStakeHolders WHERE PCOID = @PCOID'
      ''
      'SELECT *'
      'FROM ProjectMasterCabinetFile'
      'WHERE ID = @MASTERFILECABINETID')
    Left = 552
    Top = 168
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 414434
      end>
  end
  object dsMasterFile: TDataSource
    DataSet = qryMasterFile
    Left = 584
    Top = 168
  end
  object datPlans: TFDQuery
    OnCalcFields = datPlansCalcFields
    CachedUpdates = True
    Connection = dmMasterCabinetFileEdits.conMPCS
    SQL.Strings = (
      'DECLARE @EDITID INT = :EditID'
      'DECLARE @MASTERCABINETFILEID INT = :MasterCabinetFileID'
      ''
      'SELECT EP.EditID AS ID'
      #9',PCF.MasterCabinetFileID'
      #9',PCF.PlanID'
      #9',P.[Plan]'
      
        #9',CAST(CASE WHEN EP.PlanID IS NOT NULL THEN 1 ELSE 0 END AS BIT)' +
        ' AS Affected'
      'FROM ProjectPlansMasterCabinetFile PCF'
      #9'INNER JOIN ProjectPlans P ON P.ID = PCF.PlanID'
      
        #9'LEFT OUTER JOIN MasterCabinetFileEditPlans EP ON EP.PlanID = PC' +
        'F.PlanID AND EP.EditID = @EDITID'
      'WHERE PCF.MasterCabinetFileID = @MASTERCABINETFILEID')
    Left = 75
    Top = 408
    ParamData = <
      item
        Name = 'EDITID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'MASTERCABINETFILEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 33
      end>
    object datPlansID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datPlansMasterCabinetFileID: TIntegerField
      FieldName = 'MasterCabinetFileID'
      Origin = 'MasterCabinetFileID'
    end
    object datPlansPlanID: TIntegerField
      FieldName = 'PlanID'
      Origin = 'PlanID'
    end
    object datPlansPlan: TStringField
      FieldName = 'Plan'
      Origin = '[Plan]'
      Size = 150
    end
    object datPlansAffected: TBooleanField
      FieldName = 'Affected'
      Origin = 'Affected'
      ProviderFlags = []
    end
    object datPlansAffectedCount: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'AffectedCount'
    end
  end
  object qryImages: TFDQuery
    OnNewRecord = qryImagesNewRecord
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',EditID'
      #9',EditImage'
      'FROM MasterCabinetFileEditImages'
      'WHERE EditID = :EditID')
    Left = 563
    Top = 432
    ParamData = <
      item
        Name = 'EDITID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlans: TDataSource
    DataSet = datPlans
    Left = 115
    Top = 408
  end
  object dsImages: TDataSource
    DataSet = qryImages
    Left = 595
    Top = 432
  end
  object updEditPlans: TFDCommand
    Connection = dmMasterCabinetFileEdits.conMPCS
    CommandText.Strings = (
      ' DECLARE @EDITID INT = :EditID'
      'DECLARE @PLANID INT = :PlanID'
      'DECLARE @AFFECTED BIT = :Affected'
      ''
      'IF @AFFECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM MasterCabinetFileEditPlans WHERE EditID = @EDITID A' +
        'ND PlanID = @PLANID'
      'END'
      ''
      'IF @AFFECTED = 1'
      'BEGIN TRY'
      
        '        INSERT INTO MasterCabinetFileEditPlans VALUES (@EDITID, ' +
        '@PLANID)'
      'END TRY'
      'BEGIN CATCH'
      '        -- do nothing, already exists'
      'END CATCH'
      '')
    ParamData = <
      item
        Name = 'EDITID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AFFECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 232
    Top = 431
  end
  object qryCategories: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM MasterCabinetFileEditCategories'
      'ORDER BY Description')
    Left = 528
    Top = 241
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 568
    Top = 241
  end
  object cmdDeleteImage: TFDCommand
    Connection = dmMasterCabinetFileEdits.conMPCS
    CommandText.Strings = (
      'DELETE FROM MasterCabinetFileEditImages WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 467
    Top = 490
  end
end
