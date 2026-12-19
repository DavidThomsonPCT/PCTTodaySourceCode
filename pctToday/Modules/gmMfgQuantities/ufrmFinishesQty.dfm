object frmFinishesQty: TfrmFinishesQty
  Left = 2467
  Top = 554
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Finishes'
  ClientHeight = 378
  ClientWidth = 549
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 549
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 400
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmPartsQtyDataEntry.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPostTasks: TToolButton
        Left = 8
        Top = 0
        Action = acCancelParts
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object pnlFinishes: TPanel
    Left = 0
    Top = 41
    Width = 549
    Height = 62
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object Label39: TLabel
      Left = 19
      Top = 7
      Width = 59
      Height = 15
      Caption = 'Wood Type'
    end
    object Label40: TLabel
      Left = 190
      Top = 7
      Width = 58
      Height = 15
      Caption = 'Finish Type'
    end
    object Label41: TLabel
      Left = 361
      Top = 7
      Width = 63
      Height = 15
      Caption = 'Finish Color'
    end
    object cbFinishType: TcxComboBox
      Left = 190
      Top = 26
      Properties.OnValidate = cbFinishTypePropertiesValidate
      TabOrder = 1
      Text = '*** Select Finish Type ***'
      Width = 165
    end
    object cbWoodType: TcxComboBox
      Left = 19
      Top = 26
      TabOrder = 0
      Text = '*** Select Wood Type ***'
      Width = 165
    end
    object cbFinishColor: TcxComboBox
      Left = 361
      Top = 26
      Properties.OnEditValueChanged = cbFinishColorPropertiesEditValueChanged
      TabOrder = 2
      Text = '*** Select Finish Color ***'
      Width = 165
    end
  end
  object pnlPartsQty: TPanel
    Left = 0
    Top = 103
    Width = 549
    Height = 275
    Align = alClient
    ParentBackground = False
    TabOrder = 1
    object lbDelay: TLabel
      Left = 41
      Top = 245
      Width = 57
      Height = 15
      Caption = 'Delay Until'
    end
    object edtMfg_Delay: TcxDBDateEdit
      Left = 104
      Top = 242
      DataBinding.DataField = 'Mfg_Delay'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 0
      Width = 121
    end
  end
  object qryFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM _vMfgFinishes F'#13#10#9'INNER JOIN _MfgJobFinishes JF ' +
      'ON JF.FinishesID = F.FinishesID'#13#10'WHERE JF.JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 120
  end
  object dsFinishes: TDataSource
    DataSet = cdsFinishes
    Left = 296
    Top = 232
  end
  object qryWoodType: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgWoodType WHERE Active = 1'
    Parameters = <>
    Left = 216
    Top = 120
  end
  object qryFinishType: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgFinishType'
    Parameters = <>
    Left = 216
    Top = 152
  end
  object qryFinishColor: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgFinishColor'
    Parameters = <>
    Left = 216
    Top = 184
  end
  object cdsFinishes: TClientDataSet
    Aggregates = <>
    Filtered = True
    Params = <>
    ProviderName = 'dspFinishes'
    Left = 296
    Top = 191
  end
  object dspFinishes: TDataSetProvider
    DataSet = qryFinishes
    Left = 296
    Top = 155
  end
  object qryFinishParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONSTRUCTIONTYPEID INT = :' +
      'ConstructionTypeID'#13#10'DECLARE @FINISHTYPEID INT = :FinishTypeID'#13#10#13 +
      #10'SELECT FP.ConstructionTypeID'#13#10#9',FP.ConstructionType'#13#10#9',FP.PartI' +
      'D'#13#10#9',FP.Part'#13#10#9',FP.PartTypeID'#13#10#9',FP.PartType'#13#10#9',FP.Active'#13#10#9',FP.' +
      'DisplaySequence'#13#10#9',FP.MaxValue'#13#10#9',FP.FinishTypeID'#13#10#9',FP.FinishTy' +
      'pe'#13#10#9',FP.Calculated'#13#10#9',FP.PartCategoryID'#13#10#9',FP.Category'#13#10#9',FP.Is' +
      'PaintCan'#13#10'FROM _vMfgFinishParts FP'#13#10'WHERE ConstructionTypeID = @' +
      'CONSTRUCTIONTYPEID '#13#10#9'AND FinishTypeID = @FINISHTYPEID'#13#10#9'AND ISN' +
      'ULL(IsPaintCan,0) = 0'#13#10'UNION ALL'#13#10'SELECT FP.ConstructionTypeID'#13#10 +
      #9',FP.ConstructionType'#13#10#9',FORMAT(FP.PartID, '#39'000000'#39') + FORMAT(F.' +
      'FinishColorID, '#39'00000'#39') AS PartID'#13#10#9',FP.Part + '#39'-'#39'+ISNULL(F.Fini' +
      'shColor,'#39#39') AS Part'#13#10#9',FP.PartTypeID'#13#10#9',FP.PartType'#13#10#9',FP.Active' +
      #13#10#9',FP.DisplaySequence'#13#10#9',FP.MaxValue'#13#10#9',FP.FinishTypeID'#13#10#9',FP.F' +
      'inishType'#13#10#9',FP.Calculated'#13#10#9',FP.PartCategoryID'#13#10#9',FP.Category'#13#10 +
      #9',FP.IsPaintCan'#13#10'FROM _vMfgFinishParts FP'#13#10#9'INNER JOIN _MfgParts' +
      'Qty PQ ON PQ.PartID = FP.PartID AND PQ.JobID = @JOBID'#13#10#9'INNER JO' +
      'IN _vMfgFinishes F ON F.FinishesID = PQ.FinishesID'#13#10'WHERE ISNULL' +
      '(IsPaintCan,0) = 1'#13#10'ORDER BY DisplaySequence'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'FinishTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 124
  end
  object dsFinishParts: TDataSource
    DataSet = qryFinishParts
    Left = 64
    Top = 180
  end
  object alDB: TActionList
    Images = dmPartsQtyDataEntry.imgList
    OnUpdate = alDBUpdate
    Left = 336
    Top = 110
    object acPostParts: TAction
      Category = 'DBAction'
      Caption = 'Post Parts'
      Hint = 'Post Part Qtys'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acPostPartsExecute
    end
    object acCancelParts: TAction
      Category = 'DBAction'
      Caption = '&CancelParts'
      Hint = 'Cancel Parts Qtys'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelPartsExecute
    end
  end
  object qryPartCalc: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CommandText = 
      'SELECT TotalPartID, PartID'#13#10'FROM _MfgPartCalc'#13#10'WHERE TotalPartID' +
      ' = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 396
    Top = 128
  end
  object qryMasterPart: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT TotalPartID'#13#10'FROM _MfgPartCalc'#13#10'WHERE TotalPartI' +
      'D = :PartIDA'#13#10'UNION'#13#10'SELECT TotalPartID '#13#10'FROM _MfgPartCalc'#13#10'WHE' +
      'RE PartID = :PartIDB'
    Parameters = <
      item
        Name = 'PartIDA'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PartIDB'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 460
    Top = 152
  end
  object dsSearch1: TDataSource
    AutoEdit = False
    Left = 60
    Top = 230
  end
  object qrySearch1: TADOQuery
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 124
    Top = 230
  end
  object cmdFinishes: TADOCommand
    Connection = dmPartsQtyDataEntry.conMPCS
    Parameters = <>
    Left = 388
    Top = 223
  end
  object datJobInfo: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CommandText = 'SELECT ID, Mfg_Delay'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 336
    Top = 311
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 408
    Top = 311
  end
  object updPaintCans: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @JOBNUM INT'#13#10#13#10'SELECT @JOBN' +
      'UM = JobNum FROM PCJobData WHERE ID = @JOBID;'#13#10#13#10'WITH PaintCans ' +
      'AS ('#13#10'SELECT '#13#10#9'D.JobID'#13#10#9',D.PartID'#13#10#9',D.FinishesID'#13#10#9',D.Constru' +
      'ctionTypeID'#13#10#9',D.RealPartID'#13#10'FROM '#13#10#9'(SELECT PC.*'#13#10#9#9',ROW_NUMBER' +
      '() OVER(PARTITION BY PartID, FinishesID ORDER BY JobID) AS ID'#13#10#9 +
      'FROM '#13#10#9#9'(SELECT DISTINCT'#13#10#9#9#9'@JOBNUM AS JobNum'#13#10#9#9#9',PQ.JobID'#13#10#9 +
      #9#9',CASE WHEN CAN.PaintCanPartID IN (SELECT PartID FROM _MfgPart ' +
      'WHERE IsPaintCan = 1) THEN (SELECT TOP 1 PartID FROM _MfgPart WH' +
      'ERE IsPaintCan = 1 ) END AS PartID'#13#10#9#9#9',PQ.FinishesID'#13#10#9#9#9',CANPA' +
      'RTS.TotalPartQty'#13#10#9#9#9',CAN.ConstructionTypeID'#13#10#9#9#9',(SELECT PartID' +
      ' FROM _MfgPart WHERE IsPaintCan = 1 AND ConstructionTypeID = CAN' +
      '.ConstructionTypeID) AS RealPartID'#13#10#9#9'FROM _MfgPartsQty PQ'#13#10#9#9#9'I' +
      'NNER JOIN _vMfgFinishes F ON F.FinishesID = PQ.FinishesID'#13#10#9#9#9'IN' +
      'NER JOIN _MfgPart P ON P.PartID = PQ.PartID'#13#10#9#9#9'INNER JOIN (SELE' +
      'CT PartID AS PaintCanPartID, ConstructionTypeID FROM _MfgPart WH' +
      'ERE IsPaintCan = 1) CAN ON CAN.ConstructionTypeID = P.Constructi' +
      'onTypeID'#13#10#9#9#9'LEFT OUTER JOIN (SELECT * FROM _MfgPartsQty) CANPAR' +
      'TS ON CANPARTS.JobID = PQ.JobID AND CANPARTS.PartID = CAN.PaintC' +
      'anPartID AND CANPARTS.FinishesID = PQ.FinishesID'#13#10#9#9'WHERE PQ.Fin' +
      'ishesID IS NOT NULL'#13#10#9#9#9'AND F.FinishTypeID = 3'#13#10#9#9#9'AND PQ.JobID ' +
      'IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM)'#13#10#9#9') PC'#13#10#9')' +
      ' D'#13#10'WHERE D.ID = 1'#13#10#9#9')'#13#10'INSERT _MfgPartsQty (JobID, PartID, Fin' +
      'ishesID, TotalPartQty, Comments)'#13#10'SELECT PC.JobID, PC.RealPartID' +
      ', PC.FinishesID, 1 AS TotalPartQty, '#39'Paint Can'#39' AS Comments'#13#10'FRO' +
      'M PaintCans PC'#13#10#9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.JobID = P' +
      'C.JobID AND PQ.PartID = RealPartID AND PQ.FinishesID = PC.Finish' +
      'esID'#13#10'WHERE PQ.PartsQtyID IS NULL'
    Connection = dmPartsQtyDataEntry.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 200
    Top = 271
  end
end
