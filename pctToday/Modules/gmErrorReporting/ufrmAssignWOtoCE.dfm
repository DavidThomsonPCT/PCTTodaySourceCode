object frmAssignWOtoCE: TfrmAssignWOtoCE
  Left = 0
  Top = 0
  Caption = 'Assign Workorders to Company Errors'
  ClientHeight = 805
  ClientWidth = 1015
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
  object Splitter1: TSplitter
    Left = 0
    Top = 165
    Width = 1015
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitWidth = 640
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 505
    Width = 1015
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitWidth = 300
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1015
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1011
    object tbButtons: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmErrors.imgLstButtonGlyphs
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        ImageIndex = 4
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1015
    Height = 124
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1011
    object Label1: TLabel
      Left = 43
      Top = 30
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 201
      Top = 29
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label3: TLabel
      Left = 331
      Top = 29
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label4: TLabel
      Left = 24
      Top = 56
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label5: TLabel
      Left = 11
      Top = 83
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label6: TLabel
      Left = 351
      Top = 56
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'
    end
    object Label7: TLabel
      Left = 355
      Top = 83
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Buyer'
    end
    object edtContractor: TcxDBTextEdit
      Left = 389
      Top = 26
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 77
      Top = 53
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 77
      Top = 80
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobNum: TcxDBTextEdit
      Left = 77
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 68
    end
    object edtPart: TcxDBTextEdit
      Left = 227
      Top = 26
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 50
    end
    object edtOnwer: TcxDBTextEdit
      Left = 389
      Top = 53
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object edtBuyer: TcxDBTextEdit
      Left = 389
      Top = 80
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 168
    Width = 1015
    Height = 337
    Align = alTop
    Buttons = []
    Caption = 'Error Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1011
    object grdError: TcxGrid
      Left = 1
      Top = 24
      Width = 1007
      Height = 306
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1003
      object tvError: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvErrorEditing
        DataController.DataSource = dsCompanyError
        DataController.KeyFieldNames = 'ErrorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        object tvErrorErrorID: TcxGridDBColumn
          Caption = 'Error #'
          DataBinding.FieldName = 'ErrorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvErrorWonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvErrorMainDept: TcxGridDBColumn
          Caption = 'Main Dept'
          DataBinding.FieldName = 'MainDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'DeptID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMainDept
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvErrorSubDept: TcxGridDBColumn
          Caption = 'Sub Dept'
          DataBinding.FieldName = 'SubDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SubDeptID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dsSubDept
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object tvErrorErrorComments: TcxGridDBColumn
          Caption = 'Error Comments'
          DataBinding.FieldName = 'ErrorComments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvErrorActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvErrorErrorCost: TcxGridDBColumn
          Caption = 'Error Cost'
          DataBinding.FieldName = 'ErrorCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvErrorMainItem: TcxGridDBColumn
          Caption = 'Main Item'
          DataBinding.FieldName = 'MainItem'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ItemID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsErrorItems
          HeaderAlignmentHorz = taCenter
        end
        object tvErrorMainError: TcxGridDBColumn
          Caption = 'Main Error'
          DataBinding.FieldName = 'MainError'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SpecificItemID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsErrorSpecificItem
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
      end
      object lvError: TcxGridLevel
        GridView = tvError
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 508
    Width = 1015
    Height = 297
    Align = alClient
    Buttons = []
    Caption = 'Workorders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 1011
    ExplicitHeight = 296
    object grdWO: TcxGrid
      Left = 1
      Top = 24
      Width = 1007
      Height = 266
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1003
      ExplicitHeight = 265
      object tvWO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvErrorEditing
        DataController.DataSource = dsWorkorder
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        object tvWOwoJobID: TcxGridDBColumn
          Caption = 'JobID'
          DataBinding.FieldName = 'woJobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvWOwonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvWOwoclass: TcxGridDBColumn
          Caption = 'Class'
          DataBinding.FieldName = 'woclass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object tvWOwodescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'wodescription'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 335
        end
        object tvWOwocomments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'wocomments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 389
        end
      end
      object lvWO: TcxGridLevel
        GridView = tvWO
      end
    end
  end
  object conMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 488
    Top = 80
  end
  object qryJobInfo: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Contractor'#13#10#9',Job_Name'#13#10#9',Job_Loc' +
      'ation'#13#10#9',Owner'#13#10#9',Buyer'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 144
    Top = 95
  end
  object datCompanyError: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ErrorID'#13#10#9',Wonum'#13#10#9',MainDept'#13#10#9',SubDept'#13#10#9',ErrorCommen' +
      'ts'#13#10#9',ActionTaken'#13#10#9',ErrorCost'#13#10#9',MainItem'#13#10#9',MainError'#13#10#9',pcJob' +
      'DataID'#13#10'FROM CompanyErrors'#13#10'WHERE pcJobDataID= :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 200
    Top = 280
  end
  object qryWorkorder: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.woJobID'#13#10#9',WO.wonum'#13#10#9',WO.wodescription'#13#10#9',WO.wocom' +
      'ments'#13#10#9',WO.woclass'#13#10'FROM WorkOrder WO'#13#10#9'LEFT OUTER JOIN Company' +
      'Errors CE ON CE.Wonum = WO.wonum'#13#10'WHERE WO.woJobID = :JobID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 4004980000c
      end>
    Left = 600
    Top = 384
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 224
    Top = 95
  end
  object dsCompanyError: TDataSource
    DataSet = cdsCompanyError
    Left = 200
    Top = 448
  end
  object dsWorkorder: TDataSource
    DataSet = qryWorkorder
    Left = 600
    Top = 440
  end
  object qryMainDept: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM dbo.ErrorDepartments'#13#10
    Parameters = <>
    Left = 720
    Top = 624
  end
  object dsMainDept: TDataSource
    DataSet = qryMainDept
    Left = 720
    Top = 672
  end
  object qrySubDept: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ErrorSubDepartments'
    Parameters = <>
    Left = 800
    Top = 624
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 800
    Top = 672
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 648
    Top = 104
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object qryErrorSpecificItem: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM dbo.ErrorSpecificItem'
    Parameters = <>
    Left = 536
    Top = 632
  end
  object dsErrorSpecificItem: TDataSource
    DataSet = qryErrorSpecificItem
    Left = 536
    Top = 680
  end
  object qryErrorItems: TADODataSet
    Connection = conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM dbo.ErrorItems'
    Parameters = <>
    Left = 632
    Top = 632
  end
  object dsErrorItems: TDataSource
    DataSet = qryErrorItems
    Left = 632
    Top = 680
  end
  object dspCompanyError: TDataSetProvider
    DataSet = datCompanyError
    Left = 200
    Top = 336
  end
  object cdsCompanyError: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCompanyError'
    Left = 200
    Top = 392
  end
  object alDB: TActionList
    Images = dmErrors.imgLstButtonGlyphs
    OnUpdate = alDBUpdate
    Left = 384
    Top = 288
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 10
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
