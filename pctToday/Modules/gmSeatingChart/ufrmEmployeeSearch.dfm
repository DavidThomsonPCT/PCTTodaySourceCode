object frmEmployeeSearch: TfrmEmployeeSearch
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Search for Someone'
  ClientHeight = 540
  ClientWidth = 1258
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  Scaled = False
  TextHeight = 13
  object plTop: TPanel
    Left = 0
    Top = 0
    Width = 1258
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1107
    object edtSearch: TEdit
      Left = 15
      Top = 8
      Width = 105
      Height = 21
      TabOrder = 0
      OnChange = edtSearchChange
    end
  end
  object plMain: TPanel
    Left = 0
    Top = 41
    Width = 1258
    Height = 458
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1107
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1256
      Height = 456
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1105
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        OnEditing = tvEditing
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsSearch
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'EmployeeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
        object tvEmployeeID: TcxGridDBColumn
          Caption = 'Emp. ID'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFKPlanID: TcxGridDBColumn
          DataBinding.FieldName = 'FKPlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFirstName: TcxGridDBColumn
          Caption = 'First'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvLastName: TcxGridDBColumn
          Caption = 'Last'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 187
        end
        object tvJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvExtension: TcxGridDBColumn
          Caption = 'Ext.'
          DataBinding.FieldName = 'Extension'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSpeedDial: TcxGridDBColumn
          Caption = 'Speed Dial'
          DataBinding.FieldName = 'SpeedDial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCellPhone: TcxGridDBColumn
          Caption = 'Cell Phone'
          DataBinding.FieldName = 'CellPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDeskPhone: TcxGridDBColumn
          Caption = 'Desk Phone'
          DataBinding.FieldName = 'DeskPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvWorkEmail: TcxGridDBColumn
          Caption = 'Email'
          DataBinding.FieldName = 'WorkEmail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 273
        end
        object tvLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object plBottom: TPanel
    Left = 0
    Top = 499
    Width = 1258
    Height = 41
    Align = alBottom
    TabOrder = 2
    ExplicitWidth = 1107
    DesignSize = (
      1258
      41)
    object btnSelect: TButton
      Left = 9
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Select'
      ImageIndex = 0
      ModalResult = 1
      TabOrder = 0
    end
    object btnCancel: TButton
      Left = 1160
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Cancel'
      ImageIndex = 0
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1009
    end
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    OnStateChange = dsSearchStateChange
    Left = 64
    Top = 200
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 128
    Top = 216
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16247513
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 14811135
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor]
      Color = 14872561
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 12937777
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle13: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle14: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 12937777
      TextColor = clWhite
    end
    object GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet
      Caption = 'DevExpress'
      Styles.Background = cxStyle1
      Styles.Content = cxStyle2
      Styles.ContentEven = cxStyle3
      Styles.ContentOdd = cxStyle4
      Styles.FilterBox = cxStyle5
      Styles.IncSearch = cxStyle11
      Styles.Footer = cxStyle6
      Styles.Group = cxStyle7
      Styles.GroupByBox = cxStyle8
      Styles.Header = cxStyle9
      Styles.Inactive = cxStyle10
      Styles.Indicator = cxStyle12
      Styles.Preview = cxStyle13
      Styles.Selection = cxStyle14
      BuiltIn = True
    end
  end
  object qrySearch: TFDQuery
    Connection = dmSeatingChart.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @NAME VARCHAR(20) = :Name'
      ''
      'SET @NAME = '#39'%'#39'+@NAME+'#39'%'#39
      ''
      'SELECT'
      #9' E.EmployeeID'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.FullName'
      #9',E.Extension'
      #9',E.SpeedDial'
      #9',E.CellPhone'
      #9',E.DeskPhone'
      #9',E.WorkEmail'
      #9',E.JobTitle'
      #9',E.EmployeeStatus'
      #9',HS.FKPlanID'
      
        #9',CASE WHEN HS.FKPlanID IN (1,2) THEN '#39'Brentwood'#39' WHEN FKPlanID ' +
        '= 3 THEN '#39'Pleasanton'#39' END AS Location '
      'FROM dbo.HotSpot HS'
      #9'RIGHT OUTER JOIN'
      #9'(SELECT'
      #9#9'E.ID AS EmployeeID'
      #9#9',E.Department'
      #9#9',E.Manager'
      #9#9',E.FirstName'
      #9#9',E.LastName'
      #9#9',E.FullName'
      #9#9',P.Extension'
      #9#9',P.SpeedDial'
      #9#9',P.CellPhone'
      #9#9',P.DeskPhone'
      #9#9',E.WorkEmail'
      #9#9',E.BadgeNumber'
      #9#9',E.JobTitle'
      #9#9',E.EmployeeStatus'
      #9'FROM vEmployeeList E'
      
        #9#9'LEFT OUTER JOIN PhoneList P ON P.EmployeeID = E.ID) E ON E.Emp' +
        'loyeeID = HS.FKOccupierID'
      'WHERE (E.LastName LIKE @NAME'
      #9'OR E.FirstName LIKE @NAME'
      
        #9'OR E.FullName LIKE @NAME) AND E.EmployeeStatus IN ('#39'Active'#39','#39'Le' +
        'ave'#39','#39'New'#39')'
      'ORDER BY E.FirstName ,E.LastName'
      '')
    Left = 64
    Top = 153
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Cor'
      end>
  end
end
