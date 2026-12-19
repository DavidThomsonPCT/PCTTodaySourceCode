object frmErrorsProcessSteps: TfrmErrorsProcessSteps
  Left = 2104
  Top = 53
  Caption = 'Process Steps'
  ClientHeight = 787
  ClientWidth = 960
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 960
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 591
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
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProcessSteps
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProcessSteps
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProcessSteps
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProcessSteps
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
        Visible = False
      end
    end
  end
  object pnlError: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 960
    Height = 746
    Align = alClient
    Buttons = []
    Caption = 'Process Steps'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 591
    ExplicitHeight = 636
    object grdProcessSteps: TcxGrid
      Left = 1
      Top = 24
      Width = 952
      Height = 715
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 583
      ExplicitHeight = 605
      object tvProcessSteps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMainDeptEditing
        DataController.DataSource = dsProcessSteps
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvProcessStepsMainDepartment
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProcessStepsMainDepartment
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Error Main'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvProcessStepsMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProcessStepsSubDepartmentID: TcxGridDBColumn
          Caption = 'Sub Dept ID'
          DataBinding.FieldName = 'SubDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProcessStepsMainDepartment: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupIndex = 0
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 270
        end
        object tvProcessStepsSubDepartment: TcxGridDBColumn
          Caption = 'Sub Department'
          DataBinding.FieldName = 'SubDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 325
        end
        object tvProcessStepsTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvProcessStepsUsedCount: TcxGridDBColumn
          Caption = 'Used Count'
          DataBinding.FieldName = 'UsedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvProcessSteps: TcxGridLevel
        Caption = 'Main Error'
        GridView = tvProcessSteps
      end
    end
  end
  object qryProcessSteps: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CE.MainDept AS MainDepartmentID'
      #9',CE.SubDept AS SubDepartmentID'
      #9',D.Description AS MainDepartment'
      #9',S.Description AS SubDepartment'
      #9',CE.TaskName'
      #9',COUNT(*) AS UsedCount'
      'FROM CompanyErrors CE'
      #9'LEFT OUTER JOIN ErrorDepartments D ON D.DeptID = CE.MainDept'
      
        #9'LEFT OUTER JOIN ErrorSubDepartments S ON S.SubDeptID = CE.SubDe' +
        'pt'
      'GROUP BY '
      #9' CE.MainDept'
      #9',CE.SubDept'
      #9',D.Description'
      #9',S.Description'
      #9',CE.TaskName'
      'ORDER BY CE.MainDept'
      #9',CE.SubDept'
      #9',D.Description'
      #9',S.Description'
      #9',CE.TaskName')
    Left = 96
    Top = 153
  end
  object dsProcessSteps: TDataSource
    DataSet = qryProcessSteps
    Left = 96
    Top = 209
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdProcessSteps
    PopupMenus = <>
    Left = 584
    Top = 425
  end
end
