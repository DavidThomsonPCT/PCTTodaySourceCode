object frmErrorsSubDepartments: TfrmErrorsSubDepartments
  Left = 2104
  Top = 53
  Caption = 'Sub Departments'
  ClientHeight = 677
  ClientWidth = 585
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
    Width = 585
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 211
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
    Width = 585
    Height = 636
    Align = alClient
    Buttons = []
    Caption = 'Sub Departments'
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
      Width = 577
      Height = 605
      Align = alClient
      TabOrder = 0
      object tvSubDept: TcxGridDBTableView
        OnDblClick = tvSubDeptDblClick
        OnEditing = tvMainDeptEditing
        DataController.DataSource = dsSubDept
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSubDeptDescription
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSubDeptDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Sub Department'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvSubDeptDeptID: TcxGridDBColumn
          DataBinding.FieldName = 'DeptID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSubDeptSubDeptID: TcxGridDBColumn
          Caption = 'Sub Dept ID'
          DataBinding.FieldName = 'SubDeptID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSubDeptMainDepartment: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSubDeptDescription: TcxGridDBColumn
          Caption = 'Sub Department'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 275
        end
        object tvSubDeptManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSubDeptInactiveDate: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSubDeptInactiveBy: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSubDeptInactiveComments: TcxGridDBColumn
          DataBinding.FieldName = 'InactiveComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvSubDeptUsedCount: TcxGridDBColumn
          Caption = 'Used Count'
          DataBinding.FieldName = 'UsedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSubDeptGoal: TcxGridDBColumn
          DataBinding.FieldName = 'Goal'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
      end
      object lvSubDept: TcxGridLevel
        Caption = 'Sub Department'
        GridView = tvSubDept
      end
    end
  end
  object qrySubDept: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.*'
      #9',D.Description AS MainDepartment'
      
        #9',(SELECT COUNT(*) FROM CompanyErrors WHERE SubDept = S.SubDeptI' +
        'D) AS UsedCount'
      'FROM ErrorSubDepartments S'
      #9'LEFT OUTER JOIN ErrorDepartments D ON D.DeptID = S.DeptID'
      'ORDER BY S.Description')
    Left = 152
    Top = 177
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 152
    Top = 233
  end
end
