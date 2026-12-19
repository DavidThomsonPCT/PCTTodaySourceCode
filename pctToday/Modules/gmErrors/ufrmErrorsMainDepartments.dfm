object frmErrorsMainDepartments: TfrmErrorsMainDepartments
  Left = 2104
  Top = 53
  Caption = 'Main Departments'
  ClientHeight = 677
  ClientWidth = 591
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 591
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 304
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmErrors.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object btnReset: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnReset'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object Separator1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 172
        Top = 0
        Caption = 'New'
        ImageIndex = 2
        OnClick = btnNewClick
      end
    end
  end
  object pnlError: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 591
    Height = 636
    Align = alClient
    Buttons = []
    Caption = 'Main Departments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdErrors: TcxGrid
      Left = 1
      Top = 24
      Width = 583
      Height = 605
      Align = alClient
      TabOrder = 0
      object tvMainDept: TcxGridDBTableView
        OnDblClick = tvMainDeptDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMainDeptEditing
        DataController.DataSource = dsMainDept
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'DeptID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMainDeptDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Department'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvMainDeptDeptID: TcxGridDBColumn
          DataBinding.FieldName = 'DeptID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMainDeptDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 487
        end
        object tvMainDeptUsedCount: TcxGridDBColumn
          Caption = 'Used Count'
          DataBinding.FieldName = 'UsedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMainDeptInactiveDate: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMainDeptInactiveBy: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvMainDeptInactiveComments: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
      end
      object lvMainDept: TcxGridLevel
        Caption = 'Main Department'
        GridView = tvMainDept
      end
    end
  end
  object qryMainDept: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT D.*'
      
        #9',(SELECT COUNT(*) FROM CompanyErrors WHERE MainDept = D.DeptID)' +
        ' AS UsedCount'
      'FROM ErrorDepartments D'
      'ORDER BY Description')
    Left = 56
    Top = 161
  end
  object dsMainDept: TDataSource
    DataSet = qryMainDept
    Left = 56
    Top = 217
  end
end
