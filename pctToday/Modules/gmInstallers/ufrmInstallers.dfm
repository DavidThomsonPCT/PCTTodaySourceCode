inherited frmInstallers: TfrmInstallers
  Left = 2104
  Top = 53
  Caption = 'Installers'
  ClientHeight = 667
  ClientWidth = 1119
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1137
  ExplicitHeight = 708
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 648
    Width = 1119
    ExplicitTop = 648
    ExplicitWidth = 1119
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 1119
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 237
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      GradientEndColor = clBtnFace
      Images = dmInstallers.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 98
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object ToolButton3: TToolButton
        Left = 139
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 147
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallers
      end
      object ToolButton4: TToolButton
        Left = 188
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCrews: TToolButton
        Left = 196
        Top = 0
        Hint = 'Crews'
        Caption = 'Crews'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCrewsClick
      end
    end
  end
  object Panel2: TPanel [2]
    Left = 0
    Top = 41
    Width = 1119
    Height = 607
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grdInstallers: TcxGrid
      Left = 1
      Top = 1
      Width = 1117
      Height = 605
      Align = alClient
      TabOrder = 0
      object tvInstallers: TcxGridDBTableView
        DataController.DataSource = dsInstallers
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        Styles.ContentOdd = dmInstallers.styOddRow
        Styles.OnGetContentStyle = tvInstallersStylesGetContentStyle
        Styles.Header = dmInstallers.styBold
        OnCustomDrawColumnHeader = tvInstallersCustomDrawColumnHeader
        object tvInstallersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvInstallersLegalFirstName: TcxGridDBColumn
          Caption = 'First Name (Legal)'
          DataBinding.FieldName = 'LegalFirstName'
          HeaderAlignmentHorz = taCenter
          Width = 131
        end
        object tvInstallersLegalLastName: TcxGridDBColumn
          Caption = 'Last Name (Legal)'
          DataBinding.FieldName = 'LegalLastName'
          HeaderAlignmentHorz = taCenter
          Width = 153
        end
        object tvInstallersContactName: TcxGridDBColumn
          Caption = 'Name (Preferred)'
          DataBinding.FieldName = 'ContactName'
          HeaderAlignmentHorz = taCenter
          Width = 131
        end
        object tvInstallersMainDept: TcxGridDBColumn
          Caption = 'Main Dept'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvInstallersSubDept: TcxGridDBColumn
          Caption = 'Sub Dept'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvInstallersPosition: TcxGridDBColumn
          DataBinding.FieldName = 'Position'
          Width = 150
        end
        object tvInstallersHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvInstallersFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          Width = 144
        end
        object tvInstallersEmployeeBadgeNum: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'EmployeeBadgeNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvInstallersStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvInstallersIsCrew: TcxGridDBColumn
          DataBinding.FieldName = 'IsCrew'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Visible = False
        end
      end
      object lvInstallers: TcxGridLevel
        GridView = tvInstallers
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryInstallers: TADOQuery
    Connection = dmInstallers.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',Image'
      #9',[Group]'
      #9',Sort'
      #9',LegalFirstName'
      #9',LegalLastName'
      #9',ContactName'
      #9',MainDept'
      #9',SubDept'
      #9',LastTransferDate'
      #9',Position'
      #9',HireDate'
      #9',Wage_Group'
      #9',Wage_Hourly'
      #9',NextFollowUp'
      #9',FullName'
      #9',EmployeeBadgeNum'
      #9',Status'
      #9',TermDate'
      #9',EvalDate'
      #9',EvalType'
      #9',EvalStage'
      #9',EvalComplete'
      #9',Commit_Notes'
      #9',Days_Company'
      #9',Absence'
      #9',Tardies'
      #9',Days_Dept'
      #9',Training_For_Dept'
      #9',Total_ActualHrs'
      #9',Total_InstrHrs'
      #9',Training_Task'
      #9',Training_Start'
      #9',Task_Level'
      #9',Skill_Level'
      #9',Skill_Status'
      #9',Skill_Comments'
      #9',Delivery'
      
        #9',(SELECT DISTINCT CrewID FROM InstallEmployeeCrew WHERE Employe' +
        'eID = ID AND Lead = 1) AS IsCrew'
      'FROM Training_Employees'
      'WHERE SubDept = '#39'Installers'#39)
    Left = 170
    Top = 122
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 204
    Top = 122
  end
end
