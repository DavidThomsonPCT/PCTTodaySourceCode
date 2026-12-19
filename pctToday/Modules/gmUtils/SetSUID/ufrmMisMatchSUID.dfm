object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Mismatching SUIDs'
  ClientHeight = 668
  ClientWidth = 1144
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1144
    Height = 668
    Align = alClient
    Caption = 'Panel1'
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 16
    ExplicitWidth = 969
    ExplicitHeight = 465
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1142
      Height = 666
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 16
      ExplicitWidth = 921
      ExplicitHeight = 425
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsMisMatchSUID
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCurrentAppID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = dmSUID.styEven
        Styles.Header = dmSUID.styBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvCurrentAppID: TcxGridDBColumn
          Caption = 'Current AppID'
          DataBinding.FieldName = 'CurrentAppID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPreviousAppID: TcxGridDBColumn
          Caption = 'Previous AppID'
          DataBinding.FieldName = 'PreviousAppID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvCurrentFormID: TcxGridDBColumn
          Caption = 'Current FormID'
          DataBinding.FieldName = 'CurrentFormID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPreviousFormID: TcxGridDBColumn
          Caption = 'Previous FormID'
          DataBinding.FieldName = 'PreviousFormID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvComponentName: TcxGridDBColumn
          Caption = 'Component Name'
          DataBinding.FieldName = 'ComponentName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvUserID: TcxGridDBColumn
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvCurrentSUID: TcxGridDBColumn
          Caption = 'Current SUID'
          DataBinding.FieldName = 'CurrentSUID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPreviousSUID: TcxGridDBColumn
          Caption = 'Previous SUID'
          DataBinding.FieldName = 'PreviousSUID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object qryMisMatchSUID: TFDQuery
    Active = True
    Connection = dmSUID.congasBinder
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' CS.ID'
      #9',CS.AppID AS CurrentAppID'
      #9',CP.AppID AS PreviousAppID'
      #9',CS.FormID AS CurrentFormID'
      #9',CP.FormID AS PreviousFormID'
      #9',CS.ComponentName'
      #9',CS.SUID AS CurrentSUID'
      #9',CP.SUID AS PreviousSUID'
      #9',CS.UserID'
      'FROM gasComponentSUID CS'
      
        #9'LEFT OUTER JOIN gasComponentSUIDPrevious CP ON CP.ComponentName' +
        ' = CS.ComponentName AND CP.UserID = CS.UserID  '
      
        #9#9'AND LEFT(CP.FormID, CHARINDEX('#39'-'#39',CP.FormID)-1) = LEFT(CS.Form' +
        'ID, CHARINDEX('#39'-'#39',CS.FormID)-1)'
      
        #9#9'AND LEFT(CP.AppID, CHARINDEX('#39'-'#39',CP.AppID)-1) = LEFT(CS.AppID,' +
        ' CHARINDEX('#39'-'#39',CS.AppID)-1)'
      #9#9'--AND CP.AppID = CS.AppID AND CP.FormID = CS.FormID'
      'WHERE CS.SUID <> CP.SUID'
      'ORDER BY '
      #9' CS.AppID DESC'
      #9',CS.FormID DESC'
      #9',CS.ComponentName')
    Left = 120
    Top = 112
  end
  object dsMisMatchSUID: TDataSource
    DataSet = qryMisMatchSUID
    Left = 120
    Top = 176
  end
end
