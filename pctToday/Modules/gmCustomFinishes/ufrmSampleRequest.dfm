object frmSampleRequest: TfrmSampleRequest
  Left = 3151
  Top = 385
  Caption = 'Sample Job Data Entry Form'
  ClientHeight = 572
  ClientWidth = 669
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 669
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmCustomFinishes.imgList
    TabOrder = 0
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
    object btnPrint: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnPrint'
      ImageIndex = 12
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object pnlRequest: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 669
    Height = 318
    Align = alTop
    Buttons = []
    Caption = 'Sample Door Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object Label2: TLabel
      Left = 67
      Top = 144
      Width = 50
      Height = 13
      Caption = 'Door Style'
    end
    object Label1: TLabel
      Left = 313
      Top = 237
      Width = 3
      Height = 13
    end
    object lblLoggedInDate: TLabel
      Left = 39
      Top = 277
      Width = 78
      Height = 13
      Caption = 'Requested Date'
    end
    object lblLoggedInBy: TLabel
      Left = 336
      Top = 276
      Width = 67
      Height = 13
      Caption = 'Requested By'
    end
    object Label4: TLabel
      Left = 36
      Top = 227
      Width = 81
      Height = 13
      Caption = 'Color Description'
    end
    object Label5: TLabel
      Left = 62
      Top = 172
      Width = 55
      Height = 13
      Caption = 'Wood Type'
    end
    object Label6: TLabel
      Left = 42
      Top = 199
      Width = 75
      Height = 13
      Caption = 'Finish Category'
    end
    object Label8: TLabel
      Left = 47
      Top = 82
      Width = 70
      Height = 26
      Alignment = taRightJustify
      Caption = 'Cust Expected Delivery'
      WordWrap = True
    end
    object Label9: TLabel
      Left = 42
      Top = 116
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Custom Color #'
      WordWrap = True
    end
    object lcDoorStyle: TcxDBLookupComboBox
      Left = 123
      Top = 141
      DataBinding.DataField = 'DoorStyle'
      DataBinding.DataSource = dsApproval
      Enabled = False
      Properties.KeyFieldNames = 'Terminology'
      Properties.ListColumns = <
        item
          FieldName = 'Terminology'
        end>
      Properties.ListSource = dsDoorStyle
      TabOrder = 0
      Width = 120
    end
    object lcWoodType: TcxDBLookupComboBox
      Left = 123
      Top = 169
      DataBinding.DataField = 'WoodTypeID'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      Properties.KeyFieldNames = 'WoodTypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListSource = dsWoodType
      TabOrder = 1
      Width = 120
    end
    object memComments: TcxDBMemo
      Left = 123
      Top = 224
      DataBinding.DataField = 'Color_Description'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      TabOrder = 2
      Height = 43
      Width = 407
    end
    object dbRequestDate: TcxDBDateEdit
      Left = 123
      Top = 274
      DataBinding.DataField = 'Submitted'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      TabOrder = 3
      Width = 121
    end
    object edRequestBy: TcxDBTextEdit
      Left = 409
      Top = 273
      DataBinding.DataField = 'Submitted_By'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      TabOrder = 4
      Width = 121
    end
    object lblJobnum: TcxLabel
      Left = 85
      Top = 30
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edJobNum: TcxDBTextEdit
      Left = 123
      Top = 29
      DataBinding.DataField = 'Jobnum'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      TabOrder = 6
      Width = 51
    end
    object lblPart: TcxLabel
      Left = 179
      Top = 30
      Caption = 'Part'
      TabOrder = 7
    end
    object gbGlazingType: TDBRadioGroup
      Left = 260
      Top = 52
      Width = 166
      Height = 71
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Type'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeType'
      DataSource = dsCCMain
      Items.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 8
      Values.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
    end
    object gbGlazingColor: TDBRadioGroup
      Left = 256
      Top = 128
      Width = 166
      Height = 91
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Color'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeType'
      DataSource = dsCCMain
      Items.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 9
      Values.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
    end
    object gbDistressing: TGroupBox
      Left = 432
      Top = 29
      Width = 98
      Height = 189
      Caption = 'Distressing'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 10
      object cbDistressingWH: TcxDBCheckBox
        Left = 6
        Top = 14
        Caption = 'Worm Hole'
        DataBinding.DataField = 'Distress_WH'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 0
      end
      object cbDistressingGouge: TcxDBCheckBox
        Left = 6
        Top = 35
        Caption = 'Gouge'
        DataBinding.DataField = 'Distress_Gouge'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 1
      end
      object cbDistressingDent: TcxDBCheckBox
        Left = 6
        Top = 77
        Caption = 'Dent'
        DataBinding.DataField = 'Distress_Dent'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 2
      end
      object cbDistressingRub: TcxDBCheckBox
        Left = 6
        Top = 98
        Caption = 'Rub'
        DataBinding.DataField = 'Distress_Rub'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 3
      end
      object cbDistressingKO: TcxDBCheckBox
        Left = 6
        Top = 56
        Caption = 'Knife-Outs'
        DataBinding.DataField = 'Distress_KO'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 4
      end
      object cbDistressingCracks: TcxDBCheckBox
        Left = 6
        Top = 119
        Caption = 'Cracks'
        DataBinding.DataField = 'Distress_Cracks'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 5
      end
      object cbDistressingHoned: TcxDBCheckBox
        Left = 6
        Top = 140
        Caption = 'Honed'
        DataBinding.DataField = 'Distress_Honed'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 6
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 6
        Top = 162
        Caption = 'Wire Brushed'
        DataBinding.DataField = 'Distress_WireBrushed'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        TabOrder = 7
      end
    end
    object edJobName: TcxDBTextEdit
      Left = 123
      Top = 58
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPCJobData
      TabOrder = 11
      Width = 120
    end
    object cxLabel1: TcxLabel
      Left = 66
      Top = 59
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 12
      Transparent = True
    end
    object dbCustExpectedDelivery: TcxDBDateEdit
      Left = 123
      Top = 86
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      Properties.ImmediatePost = True
      TabOrder = 13
      Width = 120
    end
    object lcCustomColor: TcxDBLookupComboBox
      Left = 123
      Top = 113
      DataBinding.DataField = 'PCT_CC_Num'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      Properties.KeyFieldNames = 'PCT_CC_Num'
      Properties.ListColumns = <
        item
          FieldName = 'PCT_CC_Num'
        end>
      Properties.ListSource = dsCustomColor
      TabOrder = 14
      Width = 120
    end
    object edPart: TcxDBTextEdit
      Left = 206
      Top = 29
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      TabOrder = 15
      Width = 37
    end
    object cbFinishCategory: TcxDBComboBox
      Left = 123
      Top = 196
      DataBinding.DataField = 'FinishCategory'
      DataBinding.DataSource = dsCCMain
      Enabled = False
      Properties.Items.Strings = (
        'Paint'
        'Stain')
      TabOrder = 16
      Width = 120
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 357
    Width = 669
    Height = 215
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 661
      Height = 184
      Align = alClient
      TabOrder = 0
      object gvMasterChangeLog: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsChangelog
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object gvMasterChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvMasterChangeLogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvMasterChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object gvMasterChangeLogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object gvMasterChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvMasterChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7New'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7New'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          VisibleForCustomization = False
        end
        object gvMasterChangeLogFollowUpDate: TcxGridDBColumn
          Caption = 'Next FollowUp Date'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
  end
  object dsPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 180
    Top = 6
  end
  object qryPCJobData: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM PCJobData'
      'where id = 0')
    Left = 232
    Top = 6
  end
  object dsCCMain: TDataSource
    DataSet = qryCCMain
    Left = 8
    Top = 278
  end
  object qryCCMain: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sCCID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_Main'
      'WHERE CC_ID = :sCCID')
    Left = 64
    Top = 278
  end
  object qryNextPart: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Max(CONVERT(Int,Part)) +1 as newPart'
      'FROM pcJobData'
      'WHERE (Jobnum = 999) AND isnumeric(Part) =1')
    Left = 79
    Top = 406
  end
  object dsNextPart: TDataSource
    DataSet = qryNextPart
    Left = 14
    Top = 406
  end
  object qryWoodType: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM _MfgWoodType'
      'WHERE WoodtypeID IN('#39'8'#39','#39'11'#39','#39'13'#39','#39'37'#39','#39'41'#39','#39'50'#39','#39'53'#39','#39'98'#39')')
    Left = 80
    Top = 454
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 16
    Top = 454
  end
  object dsDoorStyle: TDataSource
    DataSet = qryDoorStyle
    Left = 20
    Top = 502
  end
  object qryDoorStyle: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select Terminology FROM OptionsPricing'
      'WHERE Type LIKE '#39'Doors'#39' and Discontinued IS NULL')
    Left = 80
    Top = 502
  end
  object dsApproval: TDataSource
    DataSet = qryApproval
    Left = 12
    Top = 349
  end
  object qryApproval: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sCAID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_CustomerApproval'
      'WHERE CA_ID = :sCAID')
    Left = 72
    Top = 349
  end
  object cmdADO: TADOCommand
    Connection = dmCustomFinishes.dbMPCS
    Parameters = <>
    Left = 440
    Top = 3
  end
  object qryChangelog: TADOQuery
    Active = True
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sJobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM Changelog_Master'
      'where jobid = :sJobID')
    Left = 300
    Top = 334
  end
  object dsChangelog: TDataSource
    DataSet = qryChangelog
    Left = 248
    Top = 334
  end
  object qryCustomColor: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CC_ID, PCT_CC_Num'
      'FROM CC_MAIN')
    Left = 388
    Top = 6
  end
  object dsCustomColor: TDataSource
    DataSet = qryCustomColor
    Left = 324
    Top = 6
  end
  object qryDateSearch: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM pcjobdata'
      'where id = 0')
    Left = 160
    Top = 330
  end
  object dsDateSearch: TDataSource
    DataSet = qryDateSearch
    Left = 108
    Top = 330
  end
end
