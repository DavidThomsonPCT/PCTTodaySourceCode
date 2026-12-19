unit ufrmPartsCheckList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, dxSkinsCore, DB, ADODB, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, StdCtrls, ExtCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxImageComboBox, Excel2000, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  ComCtrls, PCTPrintPreview, PCTExpandAll, ToolWin, dxPSContainerLnk,
  cxCurrencyEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTPrint, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations;

type
  TfrmPartsCheckList = class(TForm)
    pnlTop: TPanel;
    Label1: TLabel;
    qryConstructionType: TADODataSet;
    dsConstructionType: TDataSource;
    cbConstructionType: TcxImageComboBox;
    qrySections: TADODataSet;
    StringField17: TStringField;
    StringField18: TStringField;
    FloatField6: TFloatField;
    dsSections: TDataSource;
    prtPartsCheckList: TdxComponentPrinter;
    dsJobData: TDataSource;
    qryJobData: TADODataSet;
    prtPartsCheckListlinkAllSections: TdxGridReportLink;
    Label2: TLabel;
    edtJobID: TEdit;
    tbPrint: TToolBar;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    pnlPrintMessage: TPanel;
    pnlGrid: TPanel;
    grdSections: TcxGrid;
    tvSections: TcxGridDBTableView;
    tvSectionsPartType: TcxGridDBColumn;
    tvSectionsPart: TcxGridDBColumn;
    tvSectionsQuantity: TcxGridDBColumn;
    lvSections: TcxGridLevel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    dsSection2A: TDataSource;
    qrySectionFinishes: TADOQuery;
    prtPartsCheckListlinkFinishesHorz: TdxGridReportLink;
    Button1: TButton;
    qrySectionsComments: TMemoField;
    tvSectionsComments: TcxGridDBColumn;
    qrySectionsColumns: TStringField;
    tvSectionsColumns: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cbConstructionTypePropertiesCloseUp(Sender: TObject);
    procedure prtPartsCheckListStartGenerateReport(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure edtJobIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    FConstructionTypeID: integer;
    FNoForm: boolean;
    FJobID: Integer;
    FPartTypeID: integer;
    procedure OpenSections(const aConstructionTypeID: integer); overload;
    procedure OpenSections(const aConstructionTypeID, aPartTypeID: integer); overload;
    procedure ResizeGridColumns();
    procedure SetConstructionTypeID(const Value: integer);
    procedure SetJobID(const Value: Integer);
    procedure SetNoForm(const Value: boolean);
    procedure GetJobInformation(const aJobID:integer);
    procedure SetPartTypeID(const Value: integer);
  public
    { Public declarations }
    property JobID : Integer read FJobID write SetJobID;
    property ConstructionTypeID : integer read FConstructionTypeID write SetConstructionTypeID;
    property PartTypeID : integer read FPartTypeID write SetPartTypeID;
    property NoForm : boolean read FNoForm write SetNoForm;

  end;

var
  frmPartsCheckList: TfrmPartsCheckList;

implementation

uses udmPartsQtyDataEntry;

{$R *.dfm}

procedure TfrmPartsCheckList.Button1Click(Sender: TObject);
begin
  prtPartsCheckList.CurrentLink := prtPartsCheckListlinkAllSections;
  prtPartsCheckList.Preview(True, nil);
  prtPartsCheckList.CurrentLink := prtPartsCheckListlinkFinishesHorz;
  prtPartsCheckList.Preview(True, nil);
end;

procedure TfrmPartsCheckList.cbConstructionTypePropertiesCloseUp(
  Sender: TObject);
begin
  OpenSections(cbConstructionType.Properties.Items[cbConstructionType.ItemIndex].Value);
end;

procedure TfrmPartsCheckList.prtPartsCheckListStartGenerateReport(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  if qryJobData.Active then
  begin
    AReportLink.PrinterPage.PageHeader.LeftTitle.Clear;
    AReportLink.PrinterPage.PageHeader.LeftTitle.Append
      ('  Job Num: '+qryJobData.FieldByName('JobNum').AsString+'   Part: '+qryJobData.FieldByName('Part').AsString+'');
  end;
end;

procedure TfrmPartsCheckList.ResizeGridColumns();
var
  I: Integer;
  colWidth: real;
begin
  tv.ClearItems;
  tv.DataController.CreateAllItems();
  tvSections.DataController.Groups.FullExpand;

  tv.Columns[0].Width := 300;

  colWidth := 700 / tv.ColumnCount - 1;

  for I := 1 to tv.ColumnCount - 1 do
  begin
    tv.Columns[i].Width := Round(colWidth);
    tv.Columns[i].HeaderAlignmentHorz := taCenter;
    tv.Columns[i].HeaderAlignmentVert := vaCenter;
  end;
end;

procedure TfrmPartsCheckList.edtJobIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtJobID.Text) > 0) then
  begin
    GetJobInformation(StrToIntDef(edtJobID.Text,-1));
  end;
end;

procedure TfrmPartsCheckList.FormCreate(Sender: TObject);
begin
  FJobID := 392912;
  FNoForm := false;
  FConstructionTypeID := 2;
  FPartTypeID := 5;
end;

procedure TfrmPartsCheckList.FormShow(Sender: TObject);
begin
  if FNoForm then
  begin
    pnlTop.Visible := False;
    pnlGrid.Visible := False;
    frmPartsCheckList.Height := 100;
    frmPartsCheckList.Width := 200;
    frmPartsCheckList.BorderIcons := [biSystemMenu];
    GetJobInformation(FJobID);
    PostMessage(Handle, WM_CLOSE,0 ,0);
  end
  else
  begin
    qryConstructionType.Close;
    qryConstructionType.Open;
    while not qryConstructionType.eof do
    begin
      with cbConstructionType.Properties.Items.Add do
      begin
        Value :=  qryConstructionType.FieldByName('ConstructionTypeID').AsString;
        Description :=  qryConstructionType.FieldByName('Description').AsString;
      end;
      qryConstructionType.Next;
    end;
  end;
end;

procedure TfrmPartsCheckList.OpenSections(const aConstructionTypeID: integer);
var
  SQL: String;
begin
  qrySections.Close;
  SQL :=
  'SELECT '+
	'  PartType '+
  '	,Part '+
	' ,DisplaySequence '+
  '	,Comments '+
	' ,PartTypeID '+
	' ,CASE '+
	'	WHEN PartTypeID = 6 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 14 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 15 AND 26 THEN ''Right'' '+
	'		WHEN DisplaySequence BETWEEN 26 AND 99 THEN ''Stock'' '+
	'	END '+
	'	WHEN PartTypeID = 5 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 08 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 09 AND 17 THEN ''Right'' '+
	'	END '+
	'	WHEN PartTypeID = 4 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 14 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 15 AND 26 THEN ''Right'' '+
	'	END '+
	' ELSE ''Left'' '+
  ' END AS [Columns] '+  'FROM _vMfgConstructionParts '+
  'WHERE ConstructionTypeID = '+ IntToStr(aConstructionTypeID)+
	'  AND Active = 1 '+
  '	 AND Calculated = 0 '+
	'  AND NOT(PartTypeID in (7,8)) '+
  'ORDER BY PartType, DisplaySequence, Part ';

  qrySections.CommandText := SQL;
  qrySections.Open;

  qrySectionFinishes.Close;
  qrySectionFinishes.Parameters.ParamByName('ConstructionTypeID').Value := aConstructionTypeID;
  qrySectionFinishes.Open;
end;

procedure TfrmPartsCheckList.SetConstructionTypeID(const Value: integer);
begin
  FConstructionTypeID := Value;
end;

procedure TfrmPartsCheckList.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmPartsCheckList.SetNoForm(const Value: boolean);
begin
  FNoForm := Value;
end;

procedure TfrmPartsCheckList.SetPartTypeID(const Value: integer);
begin
  FPartTypeID := Value;
end;

procedure TfrmPartsCheckList.GetJobInformation(const aJobID:integer);
begin
  qryJobData.Close;
  qryJobData.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobData.Open;
  if qryJobData.RecordCount > 0 then
  begin
    //Framed
    FConstructionTypeID := 1;
    //Euro
    if Pos('FRAMELESS', UpperCase(qryJobData.FieldbyName('Construction_Type').AsString)) > 0 then
      FConstructionTypeID := 2
    else
    //Closet New
    if Pos('CLOSET NEW', UpperCase(qryJobData.FieldbyName('Construction_Type').AsString)) > 0 then
      FConstructionTypeID := 5
    else
    //Closet
    if Pos('CLOSET', UpperCase(qryJobData.FieldbyName('Construction_Type').AsString)) > 0 then
      FConstructionTypeID := 3
    else
    //Design Project
    if Pos('DESIGN PROJECT', UpperCase(qryJobData.FieldbyName('Construction_Type').AsString)) > 0 then
      FConstructionTypeID := 4;

    if FPartTypeID > 0 then
      OpenSections(FConstructionTypeID, FPartTypeID)
    else
      OpenSections(FConstructionTypeID);

    ResizeGridColumns();

    if FNoForm then
    begin
      if (qrySections.RecordCount > 0) then
      begin
        if (FPartTypeID = -1) or not(FPartTypeID = 8) then
        begin
          prtPartsCheckList.CurrentLink := prtPartsCheckListlinkAllSections;
          prtPartsCheckList.Preview(True, nil);
        end;
      end;

      if (qrySectionFinishes.RecordCount) > 0 then
      begin
        if (FPartTypeID = -1) or (FPartTypeID = 8) then
        begin
          prtPartsCheckList.CurrentLink := prtPartsCheckListlinkFinishesHorz;
          prtPartsCheckList.Preview(True, nil);
        end;
      end;

    end;
  end;
end;

procedure TfrmPartsCheckList.OpenSections(const aConstructionTypeID,
  aPartTypeID: integer);
var
  SQL: String;
begin
  qrySections.Close;
  SQL :=
  'SELECT '+
	'  PartType '+
  '	,Part '+
	' ,DisplaySequence '+
  '	,Comments '+
	' ,PartTypeID '+
	' ,CASE '+
	'	WHEN PartTypeID = 6 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 14 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 15 AND 26 THEN ''Right'' '+
	'		WHEN DisplaySequence BETWEEN 26 AND 99 THEN ''Stock'' '+
	'	END '+
	'	WHEN PartTypeID = 5 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 08 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 09 AND 17 THEN ''Right'' '+
	'	END '+
	'	WHEN PartTypeID = 4 THEN '+
	'	CASE '+
	'		WHEN DisplaySequence BETWEEN 00 AND 14 THEN ''Left'' '+
	'		WHEN DisplaySequence BETWEEN 15 AND 26 THEN ''Right'' '+
	'	END '+
	' ELSE ''Left'' '+
	' END AS [Columns] '+
  'FROM _vMfgConstructionParts '+
  'WHERE ConstructionTypeID = '+ IntToStr(aConstructionTypeID)+
	'  AND Active = 1 '+
  '	 AND Calculated = 0 '+
	'  AND NOT(PartTypeID in (7,8)) '+
  '	 AND PartTypeID = '+IntToStr(aPartTypeID)+' '+
  'ORDER BY PartType, DisplaySequence, Part ';

  qrySections.CommandText := SQL;
  qrySections.Open;

  qrySectionFinishes.Close;
  qrySectionFinishes.Parameters.ParamByName('ConstructionTypeID').Value := aConstructionTypeID;
  qrySectionFinishes.Open;
end;

end.
