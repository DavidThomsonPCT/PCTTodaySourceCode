inherited frmSiteReady: TfrmSiteReady
  Left = 2130
  Top = 421
  Caption = 'Site Ready Date Change Log'
  ClientHeight = 490
  ClientWidth = 777
  ExplicitWidth = 795
  ExplicitHeight = 531
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 471
    Width = 777
    ExplicitTop = 295
    ExplicitWidth = 777
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 777
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmSalesDEF.imgList
    ParentColor = False
    TabOrder = 1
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
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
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
  end
  object GroupBox1: TGroupBox [2]
    Left = 0
    Top = 207
    Width = 777
    Height = 264
    Align = alTop
    Caption = 'Site Ready Date'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentColor = False
    ParentFont = False
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 2
      Top = 15
      Width = 773
      Height = 247
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object gvSiteReady: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvSiteReadyCanFocusRecord
        OnEditing = gvSiteReadyEditing
        OnEditKeyDown = gvSiteReadyEditKeyDown
        DataController.DataSource = dmSalesDEF.dsSiteReady
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoInsertOnNewItemRowFocusing]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = dmSalesDEF.styOddRow
        OnColumnHeaderClick = gvSiteReadyColumnHeaderClick
        object gvSiteReadydatelogged: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvSiteReadyuserlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          Width = 75
        end
        object gvSiteReadychangeto: TcxGridDBColumn
          Caption = 'Site Ready Date'
          DataBinding.FieldName = 'NewReadyDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          MinWidth = 75
          Options.Sorting = False
          Width = 75
        end
        object gvSiteReadyContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ValidateOnEnter = True
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 50
        end
        object gvSiteReadywhy: TcxGridDBColumn
          Caption = 'Site Ready Date Reason for Change'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 200
        end
        object gvSiteReadyStatusID: TcxGridDBColumn
          Caption = 'Job Status'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dmSalesDEF.dsStatusList
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object Level2: TcxGridLevel
        GridView = gvSiteReady
      end
    end
  end
  object pnlSalesProcessTimeLine: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 777
    Height = 168
    Align = alTop
    Buttons = []
    Caption = 'Sales Process Timeline'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label1: TLabel
      Left = 380
      Top = 26
      Width = 39
      Height = 13
      Caption = 'Stages'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 440
      Top = 26
      Width = 59
      Height = 13
      Caption = 'Less Than:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 526
      Top = 26
      Width = 59
      Height = 13
      Caption = 'Less Than:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Shape1: TShape
      Left = 440
      Top = 50
      Width = 70
      Height = 20
      Brush.Color = clRed
    end
    object Shape2: TShape
      Left = 440
      Top = 77
      Width = 70
      Height = 20
      Brush.Color = clRed
    end
    object Shape3: TShape
      Left = 440
      Top = 104
      Width = 70
      Height = 20
      Brush.Color = clRed
    end
    object Shape4: TShape
      Left = 440
      Top = 131
      Width = 70
      Height = 20
      Brush.Color = clRed
    end
    object Shape5: TShape
      Left = 526
      Top = 50
      Width = 70
      Height = 20
      Brush.Color = clYellow
    end
    object Shape6: TShape
      Left = 526
      Top = 78
      Width = 70
      Height = 20
      Brush.Color = clYellow
    end
    object Shape7: TShape
      Left = 526
      Top = 104
      Width = 70
      Height = 20
      Brush.Color = clYellow
    end
    object Shape8: TShape
      Left = 526
      Top = 131
      Width = 70
      Height = 20
      Brush.Color = clYellow
    end
    object cxLabel2: TcxLabel
      Left = 153
      Top = 50
      Caption = 'Mfg Lead Time'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 375
      Top = 51
      Caption = 'Qualifying'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel4: TcxLabel
      Left = 382
      Top = 78
      Caption = 'Proposal'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel5: TcxLabel
      Left = 398
      Top = 106
      Caption = 'Sales'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel6: TcxLabel
      Left = 373
      Top = 133
      Caption = 'Sales Eng.'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgLeadTime: TcxTextEdit
      Left = 232
      Top = 50
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Text = '5 Weeks'
      Width = 80
    end
    object cxLabel1: TcxLabel
      Left = 450
      Top = 51
      Caption = '8 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel7: TcxLabel
      Left = 450
      Top = 78
      Caption = '7 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel8: TcxLabel
      Left = 450
      Top = 106
      Caption = '6 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel9: TcxLabel
      Left = 450
      Top = 133
      Caption = '5 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel10: TcxLabel
      Left = 536
      Top = 51
      Caption = '9 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel11: TcxLabel
      Left = 536
      Top = 78
      Caption = '8 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel12: TcxLabel
      Left = 536
      Top = 106
      Caption = '7 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel13: TcxLabel
      Left = 536
      Top = 133
      Caption = '6 Weeks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
end
