inherited frmDeliverySchedDataEntry: TfrmDeliverySchedDataEntry
  Left = 2488
  Top = 43
  Caption = 'Delivery Schedule Data Entry'
  ClientHeight = 966
  ClientWidth = 1091
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 941
    Width = 1091
    Height = 25
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1091
    Height = 40
    ButtonHeight = 40
    ButtonWidth = 40
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = frmDeliverySchedule.Images
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'Post'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 88
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnNotify: TToolButton
      Left = 96
      Top = 0
      Hint = 'Notify Site Ready Date Change...'
      Caption = 'btnNotify'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNotifyClick
    end
    object ToolButton4: TToolButton
      Left = 136
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 14
      Style = tbsSeparator
    end
    object btnContractor: TToolButton
      Left = 144
      Top = 0
      Caption = 'Jobs By Contractor'
      ImageIndex = 20
      OnClick = btnContractorClick
    end
    object ToolButton3: TToolButton
      Left = 184
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 21
      Style = tbsSeparator
    end
    object btnErrors: TToolButton
      Left = 192
      Top = 0
      Caption = 'Errors'
      ImageIndex = 22
      Visible = False
      OnClick = btnErrorsClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 40
    Width = 1091
    Height = 225
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    DesignSize = (
      1085
      219)
    object gbProductLines: TGroupBox
      Left = 323
      Top = 19
      Width = 380
      Height = 196
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Product Lines Summary'
      TabOrder = 0
      object grdPLSummary: TcxGrid
        Left = 2
        Top = 15
        Width = 376
        Height = 179
        Align = alClient
        TabOrder = 0
        ExplicitTop = 16
        object tvPLSummary: TcxGridDBTableView
          DataController.DataSource = dsProductLineSummary
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNumPart'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 90
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Commit Delv.'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
    object gbJobInfo: TGroupBox
      Left = 1
      Top = 19
      Width = 312
      Height = 196
      Caption = 'Job Info'
      TabOrder = 1
      object lblFinalDate: TLabel
        Left = 26
        Top = 126
        Width = 44
        Height = 26
        Alignment = taRightJustify
        Caption = 'Finalized Date'
        WordWrap = True
      end
      object lblFinalAmount: TLabel
        Left = 26
        Top = 158
        Width = 44
        Height = 26
        Alignment = taRightJustify
        Caption = 'Finalized Amount'
        WordWrap = True
      end
      object lblJobnum: TcxLabel
        Left = 38
        Top = 18
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object edJobnum: TcxDBTextEdit
        Left = 76
        Top = 17
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 70
      end
      object lblPart: TcxLabel
        Left = 153
        Top = 18
        Caption = 'Part'
        TabOrder = 2
      end
      object edPart: TcxDBTextEdit
        Left = 181
        Top = 17
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 40
      end
      object lblSalesRep: TcxLabel
        Left = 228
        Top = 11
        Caption = 'Sales Rep'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 4
        Transparent = True
        Width = 32
        AnchorX = 260
      end
      object edSalesRep: TcxDBTextEdit
        Left = 264
        Top = 17
        TabStop = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 37
      end
      object lblContractor: TcxLabel
        Left = 14
        Top = 47
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object edContractor: TcxDBTextEdit
        Left = 76
        Top = 46
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 225
      end
      object lblJobName: TcxLabel
        Left = 19
        Top = 74
        Caption = 'Job Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 8
        Transparent = True
      end
      object edJobName: TcxDBTextEdit
        Left = 76
        Top = 75
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 225
      end
      object lblJobLocation: TcxLabel
        Left = 3
        Top = 105
        Caption = 'Job  Location'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 10
        Transparent = True
      end
      object edJobLocation: TcxDBTextEdit
        Left = 76
        Top = 104
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 225
      end
      object edFinalizedDate: TcxDBDateEdit
        Left = 76
        Top = 133
        TabStop = False
        DataBinding.DataField = 'Finalized_Sales'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 100
      end
      object edFinalizedAmount: TcxDBCurrencyEdit
        Left = 75
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Finalized_Sales_Amount'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 100
      end
    end
    object GroupBox2: TGroupBox
      Left = 720
      Top = 19
      Width = 364
      Height = 196
      Anchors = [akTop, akRight]
      Caption = 'Delivery Scorecard'
      TabOrder = 2
      Visible = False
      object Label4: TLabel
        Left = 24
        Top = 20
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = '100% Complete?'
        Transparent = True
      end
      object Label6: TLabel
        Left = 19
        Top = 47
        Width = 87
        Height = 13
        Caption = 'Delivery Complete'
        Transparent = True
      end
      object Label7: TLabel
        Left = 19
        Top = 74
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Comments'
        Transparent = True
      end
      object Label1: TLabel
        Left = 33
        Top = 120
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Reason'
        Transparent = True
      end
      object Label2: TLabel
        Left = 47
        Top = 166
        Width = 59
        Height = 13
        Caption = 'Scored Date'
      end
      object Label3: TLabel
        Left = 213
        Top = 166
        Width = 48
        Height = 13
        Caption = 'Scored By'
      end
      object edDelScore: TcxDBComboBox
        Left = 112
        Top = 17
        DataBinding.DataField = 'Complete'
        DataBinding.DataSource = dsScorecards
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edDelScorePropertiesCloseUp
        Properties.OnEditValueChanged = edDelScorePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 0
        Width = 100
      end
      object edDelComplete: TcxDBDateEdit
        Left = 112
        Top = 44
        DataBinding.DataField = 'Closed_by_Delivery'
        DataBinding.DataSource = frmDeliverySchedule.dsDelivery
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 1
        Width = 100
      end
      object edDelMissingComments: TcxDBMemo
        Left = 112
        Top = 71
        DataBinding.DataField = 'Missing_Comments'
        DataBinding.DataSource = dsScorecards
        Properties.ScrollBars = ssVertical
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 2
        Height = 40
        Width = 235
      end
      object edDelReason: TcxDBMemo
        Left = 112
        Top = 117
        DataBinding.DataField = 'Missing_Reasons'
        DataBinding.DataSource = dsScorecards
        Enabled = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 3
        Height = 40
        Width = 235
      end
      object edDelLoggedIn: TcxDBDateEdit
        Left = 112
        Top = 163
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInDate'
        DataBinding.DataSource = dsScorecards
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 4
        Width = 90
      end
      object edDelLoggedBy: TcxDBTextEdit
        Left = 267
        Top = 163
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInBy'
        DataBinding.DataSource = dsScorecards
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 5
        Width = 80
      end
      object btnAddDelivery: TcxButton
        Left = 227
        Top = 18
        Width = 120
        Height = 46
        Caption = 'WO / Errors'
        LookAndFeel.Kind = lfStandard
        LookAndFeel.SkinName = 'Caramel'
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FF846352FF84634AFF84634AFF84634AFF84634AFF8463
          4AFF84634AFF84634AFF84634AFF845A4AFF845A4AFF845A4AFF845A4AFF845A
          4AFF845A4AFF845A4AFFBDA59CFF009400FF009400FF009400FF009400FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFE7D6FFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DEC6FFF7DEC6FFF7EFDEFF009400FF31CE5AFF31CE5AFF18B531FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7E7FFFFF7E7FFFFF7E7FFFFF7
          E7FFFFF7E7FFFFF7E7FFFFF7EFFF009400FF52EF94FF4AEF8CFF29C652FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FF009400FF52EF8CFF4AE784FF29C64AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF52EF8CFF4AE784FF29C642FF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFDEBDADFFEFDED6FF0094
          00FF42DE6BFF39D65AFF31D65AFF39D663FF52EF84FF4AE784FF39DE6BFF21C6
          42FF29C64AFF29C64AFF18B531FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFF7EFFFFFF7EFFFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFEFDED6FF0094
          00FF63FFA5FF5AF794FF52EF8CFF52EF8CFF4AEF84FF4AE784FF4AE784FF4AE7
          84FF4AE784FF4AE78CFF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBDB5FFEFDED6FF0094
          00FF6BFFADFF63FF9CFF5AF79CFF52F78CFF52EF84FF4AEF84FF52EF84FF52EF
          8CFF52EF8CFF52EF94FF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF5AF794FF52EF8CFF39D65AFF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFEFDEDEFFEFDE
          D6FFEFDED6FFEFDECEFFEFDECEFF009400FF63FF9CFF5AF78CFF29CE4AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDECEC6FFDECEC6FFDECE
          C6FFDECEC6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF63FF9CFF5AF794FF31CE52FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF6BFFADFF63FFA5FF39D65AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          B5FFDEBDADFFDEBDADFFEFDECEFF009400FF009400FF009400FF009400FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDED6FFEFDECEFFEFDED6FFFFFFF7FFFFFFF7FFFFF7
          EFFFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7EFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFFFF7EFFFFFFFEFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7F7FFFFF7EFFFFFF7EFFFF7E7
          DEFF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFE7CECEFFE7D6CEFFE7CE
          CEFFDECECEFFDECECEFFDECECEFFDECEC6FFDECEC6FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEBDADFFDEBDADFFE7C6B5FFFFF7EFFFFFF7F7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7F7FFF7E7
          D6FF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFFFF7FFFFFFF7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFF7F7EFFFEFD6
          CEFF8C6352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE7DED6FFDECEC6FFE7D6CEFFDECEC6FFD6C6BDFFCEB5ADFFBDA59CFF9473
          63FFAD8C84FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFBDA594FFA58473FFA58C7BFFA5846BFFA57B63FFB58C63FF946B52FFA584
          7BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEB5ADFFC6AD9CFFFFF7E7FFFFE7BDFFFFD69CFFC69C6BFFA58C7BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEBDB5FFBDA58CFFF7DEBDFFF7CE94FFC69C6BFF9C7B73FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6CEC6FFB58C73FFF7D69CFFCE9C6BFFA58473FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6C6BDFFB5946BFFCEA56BFFA58473FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          FFFFCEBDB5FFA57B5AFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFB5948CFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C73
          5AFF9C735AFF9C6B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B
          5AFFAD9484FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 6
        WordWrap = True
        OnClick = btnAddDeliveryClick
      end
    end
  end
  object pnlScheduling: TJvCaptionPanel [3]
    Left = 0
    Top = 265
    Width = 1091
    Height = 186
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Scheduling Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitTop = 275
    object Label8: TLabel
      Left = 827
      Top = 24
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Assigned To'
      Transparent = True
    end
    object lblPlannedInstallDate: TcxLabel
      Left = 589
      Top = 45
      Caption = 'Planned Install'
      Style.TextColor = clDefault
      TabOrder = 0
      Transparent = True
    end
    object lblSiteReadyDate: TcxLabel
      Left = 58
      Top = 22
      Caption = 'Site Ready'
      Style.TextColor = clDefault
      TabOrder = 1
      Transparent = True
    end
    object lblCommittedDeliveryDate: TcxLabel
      Left = 17
      Top = 45
      Caption = 'Committed Delivery'
      Style.TextColor = clDefault
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 2
      Transparent = True
      Width = 97
      AnchorX = 114
    end
    object lblComments: TcxLabel
      Left = 1
      Top = 118
      Caption = 'Comments'
      Style.TextColor = clDefault
      TabOrder = 3
      Transparent = True
    end
    object lblDeliveryComments: TcxLabel
      Left = 389
      Top = 117
      Caption = 'Delivery Comments'
      Style.TextColor = clDefault
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 4
      Transparent = True
      Width = 54
      AnchorX = 443
    end
    object lblInstallComments: TcxLabel
      Left = 777
      Top = 120
      Caption = 'Install Comments'
      Style.TextColor = clDefault
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 5
      Transparent = True
      Width = 54
      AnchorX = 831
    end
    object lblShipped: TcxLabel
      Left = 594
      Top = 22
      Caption = 'Delivery Date'
      Style.TextColor = clDefault
      TabOrder = 6
      Transparent = True
    end
    object cxLabel1: TcxLabel
      Left = 528
      Top = 68
      Caption = 'Committed Install Complete'
      Style.TextColor = clDefault
      TabOrder = 7
      Transparent = True
    end
    object lblInstallCrew: TcxLabel
      Left = 602
      Top = 91
      Caption = 'Install Crew'
      Style.TextColor = clDefault
      TabOrder = 8
      Transparent = True
    end
    object lblRegion: TcxLabel
      Left = 77
      Top = 71
      Caption = 'Region'
      Style.TextColor = clDefault
      TabOrder = 9
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Tag = 4
      Left = 262
      Top = 45
      Caption = '2 Week Call Complete'
      Style.TextColor = clDefault
      TabOrder = 10
      Transparent = True
    end
    object cxLabel5: TcxLabel
      Tag = 4
      Left = 262
      Top = 68
      Caption = '1 Week Call Complete'
      Style.TextColor = clDefault
      TabOrder = 11
      Transparent = True
    end
    object cxLabel6: TcxLabel
      Tag = 4
      Left = 270
      Top = 91
      Caption = '2 Day Call Complete'
      Style.TextColor = clDefault
      TabOrder = 12
      Transparent = True
    end
    object cxLabel11: TcxLabel
      Tag = 4
      Left = 262
      Top = 22
      Caption = '3 Week Call Complete'
      Style.TextColor = clDefault
      TabOrder = 13
      Transparent = True
    end
    object edSiteReady: TcxDBDateEdit
      Left = 120
      Top = 21
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 125
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 120
      Top = 44
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 125
    end
    object edRegion: TcxDBTextEdit
      Left = 120
      Top = 71
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edRegionPropertiesEditValueChanged
      TabOrder = 16
      Width = 125
    end
    object edThreeWeekCall: TcxDBDateEdit
      Tag = 4
      Left = 376
      Top = 21
      DataBinding.DataField = 'Three_Week_Call'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edThreeWeekCallPropertiesEditValueChanged
      TabOrder = 17
      Width = 125
    end
    object edTwoWeekCall: TcxDBDateEdit
      Tag = 4
      Left = 376
      Top = 44
      DataBinding.DataField = 'Two_Week_Call'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      TabOrder = 18
      Width = 125
    end
    object edOneWeekCall: TcxDBDateEdit
      Tag = 4
      Left = 376
      Top = 67
      DataBinding.DataField = 'One_Week_Call'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      TabOrder = 19
      Width = 125
    end
    object edTwoDayCall: TcxDBDateEdit
      Tag = 4
      Left = 376
      Top = 90
      DataBinding.DataField = 'Two_Day_Call'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      TabOrder = 20
      Width = 125
    end
    object edShipped: TcxDBDateEdit
      Left = 669
      Top = 21
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
      Properties.OnValidate = edShippedPropertiesValidate
      TabOrder = 21
      Width = 125
    end
    object edPlannedInstallDate: TcxDBDateEdit
      Left = 669
      Top = 44
      DataBinding.DataField = 'planned_install_date'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      OnEditing = edPlannedInstallDateEditing
      Width = 125
    end
    object edCommittedInstall: TcxDBDateEdit
      Left = 669
      Top = 67
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
      TabOrder = 23
      Width = 125
    end
    object edInstallCrew: TcxDBComboBox
      Left = 669
      Top = 90
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      TabOrder = 24
      OnEnter = edInstallCrewEnter
      Width = 125
    end
    object cbsvcCompletedBy: TcxDBLookupComboBox
      Left = 891
      Top = 21
      DataBinding.DataField = 'svc_CompletedBy'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'svc_CompletedBy'
      Properties.ListColumns = <
        item
          FieldName = 'svc_CompletedBy'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAssignedTo
      Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
      TabOrder = 25
      Width = 125
    end
    object memoComments: TcxDBMemo
      Left = 61
      Top = 116
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 26
      Height = 59
      Width = 230
    end
    object memoDelivery: TcxDBMemo
      Left = 449
      Top = 116
      DataBinding.DataField = 'delivery_comments'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 27
      Height = 59
      Width = 230
    end
    object memoInstall: TcxDBMemo
      Left = 837
      Top = 118
      DataBinding.DataField = 'InstallComments'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 28
      Height = 59
      Width = 230
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 0
    Top = 725
    Width = 1091
    Height = 216
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitTop = 735
    ExplicitHeight = 206
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 1083
      Height = 185
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 175
      object gvMasterChangeLog: TcxGridDBTableView
        OnKeyDown = gvMasterChangeLogKeyDown
        OnMouseDown = gvMasterChangeLogMouseDown
        FilterBox.CustomizeDialog = False
        OnCanFocusRecord = gvMasterChangeLogCanFocusRecord
        OnEditing = gvMasterChangeLogEditing
        OnEditKeyDown = gvMasterChangeLogEditKeyDown
        DataController.DataSource = frmDeliverySchedule.dsMasterHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        OnColumnHeaderClick = gvMasterChangeLogColumnHeaderClick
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
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          Properties.OnValidate = gvMasterChangeLogDeliveryStatusPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvMasterChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          Properties.OnValidate = gvMasterChangeLogServicesPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object gvMasterChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogSiteReadyPropertiesValidate
          OnGetDataText = gvMasterChangeLogSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogMfgStartPropertiesValidate
          OnGetDataText = gvMasterChangeLogMfgStartGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogCommittedDeliveryPropertiesValidate
          OnGetDataText = gvMasterChangeLogCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogPlannedInstallPropertiesValidate
          OnGetDataText = gvMasterChangeLogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 351
        end
        object gvMasterChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGridLevel3: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
  end
  object pnlTruckSched: TJvCaptionPanel [5]
    Left = 0
    Top = 648
    Width = 1091
    Height = 77
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Truck Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 658
    object Label5: TLabel
      Left = 17
      Top = 26
      Width = 22
      Height = 13
      Caption = 'Shift'
    end
    object lblRoute: TLabel
      Left = 10
      Top = 50
      Width = 29
      Height = 13
      Caption = 'Route'
    end
    object lblVehicle: TLabel
      Left = 230
      Top = 26
      Width = 33
      Height = 13
      Caption = 'Vehicle'
    end
    object lblDrivers: TLabel
      Left = 234
      Top = 50
      Width = 29
      Height = 13
      Caption = 'Driver'
    end
    object lblHelper1: TLabel
      Left = 380
      Top = 26
      Width = 40
      Height = 13
      Caption = 'Helper 1'
    end
    object lblHelper2: TLabel
      Left = 380
      Top = 50
      Width = 40
      Height = 13
      Caption = 'Helper 2'
    end
    object lblStop: TLabel
      Left = 117
      Top = 26
      Width = 27
      Height = 13
      Caption = 'Stops'
    end
    object lblDepartTime: TLabel
      Left = 535
      Top = 26
      Width = 64
      Height = 13
      Caption = 'Clock-In Time'
    end
    object lblOnsiteTime: TLabel
      Left = 543
      Top = 50
      Width = 56
      Height = 13
      Caption = 'Onsite Time'
    end
    object lblCOD: TLabel
      Left = 887
      Top = 26
      Width = 83
      Height = 13
      Caption = 'Cash On Delivery'
    end
    object Label35: TLabel
      Left = 737
      Top = 26
      Width = 28
      Height = 13
      Caption = 'Lunch'
    end
    object Label36: TLabel
      Left = 717
      Top = 50
      Width = 49
      Height = 13
      Caption = 'Departure'
    end
    object edShift: TcxDBComboBox
      Left = 45
      Top = 23
      DataBinding.DataField = 'tr_Shift'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'AM'
        'PM')
      Properties.OnEditValueChanged = edShiftPropertiesEditValueChanged
      TabOrder = 0
      Width = 65
    end
    object edRoute: TcxDBComboBox
      Left = 45
      Top = 47
      DataBinding.DataField = 'tr_Route'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      Properties.OnEditValueChanged = edRoutePropertiesEditValueChanged
      TabOrder = 1
      Width = 65
    end
    object edVehicle: TcxDBComboBox
      Left = 269
      Top = 23
      DataBinding.DataField = 'tr_Truck'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Truck 1'
        'Truck 2'
        'Truck 3'
        'Truck 4'
        'Truck 5'
        'Truck 6'
        'Truck 7'
        'Van 2'
        'Van 3')
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 2
      Width = 100
    end
    object edDrivers: TcxDBComboBox
      Left = 269
      Top = 47
      DataBinding.DataField = 'tr_Driver'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edDriversPropertiesEditValueChanged
      TabOrder = 3
      OnEnter = edDriversEnter
      Width = 100
    end
    object edHelper1: TcxDBComboBox
      Left = 426
      Top = 23
      DataBinding.DataField = 'tr_Helper1'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '')
      Properties.OnEditValueChanged = edHelper1PropertiesEditValueChanged
      TabOrder = 4
      OnEnter = edHelper1Enter
      Width = 100
    end
    object edHelper2: TcxDBComboBox
      Left = 426
      Top = 47
      DataBinding.DataField = 'tr_Helper2'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edHelper2PropertiesEditValueChanged
      TabOrder = 5
      OnEnter = edHelper2Enter
      Width = 100
    end
    object edStop: TcxDBComboBox
      Left = 150
      Top = 23
      DataBinding.DataField = 'tr_Stop'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '')
      Properties.OnEditValueChanged = edStopPropertiesEditValueChanged
      TabOrder = 6
      Width = 65
    end
    object edDepartTime: TcxDBTimeEdit
      Left = 605
      Top = 23
      DataBinding.DataField = 'tr_DepartureTime'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 7
      Width = 100
    end
    object edOnsiteTime: TcxDBTimeEdit
      Left = 605
      Top = 47
      DataBinding.DataField = 'tr_OnsiteTime'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 8
      Width = 100
    end
    object edCOD: TcxDBCurrencyEdit
      Left = 976
      Top = 23
      DataBinding.DataField = 'tr_CKatDel'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 11
      Width = 100
    end
    object cxLabel12: TcxLabel
      Left = 877
      Top = 48
      Caption = 'Closed By Delivery'
      Style.TextColor = clDefault
      TabOrder = 12
      Transparent = True
    end
    object edClosedDelivery: TcxDBDateEdit
      Left = 976
      Top = 47
      DataBinding.DataField = 'Closed_by_Delivery'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedDeliveryPropertiesEditValueChanged
      Properties.OnValidate = edShippedPropertiesValidate
      TabOrder = 13
      Width = 100
    end
    object edtLunchTime: TcxDBTimeEdit
      Left = 771
      Top = 23
      DataBinding.DataField = 'LunchTime'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 9
      Width = 100
    end
    object edtLeaveJobTime: TcxDBTimeEdit
      Left = 771
      Top = 47
      DataBinding.DataField = 'LeaveJobTime'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      Properties.OnEditValueChanged = edVehiclePropertiesEditValueChanged
      TabOrder = 10
      Width = 100
    end
  end
  object pnlContactsServices: TPanel [6]
    Left = 0
    Top = 451
    Width = 1091
    Height = 197
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 6
    ExplicitTop = 461
    object pnlServices: TJvCaptionPanel
      Left = 883
      Top = 0
      Width = 208
      Height = 197
      Align = alRight
      Buttons = []
      Caption = 'Services'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 18
        Top = 21
        Caption = 'Final Touch-Up && Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 0
      end
      object cbTrashPickup: TcxDBCheckBox
        Left = 24
        Top = 41
        Caption = 'Knobs && Pulls (Drill && Install)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 71
        Top = 62
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 10
        Top = 83
        Caption = 'Integrated App Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 3
      end
      object cxDBCheckBox3: TcxDBCheckBox
        Left = 13
        Top = 104
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 4
      end
      object cxDBCheckBox4: TcxDBCheckBox
        Left = 30
        Top = 125
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 5
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 37
        Top = 146
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 6
      end
      object cxDBCheckBox6: TcxDBCheckBox
        Left = 82
        Top = 167
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 7
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 883
      Height = 197
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 875
        Height = 166
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          DataController.KeyFieldNames = 'ID'
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = frmDeliverySchedule.styOddRow
          object tvJobContactsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvJobContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvJobContactsRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 106
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 102
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 99
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 208
          end
          object tvJobContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvJobContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsSort: TcxGridDBColumn
            DataBinding.FieldName = 'Sort'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 33
          end
        end
        object lvJobContacts: TcxGridLevel
          GridView = tvJobContacts
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 562
    Top = 65530
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 596
    Top = 65528
  end
  inherited tmrCheckUpdate: TTimer
    Left = 628
    Top = 65532
  end
  object spUpdateWODeliveryStages: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateWODeliveryStages;1'
    Parameters = <>
    Prepared = True
    Left = 268
    Top = 4
  end
  object spUpdateDaysBetweenStart: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateDaysBetweenStart;1'
    Parameters = <>
    Prepared = True
    Left = 368
    Top = 4
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 552
    Top = 115
  end
  object qryInstallServices: TADOQuery
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'jobid'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM JobServices'
      'WHERE JobID = :jobid')
    Left = 292
    Top = 158
  end
  object dsInstallServices: TDataSource
    DataSet = qryInstallServices
    Left = 290
    Top = 214
  end
  object srProductLines: TcxStyleRepository
    Left = 232
    Top = 152
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLines;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 400451
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = True
      end>
    Left = 232
    Top = 105
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 200
    Top = 209
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 88
    Top = 580
  end
  object qryJobContacts: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 88
    Top = 532
  end
  object pmClearContacts: TPopupMenu
    Left = 296
    Top = 553
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmDeliverySchedule.dbMPCS
    Parameters = <>
    Left = 216
    Top = 559
  end
  object dsScorecards: TDataSource
    DataSet = datScorecards
    Left = 948
    Top = 168
  end
  object qryCalendar: TADOQuery
    Connection = dmDeliverySchedule.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 632
    Top = 306
  end
  object cmdUpdateWorkorder: TADOCommand
    Connection = dmDeliverySchedule.dbMPCS
    Parameters = <>
    Left = 688
    Top = 338
  end
  object qryWorkorders: TADOQuery
    Connection = dmDeliverySchedule.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 696
    Top = 394
  end
  object datInsertWorkorder: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID'#13#10'DECLARE @COMMITDELIVERY DATETIME = :CommittedDate'#13#10'DECLARE @' +
      'COMMITINSTALL DATETIME = :CommitInstall'#13#10#13#10#13#10'DECLARE @ID INT '#13#10#13 +
      #10'INSERT INTO Workorders'#13#10'   (JobID,'#13#10'    Type,'#13#10'    Target_Shop_' +
      'Complete,'#13#10'    WO_Commit_Delivery,'#13#10'    WO_Commit_Install,'#13#10'    ' +
      'WO_LoggedInBy, '#13#10#9'WO_LoggedInDate) '#13#10'VALUES'#13#10#9'(@JOBID,'#13#10#9' '#39'Deliv' +
      'ery'#39','#13#10#9' @COMMITDELIVERY,'#13#10#9' @COMMITINSTALL,'#13#10#9' '#39'1/1/1900'#39','#13#10#9' @' +
      'USERID,'#13#10#9' GETDATE())'#13#10#13#10'SET @ID = @@IDENTITY'#13#10#13#10'SELECT @ID AS W' +
      'OID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'CommittedDate'
        Size = -1
        Value = Null
      end
      item
        Name = 'CommitInstall'
        Size = -1
        Value = Null
      end>
    Left = 696
    Top = 283
  end
  object datScorecards: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    OnNewRecord = datScorecardsNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',KeyID'#13#10#9',Type'#13#10#9',Complete'#13#10#9',CompletePercent'#13#10#9',Sco' +
      're_LoggedInBy'#13#10#9',Score_LoggedInDate'#13#10#9',Check_Sales'#13#10#9',Check_Mfg'#13 +
      #10#9',Check_OS'#13#10#9',Percent_Sales'#13#10#9',Percent_Mfg'#13#10#9',Percent_OS'#13#10#9',Mis' +
      'sing_Items'#13#10#9',Missing_Comments'#13#10#9',Missing_Reasons'#13#10'FROM dbo.Scor' +
      'ecards'#13#10'WHERE KeyID = :JobID AND  (Type LIKE '#39'Delivery'#39')'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 916
    Top = 167
  end
  object cmdCompanyErrors: TADOCommand
    Connection = dmDeliverySchedule.dbMPCS
    Parameters = <>
    Left = 520
    Top = 543
  end
  object qryAssignedTo: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT FirstName AS svc_CompletedBy'#13#10'FROM _dmJobHoursInstallers ' +
      'I'#13#10#9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.Badge' +
      'Number'#13#10'WHERE ISNULL(I.InstallSupervisor,0) = 1'#13#10'ORDER BY FullNa' +
      'me'
    Parameters = <>
    Left = 1016
    Top = 313
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 1016
    Top = 368
  end
end
