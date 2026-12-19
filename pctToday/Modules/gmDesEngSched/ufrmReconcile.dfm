object frmReconcile: TfrmReconcile
  Left = 586
  Top = 212
  Caption = 'Reconcile Today'#39's Time'
  ClientHeight = 792
  ClientWidth = 1327
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdReconcile: TcxGrid
    Left = 0
    Top = 41
    Width = 1327
    Height = 751
    Align = alClient
    TabOrder = 1
    object tvReconcile: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReconcileEditing
      DataController.DataSource = dsReconcile
      DataController.KeyFieldNames = 'TimeID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = tvReconcileTimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TimeOnTask'
          Column = tvReconcileTimeOnTask
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.Grouping = dtgByDate
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmDesEngSched.styOddRow
      object tvReconcileTimeID: TcxGridDBColumn
        Caption = 'Time ID'
        DataBinding.FieldName = 'TimeID'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReconcileJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReconcilePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvReconcileContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvReconcileJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReconcileJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReconcileSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvReconcileDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReconcileTaskName: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 275
      end
      object tvReconcileLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReconcileLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReconcileComments: TcxGridDBColumn
        Caption = 'Hours on Task Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taRightJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReconcileTimeOnTask: TcxGridDBColumn
        Caption = 'Time On Task'
        DataBinding.FieldName = 'TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvReconcile: TcxGridLevel
      GridView = tvReconcile
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1327
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 139
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmDesEngSched.imgList
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReconcile
      end
      object btnExpandAll: TPCTExpandAll
        Left = 49
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReconcile
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 98
        Top = 0
        Hint = 'Date Range'
        Caption = 'Date Range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 311
      Top = 2
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 117
      AnchorX = 370
      AnchorY = 21
    end
  end
  object datReconcile: TADODataSet
    Connection = dmDesEngSched.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'DECLARE @START DATETIME = :StartDate'#13#10'DECLARE @END DATETIME = :E' +
      'ndDate'#13#10'DECLARE @DEPT VARCHAR(50) = :Department'#13#10'DECLARE @USER V' +
      'ARCHAR(50) = :UserID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'SET @SQL ='#13#10#9 +
      #39'SELECT * '#13#10#9' FROM vDesEngReconcile'#13#10#9' WHERE CONVERT(VARCHAR(10)' +
      ',LoggedInDate,120) BETWEEN '#39#39#39'+CONVERT(VARCHAR(10),@START,120)+'#39 +
      #39#39' AND '#39#39#39'+CONVERT(VARCHAR(10),@END,120) +'#39#39#39' AND GroupName = '#39#39 +
      #39'+@DEPT+'#39#39#39' '#39#13#10'IF LEN(@USER) > 0'#13#10'BEGIN'#13#10#9'SET @SQL = @SQL + '#39' AN' +
      'D LoggedInBy = '#39#39#39' + @USER + '#39#39#39#39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44378d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44408d
      end
      item
        Name = 'Department'
        DataType = ftString
        Size = 50
        Value = 'Design Engineering'
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 352
    Top = 232
  end
  object dsReconcile: TDataSource
    DataSet = datReconcile
    Left = 352
    Top = 288
  end
end
