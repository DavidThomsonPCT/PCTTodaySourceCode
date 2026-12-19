object frmMaintenance: TfrmMaintenance
  Left = 0
  Top = 0
  Caption = 'All Projects, Tasks, Comments, Releases'
  ClientHeight = 877
  ClientWidth = 1465
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 225
    Width = 1465
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 266
    ExplicitWidth = 611
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 540
    Width = 1465
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 439
    ExplicitWidth = 438
  end
  object Splitter3: TSplitter
    Left = 0
    Top = 721
    Width = 1465
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 587
    ExplicitWidth = 290
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1465
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1461
  end
  object pnlProjects: TPanel
    Left = 0
    Top = 41
    Width = 1465
    Height = 184
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1461
    object grdProjects: TcxGrid
      Left = 1
      Top = 1
      Width = 1463
      Height = 182
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1459
      object tvProjects: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProjects
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
      end
      object lvProjects: TcxGridLevel
        GridView = tvProjects
      end
    end
  end
  object pnlTasks: TPanel
    Left = 0
    Top = 228
    Width = 1465
    Height = 312
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1461
    object grdTasks: TcxGrid
      Left = 1
      Top = 1
      Width = 1463
      Height = 310
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1459
      object tvTasks: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsTasks
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object pnlReleases: TPanel
    Left = 0
    Top = 543
    Width = 1465
    Height = 178
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1461
    object grdReleases: TcxGrid
      Left = 1
      Top = 1
      Width = 1463
      Height = 176
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1459
      object tvReleases: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsReleases
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
      end
      object lvReleases: TcxGridLevel
        GridView = tvReleases
      end
    end
  end
  object pnlComments: TPanel
    Left = 0
    Top = 724
    Width = 1465
    Height = 153
    Align = alClient
    TabOrder = 4
    ExplicitWidth = 1461
    ExplicitHeight = 152
    object grdComments: TcxGrid
      Left = 1
      Top = 1
      Width = 1463
      Height = 151
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1459
      ExplicitHeight = 150
      object tvComments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsComments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
      end
      object lvComments: TcxGridLevel
        GridView = tvComments
      end
    end
  end
  object conITAssets: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=IT Assets;Data Source=PCT-SQLPROD;Use P' +
      'rocedure for Prepare=1;Auto Translate=True;Packet Size=4096;Work' +
      'station ID=5040-53CFXG2;Use Encryption for Data=False;Tag with c' +
      'olumn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 96
    Top = 104
  end
  object datProjects: TADODataSet
    Connection = conITAssets
    CursorType = ctStatic
    CommandText = 'SELECT * FROM Project'
    Parameters = <>
    Left = 152
    Top = 160
  end
  object datTasks: TADODataSet
    Connection = conITAssets
    CursorType = ctStatic
    CommandText = 'SELECT * FROM Task'
    DataSource = dsProjects
    IndexFieldNames = 'ProjectID'
    MasterFields = 'ProjectID'
    Parameters = <>
    Left = 152
    Top = 329
  end
  object datReleases: TADODataSet
    Connection = conITAssets
    CursorType = ctStatic
    CommandText = 'SELECT * FROM AppRelease'
    DataSource = dsTasks
    IndexFieldNames = 'TaskID'
    MasterFields = 'TaskID'
    Parameters = <>
    Left = 136
    Top = 539
  end
  object datComments: TADODataSet
    Connection = conITAssets
    CursorType = ctStatic
    CommandText = 'SELECT * FROM TaskComments'
    DataSource = dsTasks
    IndexFieldNames = 'TaskID'
    MasterFields = 'TaskID'
    Parameters = <>
    Left = 120
    Top = 741
  end
  object dsProjects: TDataSource
    DataSet = datProjects
    Left = 240
    Top = 161
  end
  object dsTasks: TDataSource
    DataSet = datTasks
    Left = 240
    Top = 329
  end
  object dsReleases: TDataSource
    DataSet = datReleases
    Left = 224
    Top = 539
  end
  object dsComments: TDataSource
    DataSet = datComments
    Left = 208
    Top = 741
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 672
    Top = 89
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
end
