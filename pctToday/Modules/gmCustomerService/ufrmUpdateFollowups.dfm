object frmUpdateFollowups: TfrmUpdateFollowups
  Left = 1097
  Top = 473
  Caption = 'Update Workorder Follow-up Information:'
  ClientHeight = 351
  ClientWidth = 837
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 837
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorder.imgList
    TabOrder = 1
    ExplicitWidth = 604
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnUpdate: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnUpdate'
      ImageIndex = 11
      OnClick = btnUpdateClick
    end
    object ToolButton4: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object grdFollowUps: TcxGrid
    Left = 0
    Top = 39
    Width = 837
    Height = 312
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 604
    object tvFollowUps: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvFollowUpsEditing
      DataController.DataSource = dsWorkOrder
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFollowUpsjobnum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmWorkorder.styOdd
      object tvFollowUpsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFollowUpsjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFollowUpspart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvFollowUpsCheckbox: TcxGridDBColumn
        Caption = 'Update?'
        DataBinding.FieldName = 'UpdateFollowups'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ImmediatePost = True
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFollowUpswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFollowUpsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 110
      end
      object tvFollowUpsClass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 55
      end
      object tvFollowUpswoNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'woNextFollowupDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFollowUpswodescription: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wodescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 356
      end
    end
    object lvFollowUps: TcxGridLevel
      GridView = tvFollowUps
    end
  end
  object qryCurrentNext: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP(1) * '#13#10'FROM ChangeLog_Workorder '#13#10'WHERE wonum = :WONu' +
      'm'#13#10'ORDER BY LogInDate DESC'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 256
    Top = 150
  end
  object datWorkOrder: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',jobnum'#13#10#9',part'#13#10#9',UpdateFollowups'#13#10#9',wonum'#13#10#9',wo' +
      'NextFollowupDate'#13#10#9',wodescription'#13#10#9',woclass'#13#10#9',Stage'#13#10'FROM Work' +
      'order '#13#10'WHERE JobNum = :JobNum '#13#10'AND Stage <> '#39'6 - Completed'#39' '#13#10 +
      'AND woCancel IS NULL '
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 80
    Top = 198
  end
  object dsWorkOrder: TDataSource
    DataSet = cdsWorkOrder
    Left = 158
    Top = 246
  end
  object dspWorkOrder: TDataSetProvider
    DataSet = datWorkOrder
    Left = 80
    Top = 248
  end
  object cdsWorkOrder: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspWorkOrder'
    Left = 160
    Top = 200
  end
  object insChangeLog: TADOCommand
    CommandText = 
      'DECLARE'#9'@JOBID VARCHAR(50) = :JobID,   '#13#10#9#9'@LOGINDATE DATETIME =' +
      ' :LoginDate,   '#13#10#9#9'@LOGGEDINBY VARCHAR(50) = :LoginBy,   '#13#10#9#9'@CO' +
      'NTACT VARCHAR(50) = :Contact,   '#13#10#9#9'@COMMENT VARCHAR(500) = :Com' +
      'ment,   '#13#10#9#9'@NEWWORKORDERDATE DATETIME = :WODate,   '#13#10#9#9'@WONUM V' +
      'ARCHAR(50) = :WONum,   '#13#10#9#9'@WOID VARCHAR(50) = :WOID,   '#13#10#9#9'@ACT' +
      'IONTAKEN VARCHAR(50) = :ActionTaken'#13#10#13#10'INSERT into ChangeLog_Wor' +
      'korder '#13#10#9#9'(JobID,   '#13#10#9#9'LogInDate,   '#13#10#9#9'LoggedInBy,   '#13#10#9#9'Cont' +
      'act,   '#13#10#9#9'Comment,   '#13#10#9#9'NewWorkorderDate,   '#13#10#9#9'wonum,   '#13#10#9#9'w' +
      'oid,   '#13#10#9#9'ActionTaken )  '#13#10#9'VALUES '#9#9#13#10#9#9'(@JOBID,   '#13#10#9#9'@LOGIND' +
      'ATE,   '#13#10#9#9'@LOGGEDINBY,   '#13#10#9#9'@CONTACT,   '#13#10#9#9'@COMMENT,   '#13#10#9#9'@N' +
      'EWWORKORDERDATE,   '#13#10#9#9'@WONUM,   '#13#10#9#9'@WOID,   '#13#10#9#9'@ACTIONTAKEN) ' +
      ' '#13#10
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'LoginDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'LoginBy'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Contact'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Comment'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'WODate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'WONum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'WOID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ActionTaken'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 480
    Top = 160
  end
end
