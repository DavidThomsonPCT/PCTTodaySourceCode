object frmJobApplianceBrands: TfrmJobApplianceBrands
  Left = 0
  Top = 0
  Caption = 'Job Appliance Brands'
  ClientHeight = 790
  ClientWidth = 548
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 548
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 544
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSalesEngineering.imgList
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
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 548
    Height = 56
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 544
    object Label1: TLabel
      Left = 8
      Top = 27
      Width = 25
      Height = 13
      Caption = 'Job#'
    end
    object Label2: TLabel
      Left = 121
      Top = 27
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Name: TLabel
      Left = 235
      Top = 27
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 39
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 61
    end
    object edtPart: TcxDBTextEdit
      Left = 147
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 49
    end
    object edtJobName: TcxDBTextEdit
      Left = 268
      Top = 23
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 260
    end
  end
  object pnlBrandPurchase: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 548
    Height = 637
    Align = alClient
    Buttons = []
    Caption = 'Brand Purchase'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 520
    object Label3: TLabel
      Left = 9
      Top = 32
      Width = 116
      Height = 13
      Caption = 'Job Requires Appliances'
    end
    object Label4: TLabel
      Left = 215
      Top = 32
      Width = 77
      Height = 13
      Caption = 'Completed Date'
    end
    object Label5: TLabel
      Left = 393
      Top = 32
      Width = 50
      Height = 13
      Caption = 'Logged By'
    end
    object Label6: TLabel
      Left = 420
      Top = 53
      Width = 23
      Height = 13
      Caption = 'Date'
    end
    object Label8: TLabel
      Left = 137
      Top = 60
      Width = 101
      Height = 14
      Caption = 'Brands Purchase'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 303
      Top = 60
      Width = 42
      Height = 14
      Caption = 'Brands'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 103
      Top = 75
      Width = 321
      Height = 4
    end
    object cxDBImageComboBox1: TcxDBImageComboBox
      Left = 141
      Top = 28
      DataBinding.DataField = 'RequiresAppliances'
      DataBinding.DataSource = dsJobApp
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
        end
        item
        end>
      TabOrder = 0
      Width = 55
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 298
      Top = 28
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsJobApp
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 75
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 449
      Top = 50
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsJobApp
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 449
      Top = 28
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsJobApp
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 75
    end
  end
  object pnlApplianceProvider: TJvCaptionPanel
    Left = 0
    Top = 97
    Width = 548
    Height = 56
    Align = alTop
    Buttons = []
    Caption = 'Appliance Provider'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 544
    object Label7: TLabel
      Left = 21
      Top = 27
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object edtApplianceProviderID: TcxDBLookupComboBox
      Left = 54
      Top = 26
      DataBinding.DataField = 'ApplianceProviderID'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAppCompetitors
      TabOrder = 0
      Width = 145
    end
  end
  object datJobInfo: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.ApplianceProviderID'#13#10'FROM P' +
      'CJobData JD'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3881360000c
      end>
    Left = 304
    Top = 344
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 304
    Top = 392
  end
  object alDB: TActionList
    Images = dmSalesEngineering.imgList
    OnUpdate = alDBUpdate
    Left = 304
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datJobApp: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datJobAppNewRecord
    CommandText = 'SELECT *'#13#10'FROM JobAppliance'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 394992
      end>
    Left = 184
    Top = 400
  end
  object dsJobApp: TDataSource
    DataSet = datJobApp
    Left = 184
    Top = 440
  end
  object qryAppliances: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Appliances'#13#10'ORDER BY SortSequence'
    Parameters = <>
    Left = 192
    Top = 280
  end
  object qryJobBrands: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    OnNewRecord = datJobAppNewRecord
    CommandText = 'SELECT *'#13#10'FROM JobApplianceBrands'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 394992
      end>
    Left = 64
    Top = 280
  end
  object dsJobBrands: TDataSource
    DataSet = qryJobBrands
    Left = 64
    Top = 328
  end
  object updJobApplianceBrands: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @APPLIANCEID INT = :Applian' +
      'ceID'#13#10'DECLARE'#9'@BRANDID INT = :BrandID'#13#10#13#10'DECLARE @FOUND INT'#13#10#13#10'I' +
      'F @BRANDID = -1'#13#10'BEGIN'#13#10#9'DELETE FROM JobApplianceBrands WHERE Jo' +
      'bID = @JOBID AND ApplianceID = @APPLIANCEID'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9 +
      'SELECT @FOUND = COUNT(ID) FROM JobApplianceBrands WHERE JobID = ' +
      '@JOBID AND ApplianceID = @APPLIANCEID'#13#10#9'IF @FOUND <> 0'#13#10#9'BEGIN'#13#10 +
      #9#9'UPDATE JobApplianceBrands SET BrandID = @BRANDID WHERE JobID =' +
      ' @JOBID AND ApplianceID = @APPLIANCEID'#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'I' +
      'NSERT INTO JobApplianceBrands VALUES (@JOBID, @APPLIANCEID, @BRA' +
      'NDID)'#13#10#9'END'#13#10'END'
    Connection = dmSalesEngineering.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ApplianceID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BrandID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 184
    Top = 338
  end
  object qryAppCompetitors: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',CompanyName'#13#10#9',ProductLine'#13#10'FROM Competitors.dbo' +
      '.Competitors'#13#10'WHERE ProductLine = '#39'Appliance'#39#13#10'ORDER BY CompanyN' +
      'ame'
    Parameters = <>
    Left = 392
    Top = 433
  end
  object dsAppCompetitors: TDataSource
    DataSet = qryAppCompetitors
    Left = 392
    Top = 489
  end
end
