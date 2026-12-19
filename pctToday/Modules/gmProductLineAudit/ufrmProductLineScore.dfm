object frmProductLineScore: TfrmProductLineScore
  Left = 0
  Top = 0
  Caption = 'Product Line Audit'
  ClientHeight = 783
  ClientWidth = 1017
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1017
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label11: TLabel
      Left = 654
      Top = 14
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Audit Exempt'
    end
    object Label12: TLabel
      Left = 756
      Top = 14
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label13: TLabel
      Left = 888
      Top = 14
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label14: TLabel
      Left = 276
      Top = 14
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Email'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = ButtonImageList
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
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnEmail: TToolButton
        Left = 94
        Top = 0
        Caption = 'Email'
        ImageIndex = 11
        OnClick = btnEmailClick
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnShowAll: TToolButton
        Left = 141
        Top = 0
        Hint = 'Show All'
        Caption = 'Show All'
        ImageIndex = 12
        Style = tbsCheck
        OnClick = btnShowAllClick
      end
    end
    object cbExempt: TcxCheckBox
      Left = 724
      Top = 12
      Style.TransparentBorder = False
      TabOrder = 1
      OnClick = cbExemptClick
    end
    object edtExemptDate: TcxDBDateEdit
      Left = 785
      Top = 11
      DataBinding.DataField = 'ExemptDate'
      DataBinding.DataSource = dsExempt
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 81
    end
    object edtExemptBy: TcxDBTextEdit
      Left = 906
      Top = 11
      DataBinding.DataField = 'ExemptBy'
      DataBinding.DataSource = dsExempt
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 70
    end
    object edtEmail: TcxTextEdit
      Left = 306
      Top = 11
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Text = 'edtEmail'
      Width = 300
    end
  end
  object pnlBid: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 1017
    Height = 210
    Align = alTop
    Buttons = []
    Caption = 'Bid (Read Only)'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdBid: TcxGrid
      Left = 1
      Top = 24
      Width = 1009
      Height = 179
      Align = alClient
      TabOrder = 0
      object tvBid: TcxGridDBTableView
        DataController.DataSource = dsBidTemplate
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Styles.Header = styBold
        object tvBidID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 39
        end
        object tvBidSortOrder: TcxGridDBColumn
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
          IsCaptionAssigned = True
        end
        object tvBidDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          Width = 240
        end
        object tvBidExplaination: TcxGridDBColumn
          DataBinding.FieldName = 'Explaination'
          Visible = False
          Width = 126
        end
        object tvBidStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvBidScore: TcxGridDBColumn
          DataBinding.FieldName = 'Score'
          PropertiesClassName = 'TcxRadioGroupProperties'
          Properties.Columns = 3
          Properties.Items = <
            item
              Caption = 'Pass'
            end
            item
              Caption = 'Fail'
            end
            item
              Caption = 'Corrected'
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvBidScoreStylesGetContentStyle
          Width = 240
          IsCaptionAssigned = True
        end
        object tvBidLinkToDoc: TcxGridDBColumn
          Caption = 'Audit Doc Link'
          DataBinding.FieldName = 'LinkToDoc'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvBidLinkToDocGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
      end
      object lvBid: TcxGridLevel
        GridView = tvBid
      end
    end
  end
  object pnlFinalized: TJvCaptionPanel
    Left = 0
    Top = 573
    Width = 1017
    Height = 210
    Align = alClient
    Buttons = []
    Caption = 'Finalized (Read Only)'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdFinalized: TcxGrid
      Left = 1
      Top = 24
      Width = 1009
      Height = 179
      Align = alClient
      TabOrder = 0
      object tvFinalized: TcxGridDBTableView
        DataController.DataSource = dsFinalizedTemplate
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Styles.Header = styBold
        object tvFinalizedID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 39
        end
        object tvFinalizedSortOrder: TcxGridDBColumn
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
          IsCaptionAssigned = True
        end
        object tvFinalizedDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          Width = 240
        end
        object tvFinalizedExplaination: TcxGridDBColumn
          DataBinding.FieldName = 'Explaination'
          Visible = False
          Width = 126
        end
        object tvFinalizedStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvFinalizedScore: TcxGridDBColumn
          DataBinding.FieldName = 'Score'
          PropertiesClassName = 'TcxRadioGroupProperties'
          Properties.Columns = 3
          Properties.Items = <
            item
              Caption = 'Pass'
            end
            item
              Caption = 'Fail'
            end
            item
              Caption = 'Corrected'
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvBidScoreStylesGetContentStyle
          Width = 240
          IsCaptionAssigned = True
        end
        object tvFinalizedLinkToDoc: TcxGridDBColumn
          Caption = 'Audit Doc Link'
          DataBinding.FieldName = 'LinkToDoc'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvBidLinkToDocGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
      end
      object lvFinalized: TcxGridLevel
        GridView = tvFinalized
      end
    end
  end
  object pnlProductLineInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1017
    Height = 112
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label1: TLabel
      Left = 27
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label5: TLabel
      Left = 123
      Top = 24
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label2: TLabel
      Left = 195
      Top = 24
      Width = 25
      Height = 13
      Caption = 'Sales'
    end
    object Label3: TLabel
      Left = 28
      Top = 51
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label4: TLabel
      Left = 320
      Top = 24
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label6: TLabel
      Left = 3
      Top = 78
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label8: TLabel
      Left = 322
      Top = 51
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Address'
    end
    object Label9: TLabel
      Left = 334
      Top = 77
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
    end
    object Label10: TLabel
      Left = 496
      Top = 78
      Width = 14
      Height = 13
      Caption = 'Zip'
    end
    object btnJobFolderLink: TButton
      Left = 705
      Top = 63
      Width = 200
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 0
      OnClick = btnJobFolderLinkClick
    end
    object edtJobNum: TcxDBTextEdit
      Left = 61
      Top = 21
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 52
    end
    object edtPart: TcxDBTextEdit
      Left = 149
      Top = 21
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 36
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 226
      Top = 21
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 35
    end
    object edtJobName: TcxDBTextEdit
      Left = 61
      Top = 48
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 366
      Top = 21
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 226
    end
    object edtContractor: TcxDBTextEdit
      Left = 61
      Top = 75
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object btnInputForm: TButton
      Left = 705
      Top = 27
      Width = 199
      Height = 25
      Caption = 'Input Form'
      TabOrder = 7
      OnClick = btnInputFormClick
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 367
      Top = 48
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 69
    end
    object edtStreetName: TcxDBTextEdit
      Left = 442
      Top = 48
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 150
    end
    object edtState: TcxDBTextEdit
      Left = 367
      Top = 75
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 30
    end
    object edtZip: TcxDBTextEdit
      Left = 516
      Top = 75
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 76
    end
  end
  object pnlSold: TJvCaptionPanel
    Left = 0
    Top = 363
    Width = 1017
    Height = 210
    Align = alTop
    Buttons = []
    Caption = 'Sold (Read Only)'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object grdSold: TcxGrid
      Left = 1
      Top = 24
      Width = 1009
      Height = 179
      Align = alClient
      TabOrder = 0
      object tvSold: TcxGridDBTableView
        DataController.DataSource = dsSoldTemplate
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Styles.Header = styBold
        object tvSoldID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 39
        end
        object tvSoldSortOrder: TcxGridDBColumn
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
          IsCaptionAssigned = True
        end
        object tvSoldDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          Width = 240
        end
        object tvSoldExplaination: TcxGridDBColumn
          DataBinding.FieldName = 'Explaination'
          Visible = False
          Width = 126
        end
        object tvSoldStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvSoldScore: TcxGridDBColumn
          DataBinding.FieldName = 'Score'
          PropertiesClassName = 'TcxRadioGroupProperties'
          Properties.Columns = 3
          Properties.Items = <
            item
              Caption = 'Pass'
            end
            item
              Caption = 'Fail'
            end
            item
              Caption = 'Corrected'
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvBidScoreStylesGetContentStyle
          Width = 240
          IsCaptionAssigned = True
        end
        object tvSoldLinkToDoc: TcxGridDBColumn
          Caption = 'Audit Doc Link'
          DataBinding.FieldName = 'LinkToDoc'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvBidLinkToDocGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
      end
      object lvSold: TcxGridLevel
        GridView = tvSold
      end
    end
  end
  object qryBidTemplate: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductLineAuditTemplate'#13#10'WHERE Stage = '#39'Bid'#39' '#13#10 +
      #9'AND ProductLine = :ProductLine'#13#10#9'AND :BidSentDate BETWEEN Effec' +
      'tiveDate AND ISNULL(ClosedDate, '#39'12/31/2100'#39')'#13#10'ORDER BY SortOrde' +
      'r'#13#10
    Parameters = <
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = 'Cabinets'
      end
      item
        Name = 'BidSentDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44287d
      end>
    Left = 40
    Top = 256
  end
  object dspBidTemplate: TDataSetProvider
    DataSet = qryBidTemplate
    Left = 96
    Top = 272
  end
  object cdsBidTemplate: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBidTemplate'
    AfterPost = cdsBidTemplateAfterPost
    Left = 152
    Top = 288
    object cdsBidTemplateID: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object cdsBidTemplateDescription: TStringField
      FieldName = 'Description'
      Size = 150
    end
    object cdsBidTemplateExplaination: TMemoField
      FieldName = 'Explaination'
      BlobType = ftMemo
    end
    object cdsBidTemplateStage: TStringField
      FieldName = 'Stage'
    end
    object cdsBidTemplateSortOrder: TIntegerField
      FieldName = 'SortOrder'
    end
    object cdsBidTemplateScore: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'Score'
    end
    object cdsBidTemplateLinkToDoc: TStringField
      FieldName = 'LinkToDoc'
      Size = 250
    end
  end
  object dsBidTemplate: TDataSource
    DataSet = cdsBidTemplate
    Left = 208
    Top = 304
  end
  object InsAuditLog: TADOCommand
    CommandText = 
      'DECLARE @AUDITID INT = :AuditID'#13#10'DECLARE'#9'@JOBID INT = :JobID'#13#10'DE' +
      'CLARE'#9'@PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE'#9'@PRODUCTLINE ' +
      'VARCHAR(50) = :ProductLine'#13#10'DECLARE'#9'@STAGE VARCHAR(20) = :Stage'#13 +
      #10'DECLARE'#9'@SCORE VARCHAR(20) = :Score'#13#10'DECLARE'#9'@SCOREDBY VARCHAR(' +
      '50) = :ScoredBy'#13#10#13#10'INSERT INTO ProductLineAuditLog'#13#10'VALUES'#13#10#9'(@A' +
      'UDITID'#13#10#9',@JOBID'#13#10#9',@PRODUCTLINEID'#13#10#9',@PRODUCTLINE'#13#10#9',@STAGE'#13#10#9',' +
      '@SCORE'#13#10#9',GETDATE()'#13#10#9',@SCOREDBY)'#13#10
    Connection = dmProductLineAudit.adoMPCS
    Parameters = <
      item
        Name = 'AuditID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Stage'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Score'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ScoredBy'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 512
    Top = 560
  end
  object qryScore: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @AUDITID INT = :AuditID'#13#10'DECLARE'#9'@JOBID INT = :JobID'#13#10'DE' +
      'CLARE'#9'@PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE'#9'@PRODUCTLINE ' +
      'VARCHAR(50) = :ProductLine'#13#10'DECLARE'#9'@STAGE VARCHAR(20) = :Stage'#13 +
      #10#13#10'SELECT TOP 1 *'#13#10'FROM ProductLineAudit'#13#10'WHERE '#13#10'      AuditID ' +
      '= @AUDITID AND '#13#10'      JobID = @JOBID AND'#13#10'      ProductLineID =' +
      ' @PRODUCTLINEID AND'#13#10'      ProductLine = @PRODUCTLINE AND'#13#10'     ' +
      ' Stage = @STAGE'#13#10
    Parameters = <
      item
        Name = 'AuditID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Stage'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 264
    Top = 240
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 376
    Top = 280
  end
  object qrySoldTemplate: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductLineAuditTemplate'#13#10'WHERE Stage = '#39'Sold'#39' '#13 +
      #10#9'AND ProductLine = :ProductLine'#13#10#9'AND :SoldDate BETWEEN Effecti' +
      'veDate AND ISNULL(ClosedDate, '#39'12/31/2100'#39')'#13#10'ORDER BY SortOrder'
    Parameters = <
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'SoldDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 40
    Top = 408
  end
  object dspSoldTemplate: TDataSetProvider
    DataSet = qrySoldTemplate
    Left = 96
    Top = 424
  end
  object cdsSoldTemplate: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSoldTemplate'
    AfterPost = cdsBidTemplateAfterPost
    Left = 152
    Top = 440
    object IntegerField1: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object StringField1: TStringField
      FieldName = 'Description'
      Size = 150
    end
    object MemoField1: TMemoField
      FieldName = 'Explaination'
      BlobType = ftMemo
    end
    object StringField2: TStringField
      FieldName = 'Stage'
    end
    object IntegerField2: TIntegerField
      FieldName = 'SortOrder'
    end
    object StringField3: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'Score'
    end
    object cdsSoldTemplateLinkToDoc: TStringField
      FieldName = 'LinkToDoc'
      Size = 250
    end
  end
  object dsSoldTemplate: TDataSource
    DataSet = cdsSoldTemplate
    Left = 208
    Top = 456
  end
  object qryFinalizedTemplate: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductLineAuditTemplate'#13#10'WHERE Stage = '#39'Finaliz' +
      'ed'#39#13#10#9'AND ProductLine = :ProductLine'#13#10#9'AND :FinalizedDate BETWEE' +
      'N EffectiveDate AND ISNULL(ClosedDate, '#39'12/31/2100'#39')'#13#10'ORDER BY S' +
      'ortOrder'#13#10
    Parameters = <
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'FinalizedDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 48
    Top = 568
  end
  object dspFinalizedTemplate: TDataSetProvider
    DataSet = qryFinalizedTemplate
    Left = 120
    Top = 584
  end
  object cdsFinalizedTemplate: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFinalizedTemplate'
    AfterPost = cdsBidTemplateAfterPost
    Left = 192
    Top = 600
    object IntegerField3: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object StringField4: TStringField
      FieldName = 'Description'
      Size = 150
    end
    object MemoField2: TMemoField
      FieldName = 'Explaination'
      BlobType = ftMemo
    end
    object StringField5: TStringField
      FieldName = 'Stage'
    end
    object IntegerField4: TIntegerField
      FieldName = 'SortOrder'
    end
    object StringField6: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'Score'
    end
    object cdsFinalizedTemplateLinkToDoc: TStringField
      FieldName = 'LinkToDoc'
      Size = 250
    end
  end
  object dsFinalizedTemplate: TDataSource
    DataSet = cdsFinalizedTemplate
    Left = 272
    Top = 616
  end
  object mScores: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 328
    Top = 417
    object mScoresID: TIntegerField
      FieldName = 'ID'
    end
    object mScoresStage: TStringField
      FieldName = 'Stage'
    end
    object mScoresScore: TStringField
      FieldName = 'Score'
    end
  end
  object alDB: TActionList
    Images = ButtonImageList
    OnUpdate = alDBUpdate
    Left = 328
    Top = 264
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 9
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 8
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object ButtonImageList: TImageList
    Height = 32
    Width = 32
    Left = 626
    Top = 108
    Bitmap = {
      494C01010D00B000040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000008000000001002000000000000000
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFD18CFFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFFD18CFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2E5EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3C6BFFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2052FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2E5EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3C6BFFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2052FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2E5EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3C6BFFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2052FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2E5EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3C6BFFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2052FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052
      FFFF2052FFFF1C4EFFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF2E5EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1
      FFFF79B1FFFF6EA3FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6
      FFFF85BFFFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3C6BFFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDB
      FFFF8BC6FFFF79B1FFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FF3867FFFF3C6B
      FFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6B
      FFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6B
      FFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6B
      FFFF3867FFFF2E5EFFFFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FFFF9C0AFFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FFFFB553FFF48E
      00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
      00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
      00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
      00FFF48E00FFFB9500FFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9900FFFFC074FFEB85
      00FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
      00FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
      00FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
      00FFEB8500FFF79100FFFF9900FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFB13EFFFFCC99FFFFCC
      99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
      99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
      99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
      99FFFFC074FFFFAD3DFFFFB13EFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFB13EFFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
      00FFFF9900FFFFB13EFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000602F60000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000602F6000602F6000902F6000602F
      6000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000AF77
      6600AF6E6600AF6E6600AF6E6600AF6E6600AF6E6600AF6E6600AF6E6600AF6E
      6600AF6E6600AC6C6400AA696200A7665F00A5645D00A1605A009F5D58009D5A
      56009A5854009855520095524F00924F4D00904D4B008E4A49008B4747008945
      4500894545000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000602F6000602F6000906090009060900060606000602F
      6000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000AF77
      6700EBD7AF00FFCC9C00FFCC9C00FFCC9C00FFCC9C00FFCC9C00FFCC9C00FFCC
      9C00FFCC9C00FCC79700F8BF8F00F3B68700EFAD7F00EAA57700E69D6F00E193
      6700DD8B5F00D8835800D47B5100CF744A00CB6C4300C6643C00C25D3600C25D
      36008A46460000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000602F
      6000602F600090609000DFDFDF00DFDFDF00DFDFDF00AFAFAF00707070008080
      8000902F6000602F600000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B17A
      6A00AF6E6600FFF6EB00FFF6EB00FFF4EA00FEEEE100FCE9D700FCE2CE00FBDC
      C500FAD5BB00F8CFB200F8C9A900F7C2A000F6BC9800F4B68F00F3B08700F3AA
      7F00F2A47600F09F6E00EF996600E6814B00E6814B00D7724100CF693D008C49
      48008E4A490000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000602F60009060
      900090609000BFBFBF00DFDFDF00BFBFBF00A09F9F0090609000902F60007070
      70007F7F7F00902F600000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B47D
      6D00FAD4BA00AF6E6600FFF6EB00FFF6EB00FFF4EA00FEEEE100FCE9D700FCE2
      CE00FBDCC500FAD5BB00F8CFB200F8C9A900F7C2A000F6BC9800F4B68F00F3B0
      8700F3AA7F00F2A47600F09F6E00EF996600EF935E00E6814B0089454500C25D
      3600914E4C0000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000602F6000602F600090609000DFDF
      DF00DFDFDF00DFDFDF00A09F9F0090609000902F6000902F6000902F6000902F
      60007F7F7F007F7F7F00602F6000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B580
      7000FBDAC200FAD4BA00AF6E6600FFF6EB00FFF6EB00FFF4EA00FEEEE100FCE9
      D700FCE2CE00FBDCC500FAD5BB00F8CFB200F8C9A900F7C2A000F6BC9800F4B6
      8F00F3B08700F3AA7F00F2A47600F09F6E00EF9966008B484700E6814B00C766
      3E0095524F000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000602F6000602F60009060900090609000DFDFDF00DFDF
      DF00BFBFBF00A09F9F00902F6000902F6000902F6000902F6000902F6000902F
      60005F5F5F007F7F7F00602F6000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B782
      7500FBE1CC00FBDAC200FAD4BA00AF6E6600FFF6EB00FFF6EB00FFF4EA00FEEE
      E100FCE9D700FCE2CE00FBDCC500FAD5BB00F8CFB200F8C9A900F7C2A000F6BC
      9800F4B68F00F3B08700F3AA7F00F2A47600904C4B00F0935B00E6814B00D076
      4C00995653000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000602F60009060900090609000DFDFDF00DFDFDF00D0D0D000A09F
      9F0090609000902F6000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000707070005F5F5F00602F60000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BA86
      7800FCE9D900FBE1CC00FBDAC200FAD4BA00AF6E6600FFF6EB00FFF6EB00FFF4
      EA00FEEEE100FCE9D700FCE2CE00FBDCC500FAD5BB00F8CFB200F8C9A900F7C2
      A000F6BC9800F4B68F00F3B0870093514E00F4A67300F29D6700F0935B00D986
      5A009D5A56000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000602F6000602F6000BFBFBF00DFDFDF00DFDFDF00BFBFBF0090609000902F
      6000902F6000902F6000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F600080808000902F6000602F600000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BB88
      7B00FEF2E600FCE9D900FBE1CC00FBDAC200FAD4BA00AF6E6600FFF6EB00FFF6
      EB00FFF4EA00FEEEE100FCE9D700FCE2CE00FBDCC500FAD5BB00F8CFB200F8C9
      A900F7C2A000F6BC980098555200F8C09000F7B28000F4A67300F29D6700E297
      6A00A05E59000000000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000000000
      0000602F60002F002F00DFDFDF00D0D0D000A09F9F0090609000902F6000902F
      6000902F6000902F6000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000707070007F7F7F00902F6000602F6000000000000000
      000000000000000000000000000000000000000000000000000000000000BD8B
      8000FFF6EB00FEF2E600FCE9D900FBE1CC00FBDAC200FAD4BA00AF6E6600FFF6
      EB00FFF6EB00FFF4EA00FEEEE100FCE9D700FCE2CE00FBDCC500FAD5BB00F8CF
      B200F8C9A9009C595500F8C09000FECFA300F8C09000F7B28000F4A67300EBA7
      7900A5645D000000000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000602F60002F002F00A09F9F0090609000902F6000902F6000902F6000902F
      6000902F600090609000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F60005F5F5F00707070007F7F7F00902F6000000000000000
      000000000000000000000000000000000000000000000000000000000000BF8E
      8300FFF6EB00FFF6EB00FEF2E600FCE9D900FBE1CC00FAD4BA00AF776600AF6E
      6600FFF6EB00FFF6EB00FFF4EA00FEEEE100FCE9D700FCE2CE00FBDCC500FAD5
      BB009F5D5800AF6E6600F8C09000FFD5AB00FECFA300F8C09000F7B28000F4B8
      8900A96860000000000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      0000602F60002F002F00902F6000902F6000902F6000902F6000902F6000902F
      6000808080002FFFFF0090609000902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000902F6000606060007F7F7F007F7F7F00000000000000
      000000000000000000000000000000000000000000000000000000000000C191
      8700FFF6EB00FFF6EB00FFF6EB00FEF2E600FAD4BA00B47E6E00F7F3F000EDE2
      DA00AF6E6600FCE9D700FFF6EB00FFF4EA00FEEEE100FCE9D700FBDCC500A462
      5C00D7C2B600E3D7CF00AF6E6600F8C09000FFD5AB00FECFA300F8C09000F4B8
      8900AC6C64000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000602F6000902F6000902F6000902F6000902F6000902F6000902F6000902F
      60006090CF002FFFFF009090CF00902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000902F6000902F6000606060007F7F7F00602F60000000
      000000000000000000000000000000000000000000000000000000000000C292
      8900FFF6EB00FFF6EB00FFF6EB00FAD4BA00BA877900FBF8F700F8F6F400F7F3
      F000EDE2DA00BB887B00BB887B00BA847900B47A7000AD706800AA696200D7C2
      B600E7DDD700E6D9D300E3D7CF00AF6E6600F8C09000FFD5AB00FECFA300F4B8
      8900AF6E66000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      0000CF609000902F9000902F6000902F6000902F6000902F6000902F6000902F
      6000902F600090609000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000902F6000902F6000902F6000707070005F5F5F00602F
      600000000000000000000000000000000000000000000000000000000000C292
      8900FFF6EB00FFF6EB00FADAC200C0908600FEFEFE00FCFBFA00FBF8F700F8F6
      F400F7F3F000F4F0EE00F3EEEA00F2EBE700EFE9E500EEE6E100EBE3DE00EAE1
      DC00E9DED900E7DDD700E6D9D300E3D7CF00AF6E6600F8C09000FFD5AB00F4B8
      8900AF6E66000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000902F9000902F9000902F6000902F6000902F6000902F
      6000902F6000902F60009060900060FFFF002FFFFF0060FFFF00808080009060
      9000902F6000902F6000902F6000902F6000902F6000902F6000707070007F7F
      7F00602F6000000000000000000000000000000000000000000000000000C292
      8900FFF6EB00FBE1CC00C2928900FFFFFF00FFFFFF00D7B8AF00D7B8AF00D7B8
      AF00D7B8AF00D5B6AC00D4B4A900D3B0A500D0ADA100CFAB9F00CEA79C00CCA5
      9800CBA39500C9A09200C99F9100E6D9D300E3D7CF00AF6E6600F8C09000FFD5
      AB00AF6E66000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000CF609000902F9000902F9000902F6000902F6000902F
      6000902F6000902F6000902F6000906090009090CF0060CFCF0060FFFF002FFF
      FF004FCFFF0060CFCF00902F6000902F6000902F6000902F6000902F60007F7F
      7F00902F6000602F60000000000000000000000000000000000000000000C292
      8900FBE1CC00C292890063D4FE00FFFFFF00FFFFFF00FFFFFF00FEFEFE00FCFB
      FA00FBF8F700F8F6F400F7F3F000F4F0EE00F3EEEA00F2EBE700EFE9E500EEE6
      E100EBE3DE00EAE1DC00E9DED900E7DDD700E6D9D3000F6EAD00AF6E6600F8C0
      9000AF6E66000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000CF609000902F9000902F9000902F6000902F
      6000902F6000902F6000902F6000902F6000902F6000902F6000902F90008080
      800060FFFF002FFFFF00902F6000902F6000902F6000902F6000902F60006060
      60007F7F7F00902F60000000000000000000000000000000000000000000C292
      8900C292890099E5FF0063D4FE00FFFFFF00FFFFFF00D7B8AF00D7B8AF00D7B8
      AF00FCFBFA00FBF8F700F8F6F400F7F3F000F4F0EE00F3EEEA00F2EBE700EFE9
      E500EEE6E100EBE3DE00EAE1DC00E9DED900E7DDD7000F6EAD001282CF00AF6E
      6600AF6E66000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CF609000902F9000902F6000902F
      6000902F6000902F6000902F6000902F6000902F6000902F6000902F6000902F
      6000906090002FFFFF0090606000902F6000902F6000902F6000902F6000902F
      600060606000000000000000000000000000000000000000000000000000C292
      8900C9F0FF00A3E7FF0063D4FE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FCFBFA00FBF8F700F8F6F400F7F3F000F4F0EE00F3EEEA00F2EB
      E700EFE9E500EEE6E100EBE3DE00EAE1DC00E9DED9000F6EAD001684D1001282
      CF00AF6E66000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CF609000902F9000902F
      6000902F6000902F6000902F60009060900090609000902F6000902F6000902F
      6000906090002FFFFF00902F6000902F6000902F6000902F6000902F6000902F
      6000902F60000000000000000000000000000000000000000000000000000000
      0000C2928900C9F0FF0063D4FE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FEFEFE00FCFBFA00FBF8F700F8F6F400F7F3F000F4F0EE00F3EE
      EA00F2EBE700EFE9E500EEE6E100EBE3DE00EAE1DC000F6EAD001988D5009C66
      6600000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000902F9000902F
      9000902F6000902F6000902F90004FCFFF002FFFFF006090CF00808080009090
      CF002FFFFF0060FFFF00902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F900000000000000000000000000000000000000000000000
      000000000000C292890063D4FE0028B2FF0028B2FF0028B2FF0028B2FF0028B2
      FF0028B2FF0028B2FF0027ADF80024A6F20022A0EB001F9AE3001D95DD001B8F
      D5001989CF001783C900157EC1001378BB001173B5001172B4009E6866000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CF609000902F
      9000902F9000902F6000902F60009060900060CFCF002FFFFF002FFFFF002FFF
      FF0060909000902F6000902F6000902F6000902F6000902F6000902F6000902F
      6000902F9000902F900000000000000000000000000000000000000000000000
      00000000000000000000C2928900C9F0FF00A3E7FF0099E5FF0090E2FF0086E0
      FF007DDDFF0074DAFF006AD8FF0063D4FE005CCEFA0055C6F6004FC0F30049BA
      EF0043B4ED003DADEA0037A9E60032A3E3002D9DE100A36C6600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CF60
      9000902F9000902F9000902F6000902F6000902F600090609000906090009060
      9000902F6000902F6000902F6000902F6000902F6000902F6000902F9000902F
      9000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C2928900C9F0FF00A3E7FF0099E5FF0090E2
      FF0086E0FF007DDDFF0074DAFF006AD8FF0063D4FE005CCEFA0055C6F6004FC0
      F30049BAEF0043B4ED003DADEA0037A9E600A770660000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C6000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CF609000902F9000902F6000902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000902F6000902F6000902F9000902F9000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C2928900C9F0FF00A3E7FF0099E5
      FF0090E2FF0086E0FF007DDDFF0074DAFF006AD8FF0063D4FE005CCEFA0055C6
      F6004FC0F30049BAEF0043B4ED00AC7566000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CF609000902F9000902F6000902F6000902F6000902F6000902F
      6000902F6000902F6000902F9000902F90000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C2928900C9F0FF00A3E7
      FF0099E5FF0090E2FF0086E0FF007DDDFF0074DAFF006AD8FF0063D4FE005CCE
      FA0055C6F6004FC0F300AF776600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000902F9000902F9000902F6000902F6000902F6000902F
      6000902F9000902F900000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C2928900C9F0
      FF00A3E7FF0099E5FF0090E2FF0086E0FF007DDDFF0074DAFF006AD8FF0063D4
      FE005CCEFA00AF77660000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CF609000902F9000902F9000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C292
      8900C9F0FF00C9F0FF00C9F0FF00C2EFFF00BAEDFF00B1EBFF00A9E9FF00A3E7
      FF00AF7766000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C2928900C2928900C2928900C08F8300BB887B00B6817300B17B6B00B17B
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200A5847B008C8484006363630063636300636363006363
      63006363630063636300636363006363630063636300636363008C848400A58C
      84007B5A4A007B5A4A007B5A4A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFF7EF005A5A5A00DEDEDE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6DE00F7FFFF00FFFFFF00FFFFFF00FFFFFF0073737300F7EF
      DE00F7D6BD00F7DEBD007B5A4A00000000000000000000000000000000000000
      00000000000000000000B5521000AD4A0800A5420800A5420800A5420800A542
      0800A5420800A5421000A5421000BD5218000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00B55A2100AD948400C6C6CE00FFFFFF00FFFFFF00FFFFFF0073737300FFF7
      EF00FFEFDE00F7DEC6007B5A4A00000000000000000000000000000000000000
      00000000000000000000AD420000DE8C2900D67B1800D6730800CE6B0800CE6B
      0000C6630000BD630000AD520000BD4A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C0000FF9C
      0000FFE7AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00E7CE
      BD0094210000A5390000ADB5BD00E7E7E700FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7DECE007B5A4A00000000000000000000000000000000000000
      00000000000000000000AD4A0000DE8C3900DE9C5200D6731000D6731000D673
      0800D66B0800D66B0000AD520000C65210000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0800FFCE8C00F7BD
      8C00FF9C0000FFE7AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00FFFFFF00A539
      0000A5390000A5310000AD6B4A00ADB5BD00FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7E7CE007B5A4A00000000000000000000000000000000000000
      00000000000000000000B54A0000DE944200E79C5200D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE5A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF9C0800FFC68400FFCE9C00FFCE
      9C00E7AD7300FF9C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00BD734A00A531
      0000A5390000A5390000AD310000A59C9400B5BDBD00FFFFFF0073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00000000000000000000BD5A0000E7944200E79C5A00D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF9C0800FFC67B00FFCE9C00FFC68C00FFC6
      8C00FFC68C00D69C6300FF9C0800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEE7E700DEBDA5009C290000A531
      0000AD735200AD390000AD390000AD4A0000A5ADB500D6D6D6007B7B7B00FFFF
      F700FFF7EF00F7E7D6007B5A4A00000000000000000000000000000000000000
      00000000000000000000B5630000E7944A00E7A55A00DE7B2100D67B2100D67B
      1800D67B1800D67B1800AD5A1000D66310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C0800FFBD7B00FFCE9C00FFC68C00FFBD8400F7BD
      8400FFBD8400F7BD8400CE945200FF9408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000084635200846352008463
      4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
      4A007B5A4A008C635200FFFFFF0063636300CEC6C600A5310000AD390000A542
      0800DEEFFF00D6A58400AD390000AD420000AD6B3900A5ADB50073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00000000000000000000BD630000E79C5200E7A56300DE842100DE842900DE7B
      2100D67B2100D67B1800AD631000D66B100000000000000000000021E7000021
      E7000021DE000018D6000018D6000018CE000010C6000010BD000010BD000008
      B5000008AD000000A5000000A500000000000000000000000000000000000000
      000000000000FF9C0800FFBD7300FFC69400FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57B00E7AD7300C68C4A00F78C080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000084635200FFE7D600F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DEC600F7DE
      C600F7DEC600946B5200FFFFFF0063636300AD420000AD390000AD390000BDBD
      B500F7F7FF00F7FFFF00BD632100AD420000B5420000A58C7B005A5A5A00FFF7
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00000000000000000000DE6B0800E79C5A00E7AD6B00DE842900DE842900DE84
      2900DE842900DE842100AD631800DE6B100000000000000000000029EF00186B
      F700185AF700185AF7001052F700104AF7000842F7000842F7000039F7000031
      F7000029F7000029F7000000A500000000000000000000000000000000000000
      0000FF941000FFBD6B00FFC68C00F7BD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300D69C6300CE8C4200F78C0800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700946B5200FFFFFF0094421000AD420000B542000094735A00C6CE
      CE00BDBDBD00BDC6C600BDBDBD00B5420000B54A0000BD4A000052525200CEC6
      C600FFFFF700F7E7D600845A4A00000000000000000000000000000000000000
      00000000000000000000E76B0800E7A55A00EFAD7300DE8C3100DE8C3100DE84
      3100DE842900DE842900AD632100DE73100000000000000000000029EF00298C
      FF00217BFF00186BFF00186BFF001063FF00105AFF000852FF00084AFF000039
      FF000031FF000029F7000008AD0000000000000000000000000000000000FF9C
      1000FFBD7B00FFD6B500FFD6B500FFDEBD00FFCEA500F7B57300F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00CE945A00BD845A00C68C4200EF8408000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7E700946B5A00FFFFFF00CE845200B54A00008C4A18005A5A63005A5A
      5A005A5A5A005A5A5A005A6363008C634200BD4A0000BD520000C6631800ADAD
      A500D6D6CE00F7EFDE0084634A00000000000000000000000000000000000000
      00000000000000000000E7730800E7A56300EFB57B00E78C3900DE8C3900DE8C
      3100DE8C3100DE843100AD6B2100E773100000000000000000000029F700298C
      FF00298CFF002184FF00217BFF00217BFF002173FF00186BFF00186BFF001863
      FF00105AFF000839F7000008AD00000000000000000000000000FF9C1000F78C
      0800F7941800F7941000EF8C0000F7BD8400F7CE9C00F7B56B00F7AD6B00EFAD
      6B00EFAD6B00EFAD6300BD844A00E7840000DE7B0800DE7B1000DE7B0000E784
      0800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C0000000000000000000000000000000000000000008C635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00946B5A00FFFFFF00DEAD8C00CE7B4200F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DE945A00BD520000C6520000CE7B
      3100B5ADAD00DED6C60094736300000000000000000000000000000000000000
      00000000000000000000EF7B1000EFAD6300EFB57B00E7943900E7944200DE8C
      3900DE8C3900E78C3100B56B2900E773100000000000000000000031FF000029
      F7000029EF000021EF000021E7000021DE000018D6000018D6000018CE000010
      C6000010C6000010BD000008B500000000000000000000000000000000000000
      00000000000000000000F78C1800F7BD8400F7C69C00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300BD844A00EF8410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFEFDE00FFFFF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFF7EF00CE732900BD520000C65A
      0000CE844200B5ADA50094736B00000000000000000000000000000000000000
      00000000000000000000F77B1000EFAD6B00EFBD8400E7944200E7944200E794
      4200E7943900E78C3900B5732900EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF942100F7BD8400F7C69400EFAD6300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFE7D600C6631000C65A
      0000CE630000CE844A008C7B7300000000000000000000000000000000000000
      00000000000000000000F7841000EFAD7300EFBD8C00E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C2100F7BD7B00F7C69400EFA55A00EFA55A00EFA5
      5A00EF9C5200E79C5200B57B3900FF8C18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00E7DED600DECEC600E7D6CE00E7D6D600EFC69C00C663
      0000C65A0000CE6B18009C948C00000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57300EFC68C00E79C4A00E79C5200E79C
      4A00E79C4A00E79C4A00AD733100F77B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF942100EFB57B00F7BD8C00EFA55200EFA55200E79C
      5200E79C5200E79C4A00B57B3900F78C18000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700FFF7F7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDA59400A5847300A58C7B00A5846B00BDA59400E7A5
      6300CE630000D6731000BDBDBD00000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57B00F7C69400EF9C5200EFA55200E79C
      5200E79C5200E79C4A00B5733900F78410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C2100EFB57300EFBD8400E79C4A00E79C5200E79C
      4A00E7944A00E7944A00B5733100F78C18000000000000000000000000000000
      000000000000000000000094000031CE5A0031CE5A0018B53100009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00DEC6
      A500E79C5A00EF84210000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD7B00F7C69C00EFA55A00EFA55A00EFA5
      5A00EF9C5200EF9C5200B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C2100EFAD7300EFBD8400E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF8418000000000000000000000000000000
      000000000000000000000094000052EF94004AEF8C0029C65200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C84
      7300FFFFF700FFC6940000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD8400F7CEA500EFA56300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841800EFAD6B00EFB57B00E7944200E7944200E794
      4200E7943900DE8C3900B5732900EF7B18000000000000000000000000000000
      000000000000000000000094000052EF8C004AE7840029C64A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7F700F7E7DE008463
      52000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A58473000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C1000F7BD8C00F7CEAD00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300B5844A00EF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF841800EFAD6B00EFB57300E7943900E7943900DE8C
      3900DE8C3900DE8C3100B56B2100E77B18000000000000000000009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7F700F7E7D6008463
      4A0000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300000000000000
      0000000000000000000000000000000000000000000000000000FF940800F78C
      0800F7940800F78C0000EF840000F7BD7B00F7BD8400F7B57300F7AD6B00EFAD
      6B00EFAD6B00EFAD6300B57B4A00E77B0000DE7B0000DE7B0800DE7B0000E77B
      0000FFD6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1800E7A56300EFAD7300DE8C3900DE8C3900DE8C
      3100DE8C3100DE843100B56B2100E77B210000000000000000000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500A57B5A00A584730000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF94
      0000FFC68C00FFD6BD00FFCEA500F7BD7B00F7BD7B00F7B57B00F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00D69C6300E7A56B00EFA55A00EF840000FFDE
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7731000E7A56300E7AD6B00DE8C3100DE8C3100DE84
      3100DE842900DE842900AD631800DE73210000000000000000000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DED600DECE
      C600E7D6CE009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5948C00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF940000FFCE9C00FFDEC600FFBD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300F7B57300EFAD6300EF840000FFDEA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE731000E7A55A00E7A56B00DE842900DE842900DE84
      2900DE842100DE7B2100AD631800DE7321000000000000000000009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      840000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA59400A584
      7300A58C7B009C735A009C735A009C735A009C735A009C735A009C6B5A00946B
      5A00946B5A00946B5A00AD948400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFE7AD00FF940000FFCE9C00FFDEC600FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57300F7B57B00F7B56B00F78C0000FFDE9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B1000E79C5200E7A56300DE842100DE842900D67B
      2100D67B2100D67B2100AD631000DE7321000000000000000000009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5AD00C6AD
      9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFE7AD00FF9C0000FFCE9C00FFDEC600FFC68C00FFBD8400F7BD
      8400F7BD7B00F7BD8400F7B57300FF940000FFDE9C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6631000E79C5200E79C5A00DE7B2100D67B2100D67B
      1800D67B1800D6731800AD5A1000D66B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF78C0029CE4A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500BDA5
      8C00F7DEBD00F7CE9400C69C6B009C7B73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFE7A500FF9C0000FFD6A500FFDEC600FFC68C00FFC6
      8400FFC68C00F7BD8400FF940000FFDE9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE5A0800DE944A00E79C5200D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF7940031CE5200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CEC600B58C
      7300F7D69C00CE9C6B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFE7A500FF9C0000FFD6AD00FFDEC600FFCE
      A500FFC68C00FF9C0000FFDE9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0800DE944200DE944A00D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE6321000000000000000000000000000000
      00000000000000000000009400006BFFAD0063FFA50039D65A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6BD00B594
      6B00CEA56B00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE79C00FF9C0000FFD6B500FFD6
      AD00FF9C0000FFDE940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD520800DE944200E7A56300DE843100D67B2100D66B
      0800CE6B0000CE6B0000AD520000C65A21000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500A57B
      5A00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFE79C00FF9C0800FFA5
      0800FFDE8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5520800D67B2100DE8C3900DE8C3900DE8C3900DE8C
      3100D67B2100D6731000B55A0000C65A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5948C00A584
      7300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFDE9400FFDE
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B56B2900B5521800AD4A1000AD4A1000AD4A1000A54A
      1000AD4A1800AD4A1800AD4A1800C66B31000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A009C735A009C73
      5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00AD9484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E7BD
      9400CE8C4A00BD632100B5521800AD522100BD6B4A00D6AD9C00000000000000
      00000000000000000000000000000000000000000000000000003139CE004A4A
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5007B7B7B0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFDEDE00DEBD
      BD00CEADAD00E7D6D600EF8C1000EFB57B00DEC6C600DEA56B00CE6B0800CE63
      0000CE731800D67B2900D67B2900CE732100BD5210009C390000AD5A31000000
      000000000000000000000000000000000000000000003942CE001029D600184A
      FF000000A5008C8CD6000000000000000000000000000008B5000008AD000000
      9C00A5ADEF00EFEFEF007B7B7B009C9C9C00ADADAD009C9C9C006B6B6B009494
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F7F7F700C6C6C6000000000000000000F7F7F700A5A5A500CECE
      CE00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000494D58006364
      65003B3B3B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFEFEF00EFBDBD00D6A5A500DEADAD00DEAD
      AD00DEA5A500EFDEDE00F7941000EF840000E78C2100DE730000E7943900EFAD
      6300EFA56300EFA55A00DE8C3900C6631000AD4A0000AD420000BD633100D6A5
      8C0000000000000000000000000000000000000000000808A5002152F7002163
      FF00215AFF000818BD004242AD00000000000000AD001042EF00104AFF00084A
      FF000000A500BDBDBD00E7E7E700DEDEDE00B5B5B500949494006B6B6B008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CECE
      CE008C8C8C00DEDEDE00E7E7E7009494940084848400B5B5B500EFEFEF00A5A5
      A5009494940084848400BDBDBD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B09786004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E
      1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E
      1C004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C000B264500243B7500494D
      5800636465003B3B3B0000000000000000000000000000000000000000000000
      00000000000000000000E7CECE00E7BDBD00F7CECE00F7CECE00EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000F79C2900EF840000F7B56B00F7B57B00F7B5
      7300EFAD6B00D67B1800C65A0000CE7B3100CE947B00CEB5AD00EFEFEF000000
      000000000000000000000000000000000000000000008484D6000821CE002963
      FF00215AFF00215AFF000821C60000009C001042EF00104AFF00104AFF001042
      EF000010B500DEDEDE00FFFFFF00CECECE00B5B5B50094949400636363008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00D6D6D6009494
      9400D6D6D600F7F7F700DEDEDE00B5B5B500B5B5B500E7E7E700E7E7E700A5A5
      A500A5A5A500949494007B7B7B00B5B5B500EFEFEF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B1988700EAE0DA00A48B7A00A48B7A00A48B7A00A48B7A00A48B
      7A00A48B7A00A48B7A00A48B7A00A48B7A00A48B7A00A48B7A00A48B7A00A48B
      7A00A48B7A00A48B7A00A48B7A00A48B7A000B264500283D7200465396002D67
      CF00494D58006364650000000000000000000000000000000000000000000000
      000000000000EFBDBD00F7CECE00FFDEDE00F7CECE00F7C6C600EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000FFBD6300FFCE9400FFC68C00F7BD8400F7B5
      7300DE7B0800D6731000DEB59400CEB5B500A57B7B00845252006B3939000000
      00000000000000000000000000000000000000000000000000000808B500184A
      EF002963FF00215AFF00215AFF001842EF001852FF00184AFF001042EF000018
      C6005252AD00EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E7E7E700A5A5A500CECECE00F7F7F700EFEF
      EF00EFEFEF00F7F7F700DEDEDE00ADADAD00ADADAD00E7E7E700EFEFEF00A5A5
      A500A5A5A500A5A5A500A5A5A500ADADAD009C9C9C00737373009C9C9C00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000B2998800EDE3DE00EAE0DA00E7DDD700E6DAD400E5D8D000E2D4
      CB00E0D0C700DDCEC400DACAC000D9C6BC00D7C4B800D4C0B500D1BCB100D0BA
      AD00D0BAAD00D0BAAD00D0BAAD000B264500283D7200455396003163BD002B87
      EB003BA5F200494D580000000000000000000000000000000000000000000000
      0000F7DEDE00F7C6C600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500EFD6D600FF9C1000FFBD5A00FFCE9C00FFCE9400FFC68C00EF8C
      0800E78C2100E7C6B500BD949400A57B7B00A57373009C7373009C7B7B00B59C
      9C00000000000000000000000000000000000000000000000000000000000808
      9C001839DE002963FF002152FF002152FF001852FF001852FF000008AD005A5A
      BD00C6C6C600EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF0094949400C6C6C600F7F7F700EFEFEF00EFEF
      EF00F7F7F700E7E7E700B5B5B500A5A5A500ADADAD00E7E7E700C6C6C6008484
      84009C9C9C00A5A5A500A5A5A500A5A5A500ADADAD009C9C9C00848484009494
      9400D6D6D6000000000000000000000000000000000000000000000000000000
      000000000000B49A8900EEE6E100EDE3DE00EAE0DA00E7DDD700E6DAD400E5D8
      D000E2D4CB00E0D0C700DDCEC400DACAC000D9C6BC00D7C4B800D4C0B500D1BC
      B100D0BAAD00D0BAAD000B264500293D7300465396003163BD002C86E70039A7
      FB0080CCF6002580DC0000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFD6D600F7D6D600FFDEDE00FFE7E700FFDE
      DE00FFD6D600F7DEDE00FF9C1000FFBD5A00FFD6A500FFCEA500FFC68C00F78C
      0000EF9C3900E7CECE00C6948C00D6AD8C00DEB58400E7AD6B00E7A55A00EFA5
      4A00FFB54A00FFAD3100FFAD3100000000000000000000000000000000000000
      0000212194001842E700295AFF002152FF00215AFF001031DE0029299C000000
      000094949400F7F7F700F7F7F700CECECE00B5B5B500949494006B6B6B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00C6C6C600BDBDBD00EFEFEF00EFEFEF00EFEFEF00F7F7F700F7F7F700C6C6
      C600DEDEDE00F7F7F700DEDEDE00A5A5A500A5A5A500F7F7F700F7F7F7009C9C
      9C009C9C9C008C8C8C007B7B7B00A5A5A500A5A5A500A5A5A500ADADAD00ADAD
      AD00A5A5A5007373730084848400000000000000000000000000000000000000
      000000000000B59C8A00F0E9E500EEE6E100EDE3DE00EAE0DA00E7DDD700E6DA
      D400E5D8D000E2D4CB00E0D0C700DDCEC400DACAC000D9C6BC00D7C4B800D4C0
      B500D1BCB1000B2645002B3D7400495496003062BD002B84E70039A7FB0080CC
      F6002580DC000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFF7F700EFD6D600D6ADAD00CE9C9C00BD8C
      8C00BD848400E7CECE00FF9C1000FFA52900FFAD3900FFA52100FFA51800FF94
      0000F78C0000E7943900D6BDB500E7943900F78C0000FF940000FFA51800FFA5
      2100FFAD3900FFA52900FFA51800000000000000000000000000000000000000
      000008089400316BFF002963FF002963FF00215AFF00215AFF000000A500A5A5
      DE008C8C8C00FFFFFF00FFFFFF00D6D6D600B5B5B50094949400636363007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF009494
      9400B5B5B500F7F7F700EFEFEF00EFEFEF00F7F7F700E7E7E700C6C6C600F7F7
      F700F7F7F700F7F7F700DEDEDE00A5A5A500A5A5A500EFEFEF00F7F7F7009C9C
      9C009C9C9C009C9C9C00A5A5A5007B7B7B0084848400ADADAD00A5A5A500ADAD
      AD00ADADAD00ADADAD0084848400000000000000000000000000000000000000
      000000000000B69D8B00F2EDE900F0E9E500EEE6E100EDE3DE00EAE0DA00E7DD
      D700E6DAD400E5D8D000E2D4CB00E0D0C700DDCEC400DACAC000D9C6BC00D7C4
      B8000B2645002D4075004F5695002D5FBC002A84E9003AA9FC0080CCF6002580
      DC00000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7EFEF00E7BDBD00EFC6C600F7C6C600EFC6C600E7B5
      B500DEADAD00EFD6D600FFA52900FFA52900FFAD4200F7B55200F7B56B00F7BD
      7B00EFBD9400DEB59400BD8C8400D6BDBD00E7943100F78C0000FFC68C00FFCE
      A500FFD6A500FFBD5A00FFA51800000000000000000000000000000000000000
      00000818AD003973FF00316BFF001029CE002152FF002963FF002152FF000808
      9C00A5A5BD00FFFFFF00E7E7E700BDBDBD009494940073737300636363006B6B
      6B00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00E7E7E700EFEF
      EF00EFEFEF00EFEFEF00F7F7F700CECECE00D6D6D600F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00DEDEDE009C9C9C009C9C9C00F7F7F700FFFFFF009494
      9400949494009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5008C8C8C008C8C
      8C00A5A5A500ADADAD009C9C9C00000000000000000000000000000000000000
      000000000000B69D8B00F4EFED00F2EDE900F0E9E500EEE6E100EDE3DE00EAE0
      DA00E7DDD700E6DAD400E5D8D000E2D4CB00E0D0C700DDCEC400DACAC0000B26
      45002D3F7600525691002A5CBB002884EB003BABFC0080CCF6002580DC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500EFD6D600EFD6D600E7C6C600DEBDBD00D6B5B500CEA5
      A500C69C9C00BD8C8C00BD949400D6BDAD00DE841800EF8C0800FFC68C00FFCE
      9400FFCE9C00FFBD5A00FFA51800000000000000000000000000000000002121
      AD00294AEF003973FF001831D60029299C00000094001842EF002963FF001031
      DE004242A500EFEFEF00D6D6D600CECECE00B5B5B50094949400737373006363
      6300000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00CECECE00F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00DEDEDE009C9C9C009C9C9C00F7F7F700FFFFFF009494
      9400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5009494
      94007B7B7B00A5A5A5009C9C9C00000000000000000000000000000000000000
      000000000000B79E8C00F7F3F000F4EFED00F2EDE900F0E9E500E0D0C700AA8A
      8400A17F7B009E7673009E767300A17F7B00AA8A8400D0BAAD00DDCEC400524B
      5B00565B9200285CBD002888EF003DAFFF0080CCF6002580DC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFD6D600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEA5A500DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00C69C9C00D6BDBD00DEAD9400D6731000DE7B0800F7B57300F7BD8400FFC6
      8C00FFCE9400FFBD6300FF9C1000000000000000000000000000000000000008
      A5003163EF002952EF0010109C00000000000000000000009C00184AEF00216B
      FF000008A500F7F7F700D6D6D600CECECE00B5B5B5009C9C9C00848484006B6B
      6B006B6B6B000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00F7F7F700CECE
      CE00CECECE00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700FFFFFF00FFFFFF00DEDEDE009494940094949400FFFFFF00000000009494
      94009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500ADADAD0094949400000000000000000000000000000000000000
      000000000000B89F8E00FAF7F600F7F4F200E0D0C700AA8A8400A17F7B00C09F
      8F00D8C7A600E0D1AD00E5D9B400D8C7A700C1A09300A17F7B00917A77006765
      6500667286003186E7003BB0FF0080CCF6002580DC004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFDEDE00FFD6D600F7CECE00F7C6C600F7C6C600F7CE
      CE00EFCECE00EFC6C600EFBDBD00E7B5B500DEADAD00E7BDBD00EFCECE00E7CE
      CE00DEAD8C00D67B3900C65A0000D67B1800EFAD6B00F7B57300F7B57B00F7B5
      6B00EF840000F79C2900FF9C1000000000000000000000000000000000005A5A
      BD001831D6001018BD009494DE000000000000000000FFFFFF000008B500184A
      FF000010BD00EFEFEF00CECECE00CECECE00B5B5B500A5A5A5008C8C8C007373
      7300636363007B7B7B0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00D6D6D600EFEF
      EF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFF
      FF00FFFFFF00FFFFFF00D6D6D6009494940094949400FFFFFF00000000008C8C
      8C009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500A5A5A50094949400000000000000000000000000000000000000
      000000000000B89F8E00FCFBFA00E0D0C700AA8A8400C69E9300CEB89D00E3D5
      B100F2E5B800F3E6B700F3E5B600E9D9B100D7C6AB00D7C6AB00B8968A009F84
      7F00958E8A008399A4003BA7FF002580DC00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFDEDE00FFDEDE00FFEFEF00FFF7F700E7CECE00DEB5B500CE9C
      9C00C68C8C00BD8C8C00BD848400B5848400C6A5A500C6846B00B5522100AD42
      0000AD4A0000C6631000DE8C3900EFA55A00EFA56300EFAD6300E7943900DE73
      0000EF942900EF840000F7941000000000000000000000000000000000000000
      00008C8CDE003131BD00000000000000000000000000ADADAD00DEDEDE004242
      C6007B7BC600DEDEDE00CECECE00CECECE00BDBDBD00A5A5A500949494007B7B
      7B0073737300636363009C9C9C00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000D6D6D600949494008C8C8C0000000000000000008C8C
      8C008C8C8C00949494009494940094949400949494009C9C9C009C9C9C009C9C
      9C009C9C9C00A5A5A50094949400000000000000000000000000000000000000
      000000000000BBA09000FEFEFC00AA8A8400C69E9300D4C1A500F4EEC000FCE9
      B000FFE1A400FFE5AD00FFEEC500FEF0CE00FAEDC400E6D9B500E6D9BC00B895
      8800AB928E00AFA6A0002580DC00DAC9BF00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7F7F700E7CECE00DEADAD00EFBDBD00EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D6A5A500DEBDBD00A55229009C39
      0000BD521000CE732100D67B2900D67B2900CE731800CE630000CE6B0800D694
      5A0000000000FFCE9400EF8C1000000000000000000000000000000000000000
      000000000000000000000000000000000000D6D6D600ADADAD00F7F7F700EFEF
      EF00E7E7E700D6D6D600CECECE00CECECE00BDBDBD00ADADAD00949494008484
      84007B7B7B006B6B6B005A5A5A00BDBDBD000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000DEDEDE008C8C8C008C8C8C0000000000000000008C8C
      8C008C8C8C0094949400949494009494940094949400949494009C9C9C009C9C
      9C009C9C9C00A5A5A50094949400000000000000000000000000000000000000
      000000000000BBA19000D0BAAD00A17F7B00D3C0A500FBF3C200FFE5AA00FFDC
      9E00FFE3B000FFEFD100FFF2DA00FFF3DE00FFF8ED00FEF8E600E9DDC000D7C6
      AB00C7A19C00D0BAAD00DECFC600DCCBC200A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFEFEF00FFDEDE00FFDEDE00F7D6D600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE9C9C00E7C6C600C694
      7B00B5633900AD4A1800AD4A1000B55A1800C6733900CE946B00CEB5AD009C7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E7E7E7009C9C9C00F7F7F700EFEFEF00E7E7
      E700DEDEDE00D6D6D600CECECE00CECECE00BDBDBD00ADADAD009C9C9C008C8C
      8C007B7B7B0073737300636363005A5A5A000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700F7F7F700F7F7
      F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000EFEFEF00EFEFEF00C6C6C600737373006B6B6B00EFEFEF00000000008C8C
      8C0084848400737373007B7B7B00949494009494940094949400949494009C9C
      9C009C9C9C009C9C9C008C8C8C00000000000000000000000000000000000000
      000000000000BCA39100AA8A8400C2A49100EFE5BD00FFE7B100FFD99C00FFDD
      A400FFEDCB00FFF0D700FFF2D800FFF7E900FFFBF400FFFBF400FAF6E100D7C6
      AB00BA988C00AA8A8400E1D3CA00DECFC600A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C6949400CEA5
      A500D6BDBD00DEC6C600D6C6C600CEB5B500BD9C9C009C7B7B007B4242007B4A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A5A5A500EFEFEF00EFEFEF00E7E7E700DEDE
      DE00D6D6D600D6D6D600CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      9400848484007B7B7B006B6B6B00636363006B6B6B0000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700F7F7F700F7F7
      F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700DEDEDE0000000000D6D6D6008C8C8C008484840000000000000000008484
      84008C8C8C008C8C8C0084848400737373008484840094949400949494009494
      94009C9C9C009C9C9C008C8C8C00000000000000000000000000000000000000
      000000000000BDA39200A17F7B00D7C5A700FBEFBD00FFDDA100FFD89900FFE0
      AD00FFEFD500FFEED000FFF0D700FFF6E500FFFBF200FFFBF200FEF7E100E2D0
      AD00D5C1A600AA8A8400E3D5CE00E1D3CA00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00733939007342
      4200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5B5B500DEDEDE00F7F7F700E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00C6C6C600B5B5B500A5A5A5009494
      94008C8C8C007B7B7B00737373006B6B6B00636363007B7B7B00000000000000
      00000000000000000000000000000000000000000000E7E7E700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000F7F7
      F7000000000000000000D6D6D600848484007B7B7B0000000000F7F7F700EFEF
      EF00CECECE0084848400848484008C8C8C008C8C8C008C8C8C00848484007B7B
      7B00949494009C9C9C008C8C8C00000000000000000000000000000000000000
      000000000000BDA492009E767300E3D7B400FFF0BB00FFDA9D00FFD59700FFDD
      A900FFEDCF00FFEED100FFEED300FFF0D700FFF4E100FFF6E300FFF0CC00F2E2
      B600E3D7B400A17F7B00E5D9D100E3D5CE00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFDEDE00FFD6D600F7CECE00F7D6D600F7D6D600F7D6
      D600F7CECE00F7C6C600EFBDBD00E7B5B500E7ADAD00DEA5A500D69C9C00CE9C
      9C00C68C8C00B5848400AD7373009C6363008C5A5A007B4A4A00733939007342
      4200000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C600CECECE00FFFFFF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      94008C8C8C008484840073737300737373006B6B6B005A5A5A009C9C9C000000
      00000000000000000000000000000000000000000000E7E7E700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF000000
      00000000000000000000CECECE00A5A5A5009C9C9C00EFEFEF00DEDEDE00ADAD
      AD00BDBDBD00DEDEDE00BDBDBD00848484008C8C8C0094949400949494008C8C
      8C007B7B7B00848484008C8C8C00000000000000000000000000000000000000
      000000000000BFA593009E767300E9DEB800FFEFBA00FFD89C00FFD59700FFD8
      9E00FFE2B700FFEED100FFEDD000FFEED000FFF0D800FFEECE00FFEBBA00F7EA
      BB00E3D7B4009E767300E7DDD700E6DAD400A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFEFEF00FFFFFF00EFDEDE00DEBDBD00D6ADAD00CE9C
      9C00C68C8C00BD8C8C00BD8C8C00BD848400B57B7B00AD7B7B00AD737300A573
      7300A5737300A56B6B00A56B6B009C6B6B00A56B6B0084525200733939006B39
      3900000000000000000000000000000000000000000000000000000000000000
      0000E7E7E700BDBDBD00FFFFFF00F7F7F700E7E7E700DEDEDE00CECECE00C6C6
      C600BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600BDBD
      BD00B5B5B5009C9C9C007B7B7B006B6B6B0063636300636363005A5A5A00BDBD
      BD000000000000000000000000000000000000000000EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000EFEFEF00EFEFEF000000
      000000000000DEDEDE00ADADAD00ADADAD00ADADAD008C8C8C00949494000000
      0000F7F7F7009494940094949400BDBDBD00C6C6C600BDBDBD00A5A5A5008C8C
      8C0094949400949494008C8C8C00000000000000000000000000000000000000
      000000000000C0A59500A17F7B00E1D3B100FFF3C000FFD99E00FFD9A100FFE1
      B400FFDCAB00FFE2B600FFEDCF00FFEFD700FFEBC700FFE5B400FFE9B200EFE3
      B700DDCEAD00A17F7B00EAE0DA00E7DDD700A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFFFFF00F7DEDE00E7BDBD00EFC6C600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D69C9C00CE9C9C00C6949400BD8C
      8C00B5848400B57B7B00A573730094636300844A4A0084525200946363006B39
      3900000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00BDBDBD00ADADAD009C9C9C0094949400949494009C9C
      9C00ADADAD00B5B5B500BDBDBD00CECECE00D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700FFFFFF00F7F7F700DEDEDE00B5B5B500848484005A5A5A005252
      52000000000000000000000000000000000000000000EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000000000000000000000D6D6D600000000000000
      000000000000B5BDB5009CEFAD00B5CEBD009C9C9C00C6C6C600000000000000
      00000000000000000000E7E7E7008C8C8C009C9C9C00BDBDBD00CECECE00BDBD
      BD009C9C9C00949494008C8C8C00000000000000000000000000000000000000
      000000000000C1A69600AA8A8400D0BBA100FAF4C600FFEDBF00FFF7EB00FFFE
      FC00FFF0DD00FFDCA900FFDAA500FFDEAA00FFDEA700FFE1A700FEEFBA00E2D0
      AD00C1A09300AA8A8400EDE3DE00EAE0DA00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00734242007B52
      520000000000000000000000000000000000000000000000000000000000C6C6
      C600B5B5B5009C9C9C00848484007B7B7B008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00B5B5B500C6C6C600CECECE00D6D6D600DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F700D6D6D6008C8C
      8C006363630000000000000000000000000000000000EFEFEF00FFFFFF00FFFF
      FF0000000000000000000000000000000000E7E7E70000000000000000000000
      0000000000005AC67B006BE78C00BDB5B5000000000000000000FFFFFF000000
      00000000000000000000000000000000000000000000F7F7F700C6C6C6009C9C
      9C00B5B5B500D6D6D60084848400000000000000000000000000000000000000
      000000000000C2A79700D0BAAD00A17F7B00E9DEB800FEFBD900FFFEFA00FFFE
      FE00FFF6E700FFDDAB00FFD59A00FFD89D00FFDCA000FEEBB400F6F0C200DACA
      AB00A17F7B00E0D0C700EEE6E100EDE3DE00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073393900734A
      4A00000000000000000000000000000000000000000000000000CECECE00A5A5
      A50073737300737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700F7F7
      F700B5B5B50084848400000000000000000000000000EFEFEF00000000000000
      0000000000000000000000000000E7E7E700EFEFEF0000000000000000000000
      0000E7E7E700ADADAD009CA5A500E7DED600FFF7EF00FFFFF700FFFFF700FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000EFEF
      EF00BDBDBD0084848400BDBDBD00000000000000000000000000000000000000
      000000000000C2A99700FFFFFF00AA8A8400C9B19A00F3EEC900FEFEEA00FFFC
      F000FFEFCF00FFDEA500FFDCA000FFE0A500FFEDB600FBF6C700DCCAAC00D9B6
      A500AA8A8400C9AD9D00BBA19000A48B7A00A48B7A004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000DEDEDE00A5A5A5006B6B
      6B00737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700EFEFEF00EFEF
      EF00F7F7F700A5A5A500A5A5A5000000000000000000F7F7F70000000000F7F7
      F700E7E7E700DEDEDE00EFEFEF0000000000000000000000000000000000D6D6
      D600C6C6C600C6C6C600BDBDBD00FFEFC600FFEFC600FFEFCE00FFEFD600FFF7
      DE00FFF7E700FFF7EF00FFFFF700FFFFFF00FFFFFF0000000000000000009C9C
      9C009C9C9C000000000000000000000000000000000000000000000000000000
      000000000000C4A99800FFFFFF00F2EDE900AA8A8400CAB29C00EFE7C400FEFB
      D400FFF7C900FFF3C000FFF4C000FFF7C500F7F2C500DACAAB00DCB8A600AA8A
      8400B69D8B004E2E1C004E2E1C004E2E1C004E2E1C004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00DEAD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00C6949400BD8C8C00BD84
      8400B57B7B00AD7B7B00A5737300946363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000CECECE00737373007373
      73007B7B7B0084848400848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700EFEFEF00EFEF
      EF00EFEFEF00EFEFEF006B6B6B000000000000000000DEDEDE00DEDEDE00E7E7
      E700F7F7F7000000000000000000000000000000000000000000FFFFFF00CECE
      CE00CECECE00C6C6C600BDB5AD00F7DEAD00FFE7B500FFE7BD00FFEFC600FFEF
      CE00FFEFD600FFF7DE00FFF7E700FFFFEF00FFFFF700DEDED600A5A5A500CECE
      CE00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000C5AA9900FFFFFF00FFFFFF00F2EDE900AA8A8400A17F7B00C9B2
      9A00E6DAB600F2EDC100EDE5BC00D4C0A500C19F9200A17F7B00AA8A8400F0E9
      E500B79E8C00EFE5DE00EADED700E1D1C700D0BAAD004E2E1C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFCECE00FFDEDE00FFEFEF00FFEFEF00FFEFEF00FFEFEF00FFE7E700FFE7
      E700FFDEDE00FFDEDE00FFD6D600F7D6D600F7CECE00EFC6C600E7BDBD00E7AD
      AD00D6A5A500C6949400B5848400A573730094636300845252006B3939007B4A
      4A000000000000000000000000000000000000000000CECECE007B7B7B007373
      73007B7B7B00848484008C8C8C0094949400949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700EFEF
      EF00EFEFEF00EFEFEF00737373000000000000000000EFEFEF00000000000000
      00000000000000000000FFFFFF00EFEFEF00DEDEDE00D6D6D600D6D6D600D6D6
      D600D6D6D6008C8C8400847B7300A5947B00B59C8400C6B59400D6BD9C00DECE
      A500D6C6A500B5AD9C0094948C008C8C8C00B5B5B500FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6AB9A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F2EDE900AA8A
      8400A17F7B009E7673009E767300A17F7B00AA8A8400F0E9E500FFFFFF00FEFE
      FC00B89F8E00EADED700E1D1C700D0BAAD004E2E1C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFCECE00FFFFFF00FFEFEF00FFD6D600F7C6C600F7BDBD00F7BDBD00F7BD
      BD00EFBDBD00EFB5B500EFB5B500E7B5B500E7B5B500E7B5B500E7ADAD00DEAD
      AD00DEADAD00DEADAD00DEADAD00DEA5A500CE9C9C00B58484009C6363007B4A
      4A000000000000000000000000000000000000000000F7F7F700BDBDBD007B7B
      7B007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7
      F700FFFFFF008C8C8C00BDBDBD000000000000000000F7F7F70000000000FFFF
      FF00F7F7F700E7E7E700E7E7E700E7E7E700DEDEDE00DEDEDE00DEDEDE00C6C6
      C600A5A5A5005A5A5A00636363006B6B7300737373007B7B7B00848484007B84
      840084848C0094949400BDBDBD00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6AB9A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00B89F8E00E1D1C700D0BAAD004E2E1C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFEFEF00FFD6D600FFC6C600FFC6C600FFC6C600F7C6C600F7C6C600F7BD
      BD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7B5B500E7B5B500E7AD
      AD00E7ADAD00DEADAD00DEADAD00DEADAD00DEADAD00DEADAD008C525200A584
      8400000000000000000000000000000000000000000000000000F7F7F700C6C6
      C60094949400848484008C8C8C00949494009C9C9C00A5A5A500ADADAD00ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E7007B7B7B00B5B5B500000000000000000000000000CECECE00C6C6C600ADAD
      AD00B5B5B500CECECE00D6D6D600E7E7E700EFEFEF00E7E7E700E7E7E700DEDE
      DE00DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE00B5B5B500CECECE009494
      9400CECECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C7AC9C00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00BBA09000D0BAAD004E2E1C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFDEDE00F7C6C600F7BDBD00F7BDBD00F7BDBD00F7BD
      BD00F7BDBD00F7BDBD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7AD
      AD00DEADAD00D69C9C00C6949400BD848400A5737300A5737300CEB5B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFEF00CECECE00ADADAD009C9C9C009C9C9C00A5A5A500ADADAD00B5B5
      B500B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00D6D6D600949494008C8C
      8C0000000000000000000000000000000000000000000000000000000000F7F7
      F700EFEFEF00DEDEDE00CECECE00ADADAD00ADADAD00BDBDBD00C6C6C600D6D6
      D600DEDEDE00DEDEDE00DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE009C9C
      9C00D6D6D6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C9AD9D00C9AD9D00C7AC9C00C6AB9A00C5AA9900C5AA9900C4A9
      9800C2A79700C1A79600C1A69600C0A59500BFA59300BDA49200BDA39200BCA3
      9100BBA190004E2E1C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7DEDE00EFD6D600EFC6
      C600E7BDBD00DEB5B500DEADAD00D6ADAD00CEA5A500CE9C9C00CE9C9C00C69C
      9C00C6A5A500CEADAD00D6BDBD00DECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00CECECE00BDBDBD00B5B5B500B5B5B500B5B5
      B500BDBDBD00C6C6C600CECECE00D6D6D600D6D6D600DEDEDE00DEDEDE00DEDE
      DE00D6D6D600CECECE00B5B5B5009494940084848400B5B5B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00F7F7F700DEDEDE00CECECE00ADADAD00ADADAD00DEDEDE00F7F7F7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700D6D6D600CECE
      CE00BDBDBD00B5B5B500ADADAD00A5A5A5009C9C9C009C9C9C009C9C9C00A5A5
      A500ADADAD00BDBDBD00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000800000000100010000000000000800000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFF000000000000000000000000
      FFFFFFFF000000000000000000000000FFFFFFFF000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      8000000100000000000000000000000080000001000000000000000000000000
      80000001000000000000000000000000C0000003000000000000000000000000
      FFFFFFFF000000000000000000000000FFFFFFFF000000000000000000000000
      FFFFFFFF000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0FFF9FFFFE007FFFFFFDFFFFFFFFFFF
      E03FF07FFFE007FFFFFF0FFFE0000007E01FE01FFFE007FFFFFC0FFFE0000007
      C007C00FFFE007FFFFE003FFE0000007C0038007FFE007FFFFC003FFE0000007
      C0010007FFE007FFFF0001FFE0000007E0000003FFE007FFFC0001FFE0000007
      E0000003FFE007FFF80000FFE0000007E0000007FFE007FFF000007FE0000007
      E000000FC0000003F000003FE0000007F800003FC0000003F000003FE0000007
      FC00007FC0000003F000003FE0000007FF0000FFC0000003F000001FE0000007
      FF8001FFC0000003F000000FE0000007FFC001FFC0000003FC000007E0000007
      FF8000FFC0000003FC000003E0000007FF80007FC0000003FE000003E0000007
      FF00003FC0000003FF000007E0000007FF00003FC0000003FF800007F000000F
      FE00001FFFE007FFFFC00003F800001FFE00800FFFE007FFFFC00003FC00003F
      FE00C00FFFE007FFFFE0000FFE00007FFC01E007FFE007FFFFF0003FFF0000FF
      FC03F003FFE007FFFFF800FFFF8001FFFC03F803FFE007FFFFFC03FFFFC003FF
      FE07FC03FFE007FFFFFE3FFFFFE007FFFF07FE0FFFE007FFFFFFFFFFFFF00FFF
      FFEFFF3FFFE007FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFF80001FFFFFFFFFFFFFFFFF000000FFFF80001FC00FFFFFFEFFFFFF000000F
      FFF80001FC00FFFFFFC7FFFFF000000FFFF80001FC00FFFFFF83FFFFF000000F
      FFF80001FC00FFFFFF03FFFFF0000001FFF80001FC00FFFFFE01FFFFF0000001
      FFF80001FC00FFFFFC00FFFFF000000180000001FC00C001F8007FFFF0000001
      80000001FC00C001F0003FFFF000000180000001FC00C001E0001FFFF000000F
      80000001FC00C001C0000FFFF000000F80000001FC00C001FC00FFFFF000000F
      80000001FC00FFFFFC00FFFFF000000F80000001FC00FFFFFC00FFFFF000000F
      80000001FC00FFFFFC00FC1FF000000F80000001FC00FFFFFC00FC1FF000000F
      80000003FC00FFFFFC00FC1FF000000F80000003FC00FFFFFC00FC1FF000000F
      8000001FFC00FFFFFC00C001F000000F8000003FC00007FFFC00C001F000000F
      8000007FE0000FFFFC00C001F000000F800000FFF0001FFFFC00C001F000000F
      800001FFF0003FFFFC00C001F000001F80007FFFF8007FFFFC00FC1FF000003F
      8000FFFFFC00FFFFFC00FC1FF000007F8001FFFFFE01FFFFFC00FC1FF00000FF
      8003FFFFFF03FFFFFC00FC1FF00001FF8007FFFFFF87FFFFFC00FFFFF00003FF
      800FFFFFFFCFFFFFFC00FFFFF00007FF801FFFFFFFFFFFFFFFFFFFFFF0000FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFE03FCFFE1FFFFFFFFFFFFFFFFFFFFFC0001F83800FFFFFF987FFFFFFFFC7
      FE00000F81000FFFFFE001FFF8000003FC00001F80000FFFFF80007FF8000003
      F800001FC0000FFFFE00000FF8000003F000000FE0000FFFFC000007F8000003
      F0000001F0100FFFE0000001F8000007F0000001F0000FFFC0000001F800000F
      F0000001F0000FFF80000001F800001FF0000001E0000FFF80000001F800003F
      F0000001E18007FF80002001F800003FF0000001E18003FF80002001F800003F
      F0000001F38001FF80046001F800003FF0000009FF0000FF80046001F800003F
      F000000FFE0000FF80102001F800003FF000000FFE00007F80046001F800003F
      F000000FFC00003F802C4001F800003FF000000FF800001F805C0001F800003F
      F000000FF000000F81981001F800003FF000000FF000000F83B83C01F800003F
      F000000FE00000078F78DF81F800003FF000000FC0000003BE7007E1F800003F
      F000000F80000001A1E00067F800003FF000000F8000000187C00007F800003F
      F000000F80000001BC00003FF800007FF000000F80000001A00000FFF80000FF
      F000000FC0000003800007FFF80001FFFC00001FF000000FE00007FFF80003FF
      FF8000FFFC00003FFFE01FFFFFFFFFFFFFFFFFFFFF8001FFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object srProductLines: TcxStyleRepository
    Left = 631
    Top = 64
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
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styGreen: TcxStyle
      AssignedValues = [svColor]
      Color = clGreen
    end
    object styRed: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job' +
      '_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Buyer'#13#10#9',JD' +
      '.Owner'#13#10#9',JD.JobFolderLink'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13 +
      #10#9',CTL.State'#13#10#9',CTL.Zip'#13#10'FROM  PCJobData JD '#13#10#9'INNER JOIN custom' +
      'TeamLog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3988100000c
      end>
    Left = 536
    Top = 305
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 576
    Top = 305
  end
  object updAudit: TADOCommand
    CommandText = 
      'DECLARE @AUDITID INT = :AuditID'#13#10'DECLARE'#9'@JOBID INT = :JobID'#13#10'DE' +
      'CLARE'#9'@PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE'#9'@PRODUCTLINE ' +
      'VARCHAR(50) = :ProductLine'#13#10'DECLARE'#9'@STAGE VARCHAR(20) = :Stage'#13 +
      #10'DECLARE'#9'@SCORE VARCHAR(20) = :Score'#13#10#13#10'BEGIN TRY'#13#10#13#10'INSERT INTO' +
      ' ProductLineAudit'#13#10'VALUES'#13#10#9'(@AUDITID'#13#10#9',@JOBID'#13#10#9',@PRODUCTLINEI' +
      'D'#13#10#9',@PRODUCTLINE'#13#10#9',@STAGE'#13#10#9',@SCORE)'#13#10#13#10'END TRY'#13#10'BEGIN CATCH'#13#10 +
      #13#10'UPDATE ProductLineAudit SET Score = @SCORE'#13#10'WHERE AuditID = @A' +
      'UDITID AND'#13#10#9' JobID = @JOBID AND'#13#10#9'ProductLineID = @PRODUCTLINEI' +
      'D AND'#13#10#9'ProductLine = @PRODUCTLINE AND'#13#10#9'Stage = @STAGE'#13#10'END CAT' +
      'CH'
    Connection = dmProductLineAudit.adoMPCS
    Parameters = <
      item
        Name = 'AuditID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Stage'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Score'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 449
    Top = 558
  end
  object qryEmail: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINE VARCHAR(50) = ' +
      ':ProductLine'#13#10'DECLARE @EMAIL VARCHAR(50)'#13#10#13#10'IF @PRODUCTLINE = '#39'C' +
      'abinets'#39' '#13#10'BEGIN'#13#10#9'SELECT  @EMAIL = U.eMail '#13#10#9'FROM PCJobData JD' +
      #13#10#9#9'LEFT OUTER JOIN SalesReps SR ON SR.SalesRep = JD.Sales_Initi' +
      'al '#13#10#9#9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = SR.Us' +
      'erID'#13#10#9'WHERE JD.ID = @JOBID'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'IF @PRODUCTLINE ' +
      '= '#39'Appliance'#39#13#10#9'BEGIN '#13#10#9#9'SELECT @EMAIL = U.eMail '#13#10#9#9'FROM Appli' +
      'ance_Jobs PL '#13#10#9#9#9'LEFT OUTER JOIN SalesReps SR ON SR.SalesRep = ' +
      'PL.SalesRep '#13#10#9#9#9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.User' +
      'ID = SR.UserID '#13#10#9#9'WHERE PL.JobID = @JOBID'#9#13#10#9'END'#13#10#13#10#9'IF @PRODUC' +
      'TLINE = '#39'Solid Surface'#39' '#13#10#9'BEGIN '#13#10#9#9'SELECT @EMAIL = U.eMail '#13#10#9 +
      #9'FROM CounterTop_Jobs PL '#13#10#9#9#9'LEFT OUTER JOIN SalesReps SR ON SR' +
      '.SalesRep = PL.SalesRep '#13#10#9#9#9'LEFT OUTER JOIN gasBinder.dbo.Users' +
      ' U ON U.UserID = SR.UserID '#13#10#9#9'WHERE PL.JobID = @JOBID'#9#13#10#9'END'#13#10#13 +
      #10#9'IF @PRODUCTLINE = '#39'Flooring'#39' '#13#10#9'BEGIN '#13#10#9#9'SELECT @EMAIL = U.eM' +
      'ail '#13#10#9#9'FROM Floor_Jobs PL '#13#10#9#9#9'LEFT OUTER JOIN SalesReps SR ON ' +
      'SR.SalesRep = PL.SalesRep '#13#10#9#9#9'LEFT OUTER JOIN gasBinder.dbo.Use' +
      'rs U ON U.UserID = SR.UserID '#13#10#9#9'WHERE PL.JobID = @JOBID'#9#13#10#9'END'#13 +
      #10#13#10#9'IF @PRODUCTLINE = '#39'Design Service'#39' '#13#10#9'BEGIN '#13#10#9#9'SELECT @EMAI' +
      'L = U.eMail '#13#10#9#9'FROM Design_Jobs PL '#13#10#9#9#9'LEFT OUTER JOIN SalesRe' +
      'ps SR ON SR.SalesRep = PL.SalesRep '#13#10#9#9#9'LEFT OUTER JOIN gasBinde' +
      'r.dbo.Users U ON U.UserID = SR.UserID '#13#10#9#9'WHERE PL.JobID = @JOBI' +
      'D'#9#13#10#9'END'#13#10#13#10#9'IF @PRODUCTLINE = '#39'Window Covering'#39' '#13#10#9'BEGIN '#13#10#9#9'SE' +
      'LECT @EMAIL = U.eMail '#13#10#9#9'FROM Window_Jobs PL '#13#10#9#9#9'LEFT OUTER JO' +
      'IN SalesReps SR ON SR.SalesRep = PL.SalesRep '#13#10#9#9#9'LEFT OUTER JOI' +
      'N gasBinder.dbo.Users U ON U.UserID = SR.UserID '#13#10#9#9'WHERE PL.Job' +
      'ID = @JOBID'#9#13#10#9'END'#13#10'END'#13#10#13#10'SELECT @EMAIL AS Email'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 384
    Top = 557
  end
  object datExempt: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    CursorType = ctStatic
    OnNewRecord = datExemptNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM ProductLineAuditExempt'#13#10'WHERE JobID = :JobID AND ' +
      'ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 760
    Top = 225
  end
  object dsExempt: TDataSource
    DataSet = datExempt
    Left = 760
    Top = 273
  end
  object DelAudit: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID'#13#10#13#10'INSERT INTO ProductLineAuditLog'#13#10'SELECT [AuditID]'#13#10#9',[JobI' +
      'D]'#13#10#9',[ProductLineID]'#13#10#9',[ProductLine]'#13#10#9',[Stage]'#13#10#9','#39'Exempt'#39#13#10#9 +
      ',GETDATE()'#13#10#9',@USERID'#13#10'FROM [ProductLineAudit]'#13#10'WHERE JobID = @J' +
      'OBID'#13#10#13#10'DELETE FROM ProductLineAudit WHERE JobID = @JOBID'#13#10
    Connection = dmProductLineAudit.adoMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 632
    Top = 475
  end
  object qryGetEmail: TADODataSet
    Connection = dmProductLineAudit.adoMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID --408128'#13#10'DECLARE @PRODUCTLINEID INT' +
      ' = :ProductLineID'#13#10'SELECT '#13#10#9'S.ProductLineID'#13#10#9',UB.eMail AS BidE' +
      'mail'#13#10#9',US.eMail AS SoldEmail'#13#10#9',UF.eMail AS FinalEmail'#13#10'FROM '#13#10 +
      #9'(SELECT '#13#10#9#9'1 AS ProductLineID'#13#10#9#9',BidBy'#13#10#9#9',NULL AS SoldBy'#13#10#9#9 +
      ',NULL AS FinalBy'#13#10#9'FROM customteamlog '#13#10#9'WHERE jobnum = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'2 AS ProductLineID'#13#10#9#9',BidSent_By'#13#10#9#9',So' +
      'ld_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Appliance_Jobs'#13#10#9'WHERE JobID = @JO' +
      'BID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'3 AS ProductLineID'#13#10#9#9',BidSent_By'#13#10 +
      #9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM CounterTop_Jobs'#13#10#9'WHERE JobID' +
      ' = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'4 As ProductLineID'#13#10#9#9',BidSen' +
      't_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Floor_Jobs'#13#10#9'WHERE JobI' +
      'D = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'5 As ProductLineID'#13#10#9#9',BidSe' +
      'nt_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Tile_Jobs'#13#10#9'WHERE JobI' +
      'D = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'6 As ProductLineID'#13#10#9#9',BidSe' +
      'nt_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Wood_Jobs'#13#10#9'WHERE JobI' +
      'D = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'7 As ProductLineID'#13#10#9#9',BidSe' +
      'nt_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Carpet_Jobs'#13#10#9'WHERE Jo' +
      'bID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'8 As ProductLineID'#13#10#9#9',Bid' +
      'Sent_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Window_Jobs'#13#10#9'WHERE ' +
      'JobID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'9 As ProductLineID'#13#10#9#9',B' +
      'idSent_By'#13#10#9#9',Sold_By'#13#10#9#9',Finalized_By'#13#10#9'FROM Design_Jobs'#13#10#9'WHER' +
      'E JobID = @JOBID) S'#13#10#9'LEFT OUTER JOIN (SELECT UserID, EMail FROM' +
      ' gasBinder.dbo.Users) UB ON UB.UserID = S.BidBy'#13#10#9'LEFT OUTER JOI' +
      'N (SELECT UserID, EMail FROM gasBinder.dbo.Users) US ON US.UserI' +
      'D = S.SoldBy'#13#10#9'LEFT OUTER JOIN (SELECT UserID, EMail FROM gasBin' +
      'der.dbo.Users) UF ON UF.UserID = S.FinalBy'#13#10'WHERE S.ProductLineI' +
      'D = @PRODUCTLINEID '
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = 408128
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 728
    Top = 443
  end
end
