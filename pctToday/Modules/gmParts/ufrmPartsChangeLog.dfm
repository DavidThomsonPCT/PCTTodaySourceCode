inherited frmPartsChangeLog: TfrmPartsChangeLog
  Left = 2104
  Top = 53
  Caption = 'Parts Change Log'
  ClientHeight = 595
  ClientWidth = 1223
  ExplicitLeft = -123
  ExplicitWidth = 1241
  ExplicitHeight = 635
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 576
    Width = 1223
    ExplicitTop = 576
    ExplicitWidth = 1223
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 0
    Width = 1223
    Height = 576
    Align = alClient
    TabOrder = 1
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1221
      Height = 574
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsPartsChangeLog
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmParts.styOddRow
        Styles.Header = dmParts.styBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 35
        end
        object tvPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 44
        end
        object tvDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvConstructionTypeID: TcxGridDBColumn
          Caption = 'Construction Type ID'
          DataBinding.FieldName = 'ConstructionTypeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 89
        end
        object tvConstructionType: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'ConstructionType'
          Width = 88
        end
        object tvPartTypeID: TcxGridDBColumn
          Caption = 'Part Type ID'
          DataBinding.FieldName = 'PartTypeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvPartType: TcxGridDBColumn
          Caption = 'Part Type'
          DataBinding.FieldName = 'PartType'
          Width = 88
        end
        object tvDisplaySequence: TcxGridDBColumn
          Caption = 'Display Sequence'
          DataBinding.FieldName = 'DisplaySequence'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvChangeType: TcxGridDBColumn
          Caption = 'Change Type'
          DataBinding.FieldName = 'ChangeType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeDate: TcxGridDBColumn
          Caption = 'Change Date'
          DataBinding.FieldName = 'ChangeDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvUserID: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
        object tvFinishesID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishesID'
        end
        object tvCalculated: TcxGridDBColumn
          DataBinding.FieldName = 'Calculated'
        end
        object tvMaxValue: TcxGridDBColumn
          Caption = 'Max Value'
          DataBinding.FieldName = 'MaxValue'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lv: TcxGridLevel
        GridView = tv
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
  object qryPartsChangeLog: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CL.*'#13#10#9',P.Description AS Part'#13#10#9',PT.Description AS Par' +
      'tType'#13#10#9',CT.Description AS ConstructionType '#13#10'FROM  tChangeLog_m' +
      'fgPart CL'#13#10#9'LEFT OUTER JOIN _MfgPart P ON P.PartID = CL.PartID'#13#10 +
      #9'LEFT OUTER JOIN _MfgPartType PT ON PT.PartTypeID = CL.PartTypeI' +
      'D'#13#10#9'LEFT OUTER JOIN _MfgConstructionType CT ON CT.ConstructionTy' +
      'peID = CL.ConstructionTypeID'#13#10'ORDER BY CL.ID DESC'
    Parameters = <>
    Left = 264
    Top = 88
  end
  object dsPartsChangeLog: TDataSource
    DataSet = qryPartsChangeLog
    Left = 296
    Top = 88
  end
end
