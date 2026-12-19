object frmInstallers: TfrmInstallers
  Left = 0
  Top = 0
  Caption = 'Installers'
  ClientHeight = 598
  ClientWidth = 810
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 810
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 831
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallTaskTracking.ButtonImageList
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
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnAssign: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlInstallers: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 810
    Height = 557
    Align = alClient
    Buttons = []
    Caption = 'Installers'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 831
    object grdInstallers: TcxGrid
      Left = 1
      Top = 24
      Width = 802
      Height = 526
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 823
      object tvInstallers: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvInstallersEditing
        DataController.DataSource = dsInstallers
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvInstallersFirstName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvInstallersFirstName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        OnCustomDrawColumnHeader = tvInstallersCustomDrawColumnHeader
        object tvInstallersFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvInstallersFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvInstallersPreferredFirstName: TcxGridDBColumn
          Caption = 'First Name (Preferred)'
          DataBinding.FieldName = 'PreferredFirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvInstallersLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvInstallersBadgeNumber: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'BadgeNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvInstallersInstallSupervisor: TcxGridDBColumn
          Caption = 'Install Supervisor'
          DataBinding.FieldName = 'InstallSupervisor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvInstallersTeamLeader: TcxGridDBColumn
          Caption = 'Team Leader'
          DataBinding.FieldName = 'TeamLeader'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvInstallersMainDepartment: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvInstallersDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvInstallers: TcxGridLevel
        GridView = tvInstallers
      end
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'Assign Installer'
      Hint = 'Assign Employee as an Installer'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datInstallers: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'I.BadgeNumber'
      #9',I.InstallSupervisor'
      #9',I.TeamLeader'
      #9',E.FirstName'
      #9',E.PreferredFirstName'
      #9',E.LastName'
      #9',E.MainDepartment'
      #9',E.Department'
      #9',E.FullName'
      'FROM _dmJobHoursInstallers I'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNum' +
        'ber')
    Left = 200
    Top = 184
  end
  object dsInstallers: TDataSource
    DataSet = datInstallers
    Left = 256
    Top = 184
  end
end
