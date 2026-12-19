unit ufrmMTOLabels;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls, Vcl.ExtCtrls,
  Data.DB, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxBarCode, dxDBBarCode, cxLabel,
  cxDBLabel, frxClass, frxDBSet, frxBarcode, Datasnap.DBClient,
  Datasnap.Provider, Vcl.Grids, Vcl.DBGrids, dxmdaset, Vcl.Menus,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, Vcl.ToolWin,
  dxScrollbarAnnotations, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, frCoreClasses, Data.Win.ADODB;

type
  TfrmMTOLabels = class(TForm)
    pnlTop: TPanel;
    Panel2: TPanel;
    dsMTOOrders: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvExpected_Date: TcxGridDBColumn;
    tvPONum: TcxGridDBColumn;
    tvID: TcxGridDBColumn;
    tvMTO_ID: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvPartDescription: TcxGridDBColumn;
    tvPartNum: TcxGridDBColumn;
    tvQty: TcxGridDBColumn;
    frxMTOLabels: TfrxReport;
    frxDBMTOOrders: TfrxDBDataset;
    frxBarCodeObject1: TfrxBarCodeObject;
    tvJobNumPart: TcxGridDBColumn;
    tvLabelQty: TcxGridDBColumn;
    mLabels: TdxMemData;
    PopupMenu1: TPopupMenu;
    SetLabelQtyto11: TMenuItem;
    SetLabelQtytoQty1: TMenuItem;
    SetLabelQtyto01: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    dsmLabels: TDataSource;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    btnPrintBarCodes: TToolButton;
    ButtonImageList: TImageList;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvOrder_Date: TcxGridDBColumn;
    tvLabelsPrinted: TcxGridDBColumn;
    pnlDateRange: TPanel;
    Label1: TLabel;
    deOrderDateFrom: TcxDateEdit;
    Label2: TLabel;
    deOrderDateTo: TcxDateEdit;
    tvwoNum: TcxGridDBColumn;
    tvRoom_Cabinets: TcxGridDBColumn;
    frxDBMTOPO: TfrxDBDataset;
    frxMTOPO: TfrxReport;
    cbPrintBarcode: TCheckBox;
    cbPrintPO: TCheckBox;
    mPOPrint: TdxMemData;
    mPOPrintPONum: TStringField;
    mPOPrintPrint: TBooleanField;
    datMTOOrders: TFDQuery;
    datMTOLabelsPrinted: TFDCommand;
    datMTOOrdersExpected_Date: TSQLTimeStampField;
    datMTOOrdersPONum: TWideStringField;
    datMTOOrdersID: TFMTBCDField;
    datMTOOrdersMTO_ID: TWideStringField;
    datMTOOrdersOrder_Date: TSQLTimeStampField;
    datMTOOrdersJobID: TWideStringField;
    datMTOOrderswoNum: TWideStringField;
    datMTOOrdersAttention: TWideStringField;
    datMTOOrdersWOComment: TWideStringField;
    datMTOOrdersprtWONum: TWideStringField;
    datMTOOrdersJobNum: TFloatField;
    datMTOOrdersPart: TWideStringField;
    datMTOOrdersJobNumPart: TWideStringField;
    datMTOOrdersPartDescription: TWideStringField;
    datMTOOrdersPartNum: TWideStringField;
    datMTOOrdersQty: TFloatField;
    datMTOOrdersRoom_Cabinets: TStringField;
    datMTOOrdersLabelsPrinted: TIntegerField;
    datMTOOrdersQtyOf: TStringField;
    datMTOOrdersDepartment: TStringField;
    datMTOOrdersUOM: TWideStringField;
    datMTOOrdersVendorName: TWideStringField;
    datMTOOrdersAcct_Notes: TWideStringField;
    datMTOOrdersVendorNo: TStringField;
    datMTOOrdersVendorAddress: TMemoField;
    datMTOOrdersTermsCodeDesc: TStringField;
    datMTOOrdersListPrice: TCurrencyField;
    datMTOOrdersAmount: TFloatField;
    datMTOOrdersGLAccount: TWideMemoField;
    datMTOOrdersPOPrice: TCurrencyField;
    datMTOOrdersSalesTax: TCurrencyField;
    datMTOOrdersExtPrice: TFloatField;
    datMTOOrdersFreightPrice: TCurrencyField;
    datMTOOrdersMTO_Notes: TWideStringField;
    datMTOOrdersPONotes: TMemoField;
    datMTOOrdersAttentionNotes: TMemoField;
    datMTOOrdersLabelQty: TIntegerField;
    datMTOOrdersMfg_Start: TSQLTimeStampField;
    procedure FormShow(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure SetLabelQtyto11Click(Sender: TObject);
    procedure SetLabelQtytoQty1Click(Sender: TObject);
    procedure SetLabelQtyto01Click(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure btnPrintBarCodesClick(Sender: TObject);
    procedure DateChange(Sender: TObject);
    procedure frxMTOPOBeforePrint(Sender: TfrxReportComponent);
  private
    FMTOID: Integer;
    { Private declarations }
    procedure SetLabelQtyToOne;
    procedure SetLabelQtyToQty;
    procedure SetLabelQtyToZero;
    procedure CreateLabelTable;
    procedure CreateLabelRecords;
    procedure CreatePORecords;
    procedure GetMTOOrders(const aDateFrom, aDateTo: TDateTime); overload;
    procedure GetMTOOrders(const aMTOID: integer); overload;
    procedure SetMTOID(const Value: Integer);
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write SetMTOID;
  end;

var
  frmMTOLabels: TfrmMTOLabels;

implementation

{$R *.dfm}

uses udmMTO, ufrmMTOPrintPO;

const

  {$region 'SQL with ID Parameter'}
  SQLwithID =
    'DECLARE @MTOID	INT '+
    'SET @MTOID	= :MTOID '+
		'SELECT '+
		'	 MO.Expected_Date '+
		'	,MO.PONum '+
		'	,MO.ID '+
		'	,MO.MTO_ID '+
		'	,MO.Order_Date '+
		'	,M.JobID '+
		'	,M.woNum '+
		'	,M.Attention '+
		'	,M.WOComment '+
		'	,CASE WHEN LEN(woNum) = 0 THEN '''' ELSE ''WO#:''+M.wonum END AS prtWONum '+
		'	,JD.JobNum '+
		'	,JD.Part '+
		'	,JD.Mfg_Start '+
		'	,CASE WHEN LEN(JD.Part) > 0 THEN CAST(JD.JobNum AS VARCHAR(10))+ ''-''+JD.Part ELSE CAST(JD.JobNum AS VARCHAR(10)) END AS JobNumPart '+
		'	,LEFT(MO.PartDescription, 66) AS PartDescription '+
		'	,MO.PartNum '+
		'	,MO.Qty '+
		'	,CASE WHEN LEN(Room_Cabinets) > 0 THEN ''[''+Room_Cabinets+'']'' ELSE NULL END AS Room_Cabinets '+
		'	,LP.LabelsPrinted '+
		'	,''1/1'' AS QtyOf '+
		'	,MO.Department '+
		'	,MO.UOM '+
		'	,MO.Dist AS VendorName '+
	  ' ,MO.Acct_Notes '+
		'	,SV.VendorNo '+
		'	,dbo.fnCompressAddress(SV.AddressLine1,SV.AddressLine2,SV.AddressLine3, SV.City+'', ''+ SV.State+'' ''+ SV.ZipCode) AS VendorAddress '+
		'	,ST.TermsCodeDesc '+
		'	,ISNULL(OP1.ListPrice, OP2.ListPrice) AS ListPrice '+
		'	,CASE WHEN ISNUMERIC(ISNULL(OP1.ListPrice, OP2.ListPrice)) = 1 THEN (ISNULL(OP1.ListPrice, OP2.ListPrice) * MO.Qty) END AS Amount '+
		'	,(SELECT ISNULL(GLAccount,'''')+'' '' FROM MTO_PO MPO WHERE MPO.PONum = MO.PONum GROUP BY ISNULL(GLAccount,'''') FOR XML PATH('''')) AS GLAccount '+
		'	,PO.FreightPrice '+
	  ' ,MO.POPrice '+
	  ' ,MO.SalesTax '+
	  ' ,(MO.POPrice * MO.Qty) AS ExtPrice '+
    ' ,M.MTO_Notes '+
  	' ,(SELECT ISNULL(PONotes,'''')+'', '' FROM MTO_Orders TC WHERE TC.MTO_ID = MO.MTO_ID AND LEN(PONotes) > 0 GROUP BY ISNULL(PONotes,'''') FOR XML PATH(''''), TYPE).value(''(./text())[1]'',''varchar(max)'') AS PONotes '+
	  ' ,(SELECT ISNULL(AttentionNotes,'''')+'', '' FROM MTO_Orders TC WHERE TC.MTO_ID = MO.MTO_ID AND LEN(AttentionNotes) > 0 GROUP BY ISNULL(AttentionNotes,'''') FOR XML PATH(''''), TYPE).value(''(./text())[1]'',''varchar(max)'') AS AttentionNotes '+
		'FROM MTO_Orders MO '+
		'	INNER JOIN MTO M ON M.ID = MO.MTO_ID '+
		'	INNER JOIN (SELECT ID, JobNum, Part, Mfg_Start FROM PCJobData) JD ON JD.ID = M.JobID '+
		'	LEFT OUTER JOIN MTO_LabelsPrinted LP ON LP.MTOOrderID = MO.ID '+
		'	LEFT OUTER JOIN _MTO_Sage_Vendor SV ON SV.VendorName = MO.Dist '+
		'	LEFT OUTER JOIN _MTO_Sage_TermsCode ST ON ST.TermsCode = SV.TermsCode '+
    '	LEFT OUTER JOIN (SELECT TOP 1 VendorPartNum, ListPrice FROM vOptionsPricing WHERE LEN(VendorPartNum) > 0) OP1 ON OP1.VendorPartNum = MO.PartNum '+
    '	LEFT OUTER JOIN (SELECT TOP 1 VendorDescription, ListPrice FROM vOptionsPricing WHERE LEN(VendorDescription) > 0) OP2 ON OP2.VendorDescription = MO.PartDescription '+
  	' LEFT OUTER JOIN MTO_PO PO ON PO.PONum = MO.PONum '+
    'WHERE MO.MTO_ID = @MTOID '+
    '	AND MO.Parts_CancelledDate IS NULL ' +
    'ORDER BY MO.PONum, MO.ID';
  {$endregion}

  {$region 'SQL with Date Parameter'}
  SQLwithDate =
    'DECLARE @DATEFROM	DATETIME '+
    'DECLARE @DATETO		DATETIME '+
    'SET @DATEFROM	= :DateFrom '+
    'SET @DATETO	= :DateTo '+
		'SELECT '+
		'	 MO.Expected_Date '+
		'	,MO.PONum '+
		'	,MO.ID '+
		'	,MO.MTO_ID '+
		'	,MO.Order_Date '+
		'	,M.JobID '+
		'	,M.woNum '+
		'	,M.Attention '+
		'	,M.WOComment '+
		'	,CASE WHEN LEN(woNum) = 0 THEN '''' ELSE ''WO#:''+M.wonum END AS prtWONum '+
		'	,JD.JobNum '+
		'	,JD.Part '+
		'	,JD.Mfg_Start '+
		'	,CASE WHEN LEN(JD.Part) > 0 THEN CAST(JD.JobNum AS VARCHAR(10))+ ''-''+JD.Part ELSE CAST(JD.JobNum AS VARCHAR(10)) END AS JobNumPart '+
		'	,LEFT(MO.PartDescription, 66) AS PartDescription '+
		'	,MO.PartNum '+
		'	,MO.Qty '+
		'	,CASE WHEN LEN(Room_Cabinets) > 0 THEN ''[''+Room_Cabinets+'']'' ELSE NULL END AS Room_Cabinets '+
		'	,LP.LabelsPrinted '+
		'	,''1/1'' AS QtyOf '+
		'	,MO.Department '+
		'	,MO.UOM '+
		'	,MO.Dist AS VendorName '+
	  ' ,MO.Acct_Notes '+
		'	,SV.VendorNo '+
		'	,dbo.fnCompressAddress(SV.AddressLine1,SV.AddressLine2,SV.AddressLine3, SV.City+'', ''+ SV.State+'' ''+ SV.ZipCode) AS VendorAddress '+
		'	,ST.TermsCodeDesc '+
		'	,ISNULL(OP1.ListPrice, OP2.ListPrice) AS ListPrice '+
		'	,CASE WHEN ISNUMERIC(ISNULL(OP1.ListPrice, OP2.ListPrice)) = 1 THEN (ISNULL(OP1.ListPrice, OP2.ListPrice) * MO.Qty) END AS Amount '+
		'	,(SELECT ISNULL(GLAccount,'''')+'' '' FROM MTO_PO MPO WHERE MPO.PONum = MO.PONum GROUP BY ISNULL(GLAccount,'''') FOR XML PATH('''')) AS GLAccount '+
		'	,PO.FreightPrice '+
	  ' ,MO.POPrice '+
	  ' ,MO.SalesTax '+
	  ' ,(MO.POPrice * MO.Qty) AS ExtPrice '+
    ' ,M.MTO_Notes '+
  	' ,(SELECT ISNULL(PONotes,'''')+'', '' FROM MTO_Orders TC WHERE TC.MTO_ID = MO.MTO_ID AND LEN(PONotes) > 0 GROUP BY ISNULL(PONotes,'''') FOR XML PATH(''''), TYPE).value(''(./text())[1]'',''varchar(max)'') AS PONotes '+
	  ' ,(SELECT ISNULL(AttentionNotes,'''')+'', '' FROM MTO_Orders TC WHERE TC.MTO_ID = MO.MTO_ID AND LEN(AttentionNotes) > 0 GROUP BY ISNULL(AttentionNotes,'''') FOR XML PATH(''''), TYPE).value(''(./text())[1]'',''varchar(max)'') AS AttentionNotes '+
		'FROM MTO_Orders MO '+
		'	INNER JOIN MTO M ON M.ID = MO.MTO_ID '+
		'	INNER JOIN (SELECT ID, JobNum, Part, Mfg_Start FROM PCJobData) JD ON JD.ID = M.JobID '+
		'	LEFT OUTER JOIN MTO_LabelsPrinted LP ON LP.MTOOrderID = MO.ID '+
		'	LEFT OUTER JOIN _MTO_Sage_Vendor SV ON SV.VendorName = MO.Dist '+
		'	LEFT OUTER JOIN _MTO_Sage_TermsCode ST ON ST.TermsCode = SV.TermsCode '+
    '	LEFT OUTER JOIN (SELECT TOP 1 VendorPartNum, ListPrice FROM vOptionsPricing WHERE LEN(VendorPartNum) > 0) OP1 ON OP1.VendorPartNum = MO.PartNum '+
    '	LEFT OUTER JOIN (SELECT TOP 1 VendorDescription, ListPrice FROM vOptionsPricing WHERE LEN(VendorDescription) > 0) OP2 ON OP2.VendorDescription = MO.PartDescription '+
  	' LEFT OUTER JOIN MTO_PO PO ON PO.PONum = MO.PONum '+
    'WHERE CONVERT(VARCHAR(10),MO.Order_Date,120) BETWEEN CONVERT(VARCHAR(10),@DATEFROM,120) AND CONVERT(VARCHAR(10),@DATETO,120) '+
    '	AND MO.Parts_CancelledDate IS NULL ' +
    'ORDER BY MO.PONum, MO.ID';
  {$endregion}

procedure TfrmMTOLabels.acCancelExecute(Sender: TObject);
begin
  if datMTOOrders.State in [dsEdit, dsInsert] then datMTOOrders.Post;
  if datMTOOrders.ChangeCount > 0 then datMTOOrders.CancelUpdates;
end;

procedure TfrmMTOLabels.acSaveExecute(Sender: TObject);
begin
  if datMTOOrders.State in [dsEdit, dsInsert] then datMTOOrders.Post;
  if datMTOOrders.ChangeCount > 0 then datMTOOrders.ApplyUpdates(0);
end;

procedure TfrmMTOLabels.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if datMTOOrders.Active then
  begin
    acCancel.Enabled := ((datMTOOrders.ChangeCount > 0) or (datMTOOrders.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((datMTOOrders.ChangeCount > 0) or (datMTOOrders.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmMTOLabels.btnPrintBarCodesClick(Sender: TObject);
var
  sIn: String;
begin
  if datMTOOrders.State in [dsEdit, dsInsert] then datMTOOrders.Post;

  if cbPrintBarcode.Checked then
  begin
    CreateLabelRecords;
    frxDBMTOOrders.DataSource := dsmLabels;
    if frxMTOLabels.PrepareReport then frxMTOLabels.ShowPreparedReport;
  end;

  if cbPrintPO.Checked then
  begin
    CreatePORecords;
    mPOPrint.First;
    while not mPOPrint.eof do
    begin
      if mPOPrint.FieldByName('Print').AsString = 'True' then
        sIn := sIn + QuotedStr(mPOPrint.FieldByName('PONum').AsString)+',';
      mPOPrint.Next;
    end;

    if Length(sIn) > 0 then
    begin
      sIn := Copy(sIn,1,Length(sIn)-1);
      datMTOOrders.Filter := 'PONum IN ('+sIn+')';
      datMTOOrders.Filtered := True;

      if frxMTOPO.PrepareReport then frxMTOPO.ShowPreparedReport;
      datMTOOrders.Filter := '';
      datMTOOrders.Filtered := False;
    end;
  end;

  if FMTOID = 0 then
    GetMTOOrders(deOrderDateFrom.Date, deOrderDateTo.Date)
  else
    GetMTOOrders(FMTOID);
end;

procedure TfrmMTOLabels.CreateLabelRecords;
var
  J: Integer;
begin
  mLabels.Close;
  CreateLabelTable;
  mLabels.Open;

  datMTOOrders.DisableControls;
  datMTOOrders.First;
  while not datMTOOrders.eof do
  begin
    for J := 1 to datMTOOrders.FieldByName('LabelQty').AsInteger do
    begin
      mLabels.Insert;
      mLabels.FieldByName('ID').AsInteger := datMTOOrders.FieldByName('ID').AsInteger;
      mLabels.FieldByName('PONum').AsString := datMTOOrders.FieldByName('PONum').AsString;
//      mLabels.FieldByName('Expected_Date').AsDateTime := datMTOOrders.FieldByName('Expected_Date').AsDateTime;
      mLabels.FieldByName('Expected_Date').AsDateTime := datMTOOrders.FieldByName('Mfg_Start').AsDateTime;
      mLabels.FieldByName('Qty').AsInteger := datMTOOrders.FieldByName('Qty').AsInteger;
      mLabels.FieldByName('JobNumPart').AsString := datMTOOrders.FieldByName('JobNumPart').AsString;
      mLabels.FieldByName('PartNum').AsString := datMTOOrders.FieldByName('PartNum').AsString;
      mLabels.FieldByName('PartDescription').AsString := datMTOOrders.FieldByName('PartDescription').AsString;
      mLabels.FieldByName('prtWONum').AsString := datMTOOrders.FieldByName('prtWONum').AsString;
      mLabels.FieldByName('Room_Cabinets').AsString := datMTOOrders.FieldByName('Room_Cabinets').AsString;
      if mLabels.FieldByName('Qty').AsInteger = 1 then
        mLabels.FieldByName('QtyOf').AsString := ''
      else
        mLabels.FieldByName('QtyOf').AsString := IntToStr(J) + '/'+  IntToStr(datMTOOrders.FieldByName('Qty').AsInteger);
      mLabels.Post;

      //MTO_LabelsPrinted
      datMTOLabelsPrinted.ParamByName('ID').AsInteger :=  datMTOOrders.FieldByName('ID').AsInteger;
      datMTOLabelsPrinted.ParamByName('QTY').AsInteger :=  datMTOOrders.FieldByName('LabelQty').AsInteger;
      datMTOLabelsPrinted.ParamByName('DATE').AsDateTime :=  Now();
      datMTOLabelsPrinted.Execute;

    end;
    datMTOOrders.Next;
  end;
  mLabels.EnableControls;
  datMTOOrders.EnableControls;
  datMTOOrders.First;
end;

procedure TfrmMTOLabels.CreateLabelTable;
begin
  mLabels.Close;

  repeat
    mLabels.Fields[mLabels.FieldCount-1].Free;
  until (mLabels.FieldCount = 0);

  with mLabels do
  begin
    with FieldDefs do
    begin
      Clear;
      with AddFieldDef do
      begin
        Name:= 'ID';
        DataType := ftInteger;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'JobID';
        DataType := ftInteger;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'MTO_ID';
        DataType := ftInteger;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'PONum';
        DataType := ftString;
        Size :=  20;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'Expected_Date';
        DataType := ftDateTime;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'Order_Date';
        DataType := ftDateTime;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'Qty';
        DataType := ftInteger;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'LabelQty';
        DataType := ftInteger;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'QtyOf';
        DataType := ftString;
        Size := 50;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'JobNumPart';
        DataType := ftString;
        Size := 20;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'JobNum';
        DataType := ftString;
        Size := 20;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'Part';
        DataType := ftString;
        Size := 20;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'PartNum';
        DataType := ftString;
        Size := 150;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'PartDescription';
        DataType := ftString;
        Size := 150;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'prtWONum';
        DataType := ftString;
        Size := 30;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'WONum';
        DataType := ftString;
        Size := 30;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'Room_Cabinets';
        DataType := ftString;
        Size := 30;
        CreateField(mLabels);
      end;
      with AddFieldDef do
      begin
        Name:= 'LabelsPrinted';
        DataType := ftString;
        Size := 30;
        CreateField(mLabels);
      end;
    end;
  end;
end;
procedure TfrmMTOLabels.CreatePORecords;
var
  frmMTOPrintPO: TfrmMTOPrintPO;
begin
  mPOPrint.Close;
  CreateLabelTable;
  mPOPrint.Open;

  datMTOOrders.DisableControls;
  datMTOOrders.First;
  while not datMTOOrders.eof do
  begin
    if not(mPOPrint.Locate('PONum',datMTOOrders.FieldByName('PONum').AsString,[])) then
    begin
      mPOPrint.Insert;
      mPOPrint.FieldByName('PONum').AsString := datMTOOrders.FieldByName('PONum').AsString;
      mPOPrint.FieldByName('Print').AsBoolean := False;
      mPOPrint.Post;
    end;
    datMTOOrders.Next;
  end;

  frmMTOPrintPO := TfrmMTOPrintPO.Create(Self);
  try
    frmMTOPrintPO.Data := mPOPrint;
    frmMTOPrintPO.ShowModal;
  finally
    frmMTOPrintPO.Release;
  end;

  datMTOOrders.EnableControls;
  datMTOOrders.First;
end;

procedure TfrmMTOLabels.DateChange(Sender: TObject);
begin
  GetMTOOrders(deOrderDateFrom.Date, deOrderDateTo.Date);
  SetLabelQtyToOne;
end;

procedure TfrmMTOLabels.FormShow(Sender: TObject);
begin
  pnlDateRange.Visible := FMTOID = 0;
  if MTOID <> 0 then
  begin
    GetMTOOrders(FMTOID);
  end
  else
  begin
    CreateLabelTable;
    deOrderDateFrom.Date := (Date - 1); //Yesterday
    deOrderDateFrom.Properties.OnEditValueChanged := DateChange;
    deOrderDateTo.Properties.OnEditValueChanged := DateChange;
    deOrderDateTo.Date   := (Date - 1); //Yesterday
  end;
//  SetLabelQtyToOne;
end;

procedure TfrmMTOLabels.frxMTOPOBeforePrint(Sender: TfrxReportComponent);
begin
  if Sender is TfrxGroupFooter then
  begin
    if frxMTOPO.Engine.Freespace > 86.4 then
      frxMTOPO.Engine.CurY := frxMTOPO.Engine.PageHeight - 86.4;
  end;
end;

procedure TfrmMTOLabels.GetMTOOrders(const aMTOID: integer);
begin
  try
    Screen.Cursor := crSQLWait;
    datMTOOrders.DisableControls;
    datMTOOrders.Close;
    datMTOOrders.SQL.Clear;
    datMTOOrders.SQL.Add(SQLwithID);
    datMTOOrders.ParamByName('MTOID').AsInteger := aMTOID;
    datMTOOrders.Open;
  finally
    datMTOOrders.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOLabels.GetMTOOrders(const aDateFrom, aDateTo: TDateTime);
begin
  try
    Screen.Cursor := crSQLWait;
    datMTOOrders.DisableControls;
    datMTOOrders.Close;
    datMTOOrders.SQL.Clear;
    datMTOOrders.SQL.Add(SQLwithDate);
    datMTOOrders.ParamByName('DateFrom').AsDateTime := aDateFrom;
    datMTOOrders.ParamByName('DateTo').AsDateTime := aDateTo;
    datMTOOrders.Open;
  finally
    datMTOOrders.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOLabels.SetLabelQtyto01Click(Sender: TObject);
begin
  SetLabelQtyToZero;
end;

procedure TfrmMTOLabels.SetLabelQtyto11Click(Sender: TObject);
begin
  SetLabelQtyToOne;
end;

procedure TfrmMTOLabels.SetLabelQtyToOne;
begin
  datMTOOrders.First;
  datMTOOrders.DisableControls;
  Screen.Cursor := crHourGlass;
  try
    while not datMTOOrders.eof do
    begin
      datMTOOrders.Edit;
      datMTOOrders.FieldByName('LabelQty').AsInteger := 1;
      datMTOOrders.Post;
      datMTOOrders.Next;
    end;
  finally
    datMTOOrders.First;
    datMTOOrders.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOLabels.SetLabelQtyToQty;
begin
  datMTOOrders.First;
  datMTOOrders.DisableControls;
  Screen.Cursor := crHourGlass;
  try
    while not datMTOOrders.eof do
    begin
      datMTOOrders.Edit;
      datMTOOrders.FieldByName('LabelQty').AsInteger := datMTOOrders.FieldByName('Qty').AsInteger;
      datMTOOrders.Post;
      datMTOOrders.Next;
    end;
  finally
    datMTOOrders.First;
    datMTOOrders.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOLabels.SetLabelQtytoQty1Click(Sender: TObject);
begin
  SetLabelQtyToQty;
end;

procedure TfrmMTOLabels.SetLabelQtyToZero;
begin
  datMTOOrders.First;
  datMTOOrders.DisableControls;
  Screen.Cursor := crHourGlass;
  try
    while not datMTOOrders.eof do
    begin
      datMTOOrders.Edit;
      datMTOOrders.FieldByName('LabelQty').AsInteger := 0;
      datMTOOrders.Post;
      datMTOOrders.Next;
    end;
  finally
    datMTOOrders.First;
    datMTOOrders.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOLabels.SetMTOID(const Value: Integer);
begin
  FMTOID := Value;
end;

procedure TfrmMTOLabels.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvLabelQty) or (AItem = tvPartNum) or (AItem = tvPartDescription) then AAllow := True;
end;

end.
