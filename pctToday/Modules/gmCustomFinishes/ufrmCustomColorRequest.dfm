object frmCustomColorRequest: TfrmCustomColorRequest
  Left = 0
  Top = 0
  Caption = 'Custom Color Request'
  ClientHeight = 194
  ClientWidth = 448
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 448
    Height = 194
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 65
      Top = 24
      Caption = 'Request Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 138
    end
    object cbRequestType: TcxComboBox
      Left = 144
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'New Finish/Material'
        'Predeveloped Color')
      Properties.OnChange = cbRequestTypePropertiesChange
      TabOrder = 1
      OnExit = cbRequestTypePropertiesChange
      Width = 160
    end
    object cxLabel2: TcxLabel
      Left = 50
      Top = 85
      Caption = 'Custom Color #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 138
    end
    object cxLabel3: TcxLabel
      Left = 106
      Top = 114
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 138
    end
    object cbCustomColors: TcxLookupComboBox
      Left = 144
      Top = 84
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'CustomColor'
      Properties.ListColumns = <
        item
          FieldName = 'CustomColor'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCustomColors
      Properties.OnChange = cbCustomColorsPropertiesChange
      TabOrder = 5
      OnExit = cbCustomColorsPropertiesChange
      Width = 160
    end
    object btnOK: TcxButton
      Left = 144
      Top = 149
      Width = 160
      Height = 25
      Action = acOK
      TabOrder = 8
    end
    object cbJobNumPart: TcxLookupComboBox
      Left = 144
      Top = 113
      Hint = 'Sold Jobs Only'
      Enabled = False
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'JobNumPart'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsJobNumPart
      Properties.OnChange = cbJobNumPartPropertiesChange
      ShowHint = True
      TabOrder = 7
      OnExit = cbJobNumPartPropertiesChange
      Width = 160
    end
    object cbFinishCategory: TcxComboBox
      Left = 144
      Top = 52
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Paint'
        'Stain'
        'Custom Material')
      TabOrder = 3
      Width = 160
    end
    object cxLabel4: TcxLabel
      Left = 64
      Top = 53
      Caption = 'Material Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 138
    end
  end
  object qryCustomColors: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PCT_CC_Num AS CustomColor'
      'FROM CC_Main'
      'WHERE PCT_CC_Num IS NOT NULL'
      'ORDER BY PCT_CC_Num')
    Left = 344
    Top = 64
  end
  object dsCustomColors: TDataSource
    DataSet = qryCustomColors
    Left = 376
    Top = 64
  end
  object qryJobInfo: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Approved_Sales'
      'FROM PCJobData JD'
      'WHERE JD.ID = :JobID')
    Left = 344
    Top = 32
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 376
    Top = 32
  end
  object qryJobNumPart: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID, JD.JobNum, JD.Part, JD.Approved_Sales'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      'FROM PCJobData JD'
      'WHERE JD.Approved_Sales IS NOT NULL'
      
        'ORDER BY CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCH' +
        'AR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END')
    Left = 344
    Top = 96
  end
  object dsJobNumPart: TDataSource
    DataSet = qryJobNumPart
    Left = 376
    Top = 96
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 24
    Top = 40
    object acOK: TAction
      Caption = 'OK'
      OnExecute = acOKExecute
    end
  end
  object qryNextCC: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SERIES VARCHAR(2) = :Series'
      ''
      'SET @SERIES = @SERIES+'#39'%'#39
      ''
      'SELECT TOP 1 PCT_CC_Num + 1 AS  NextCCNumber'
      'FROM CC_Main '
      'WHERE PCT_CC_Num LIKE @SERIES'
      'ORDER BY PCT_CC_Num DESC')
    Left = 24
    Top = 96
    ParamData = <
      item
        Name = 'SERIES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
