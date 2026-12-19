object frmBillingTermsChangeLog: TfrmBillingTermsChangeLog
  Left = 2019
  Top = 263
  Caption = 'Billing Terms Change Log'
  ClientHeight = 415
  ClientWidth = 744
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
  object grdChange: TcxGrid
    Left = 0
    Top = 41
    Width = 744
    Height = 374
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvChange: TcxGridDBTableView
      OnKeyDown = tvChangeKeyDown
      OnCanFocusRecord = tvChangeCanFocusRecord
      OnEditing = tvChangeEditing
      OnEditKeyDown = tvChangeEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = styOddRow
      OnColumnHeaderClick = tvChangeColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeCustomDrawColumnHeader
      object tvChangeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
      end
      object tvChangeContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
      end
      object tvChangeLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Styles.Content = cxReadOnly
        Width = 64
      end
      object tvChangeLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
        Width = 65
      end
      object tvChangeProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
        Styles.OnGetContentStyle = tvChangeProductLineStylesGetContentStyle
        Width = 100
      end
      object tvChangeSalesRep: TcxGridDBColumn
        Caption = 'Billing Terms'
        DataBinding.FieldName = 'BillingTermsID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBillingTerms
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object tvChangeReason: TcxGridDBColumn
        Caption = 'Reason for Change'
        DataBinding.FieldName = 'Reason'
        Width = 350
      end
    end
    object lvChange: TcxGridLevel
      GridView = tvChange
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 744
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmLeads.imgLstNavButtons
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 174
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',ContractorID'#13#10#9',ProductLine'#13#10#9',BillingTerms'#13#10#9',B' +
      'illingTermsID'#13#10#9',LoggedBy'#13#10#9',LoggedDate'#13#10#9',Reason'#13#10'FROM Changelo' +
      'g_BillingTerms'#13#10'WHERE ContractorID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 464
    Top = 192
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 464
    Top = 264
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 88
    Top = 224
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updContractorBillingTerms: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @PRODUCTLINE ' +
      'VARCHAR(50) = :ProductLine'#13#10'DECLARE @BILLINGTERMSID INT = :Billi' +
      'ngTermsID'#13#10'DECLARE @BILLINGTERMS VARCHAR(25)'#13#10#13#10'SELECT @BILLINGT' +
      'ERMS = Description FROM BillingTerms WHERE ID = @BILLINGTERMSID'#13 +
      #10#13#10'BEGIN TRY'#13#10#9'INSERT INTO ContractorProductLine (ContractorID, ' +
      'ProductLine, BillingTerms) VALUES (@CONTRACTORID, @PRODUCTLINE, ' +
      '@BILLINGTERMS)'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'UPDATE ContractorProductL' +
      'ine SET BillingTerms = @BILLINGTERMS WHERE ContractorID = @CONTR' +
      'ACTORID AND ProductLine = @PRODUCTLINE'#13#10'END CATCH'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'BillingTermsID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 232
    Top = 176
  end
  object qryBillingTerms: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM BillingTerms'
    Parameters = <>
    Left = 72
    Top = 336
  end
  object dsBillingTerms: TDataSource
    DataSet = qryBillingTerms
    Left = 112
    Top = 336
  end
end
