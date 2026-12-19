object frmLotStatusesDEF: TfrmLotStatusesDEF
  Left = 0
  Top = 0
  Caption = 'Lot Status'
  ClientHeight = 549
  ClientWidth = 685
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 685
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitWidth = 741
  end
  object pnlCategories: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 685
    Height = 507
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Lot Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 741
    object grdLotStatuses: TcxGrid
      Left = 1
      Top = 24
      Width = 677
      Height = 476
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 733
      object tvLotStatuses: TcxGridDBTableView
        OnDblClick = tvLotStatusesDblClick
        OnKeyDown = tvLotStatusesKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvLotStatusesCanFocusRecord
        OnEditing = tvLotStatusesEditing
        DataController.DataSource = dsLotStatuses
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Lot Status'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeTracking.styOdd
        OnColumnHeaderClick = tvLotStatusesColumnHeaderClick
        OnCustomDrawColumnHeader = tvLotStatusesCustomDrawColumnHeader
        object tvLotStatusesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLotStatusesLotStatus: TcxGridDBColumn
          Caption = 'Lot Status'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvLotStatusesDescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'LongDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLotStatusesLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvLotStatusesLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLotStatusesCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvLotStatusesCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvLotStatuses: TcxGridLevel
        GridView = tvLotStatuses
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 37
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 37
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmOptions.imgList
    OnUpdate = ActionManager1Update
    Left = 152
    Top = 144
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 37
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
  end
  object dsLotStatuses: TDataSource
    DataSet = datLotStatuses
    Left = 188
    Top = 306
  end
  object datLotStatuses: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterPost = datLotStatusesAfterPost
    CommandText = 
      'SELECT LS.ID'#13#10#9',LS.Description'#13#10#9',LS.LongDescription'#13#10#9',FL.SpecH' +
      'omeID'#13#10#9',FL.LoginDate'#13#10#9',FL.LoginBy'#13#10#9',FL.CancelledDate'#13#10#9',FL.Ca' +
      'ncelledBy'#13#10'FROM SpecHome LS'#13#10'LEFT OUTER JOIN ('#13#10'    SELECT *'#13#10'  ' +
      '  FROM ChangeLog_SpecHomeTable AS LF1'#13#10'    WHERE ('#13#10'            ' +
      'ID = ('#13#10'                SELECT MAX(ID) AS MaxID'#13#10'               ' +
      ' FROM ChangeLog_SpecHomeTable AS LF2'#13#10'                WHERE (LF2' +
      '.SpecHomeID = LF1.SpecHomeID)'#13#10'                GROUP BY SpecHome' +
      'ID'#13#10'                )'#13#10'            )'#13#10'    ) AS FL ON FL.SpecHome' +
      'ID = LS.ID'
    Parameters = <>
    Left = 48
    Top = 266
  end
  object insChangeLog: TADOCommand
    CommandText = 
      'DECLARE @SPECHOMEID INT = :SpecHomeID'#13#10'DECLARE @LOGINDATE DATETI' +
      'ME = :LoginDate'#13#10'DECLARE @LOGINBY VARCHAR(50) = :LoginBy'#13#10'DECLAR' +
      'E @DESCRIPTION VARCHAR(100) = :Description'#13#10'DECLARE @LONGDESCRIP' +
      'TION VARCHAR(500) = :LongDescription'#13#10#13#10'INSERT INTO ChangeLog_Sp' +
      'ecHomeTable (SpecHomeID, LoginDate, LoginBy, Description, LongDe' +
      'scription) '#13#10#9'VALUES (@SPECHOMEID, @LOGINDATE, @LOGINBY, @DESCRI' +
      'PTION, @LONGDESCRIPTION)'#13#10#13#10'UPDATE SpecHome SET Description = @D' +
      'ESCRIPTION, LongDescription = @LONGDESCRIPTION'#13#10'WHERE ID = @SPEC' +
      'HOMEID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'SpecHomeID'
        Size = -1
        Value = Null
      end
      item
        Name = 'LoginDate'
        Size = -1
        Value = Null
      end
      item
        Name = 'LoginBy'
        Size = -1
        Value = Null
      end
      item
        Name = 'Description'
        Size = -1
        Value = Null
      end
      item
        Name = 'LongDescription'
        Size = -1
        Value = Null
      end>
    Left = 192
    Top = 250
  end
end
