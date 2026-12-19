unit ufrmPODetail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB, Vcl.ExtCtrls,
  PCTCollapseAll, Vcl.ComCtrls, PCTExpandAll, Vcl.ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGridExportLink, System.IOUtils, Winapi.ShellAPI,
  ComObj, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPODetail = class(TForm)
    dsPODetail: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnExpandAll: TPCTExpandAll;
    btnCollapseAll: TPCTCollapseAll;
    pnlProductLine: TJvCaptionPanel;
    grdPODetail: TcxGrid;
    tvPODetail: TcxGridDBTableView;
    tvPODetailJobID: TcxGridDBColumn;
    tvPODetailPO_NUM: TcxGridDBColumn;
    tvPODetailJobNumPart: TcxGridDBColumn;
    tvPODetailDate_Issued: TcxGridDBColumn;
    tvPODetailShippedDate: TcxGridDBColumn;
    tvPODetailInstallCompleted: TcxGridDBColumn;
    tvPODetailCostDate: TcxGridDBColumn;
    tvPODetailAccruedPeriodShipped: TcxGridDBColumn;
    tvPODetailAccruedPeriodInstalled: TcxGridDBColumn;
    tvPODetailPOType: TcxGridDBColumn;
    tvPODetailAmount: TcxGridDBColumn;
    tvPODetailWOID: TcxGridDBColumn;
    tvPODetailWOPO: TcxGridDBColumn;
    lvPODetail: TcxGridLevel;
    btmExportToExcel: TToolButton;
    ToolButton2: TToolButton;
    SaveDialog1: TSaveDialog;
    qryPODetail: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btmExportToExcelClick(Sender: TObject);
  private
    FJobID: Integer;
    FProductLineID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmPODetail: TfrmPODetail;

implementation

{$R *.dfm}

uses udmPDSPLReport, ugasBinder;

{ TfrmPODetail }

procedure TfrmPODetail.FormShow(Sender: TObject);
begin
  if FProductLineID = 1 then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.CaptionColor := gasBinder.styCabinets.Color;
  end
  else
  if FProductLineID = 2 then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FProductLineID = 3 then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FProductLineID = 4 then
  begin
    pnlProductLine.Caption := 'Flooring';
    pnlProductLine.CaptionColor := gasBinder.styFlooring.Color;
  end
  else
  if FProductLineID = 5 then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FProductLineID = 6 then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FProductLineID = 7 then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FProductLineID = 8 then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FProductLineID = 9 then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.CaptionColor := gasBinder.styDesign.Color;
  end;

  qryPODetail.Close;
  qryPODetail.ParamByName('JobID').AsInteger := FJobID;
  qryPODetail.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryPODetail.Open;
  btnExpandAll.Click;
end;

procedure TfrmPODetail.btmExportToExcelClick(Sender: TObject);
var
  ExcelApp, Workbook: OleVariant;
begin
  Screen.Cursor := crHourGlass;
  var TempFolder := TPath.GetTempPath;
  var FileName := ChangeFileExt(TPath.GetRandomFileName,'.xls');
  var FullPath := TPath.Combine(TempFolder, FileName);
  ExportGridToExcel(FullPath, grdPODetail, False, True, True, 'xls');
  try
    ExcelApp := CreateOleObject('Excel.Application');
    Workbook := ExcelApp.Workbooks.Open(FullPath);
    ExcelApp.Visible := True;
     Workbook := Unassigned;
   except
    on E: Exception do
      Writeln('Failed to open Excel file: ' + E.Message);
  end;
end;

end.
