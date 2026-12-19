unit ufrmEditsJobSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxLabel,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  cxDBData, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.Menus, Vcl.StdCtrls, cxButtons, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmEditsJobSearch = class(TForm)
    pnlSearch: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    pnlResults: TJvCaptionPanel;
    edtJobNum: TcxTextEdit;
    cxLabel2: TcxLabel;
    edtJobName: TcxTextEdit;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    cbBuilder: TcxLookupComboBox;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtProjectName: TcxTextEdit;
    cxLabel5: TcxLabel;
    edtLotNumber: TcxTextEdit;
    qryJobs: TFDQuery;
    dsJobs: TDataSource;
    tvResults: TcxGridDBTableView;
    lvResults: TcxGridLevel;
    grdResults: TcxGrid;
    tvResultsJobID: TcxGridDBColumn;
    tvResultsJobNum: TcxGridDBColumn;
    tvResultsPart: TcxGridDBColumn;
    tvResultsJob_Name: TcxGridDBColumn;
    tvResultsLot_Num: TcxGridDBColumn;
    tvResultsBuilder: TcxGridDBColumn;
    tvResultsProjectName: TcxGridDBColumn;
    tvResultsStage: TcxGridDBColumn;
    tvResultsMasterCabinetFile: TcxGridDBColumn;
    tvResultsPCONumber: TcxGridDBColumn;
    btnFind: TcxButton;
    tvResultsMasterCabinetFileID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvResultsDblClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure tvResultsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FJobID: integer;
    FMasterCabinetFileID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property MasterCabinetFileID: integer read FMasterCabinetFileID write FMasterCabinetFileID;
  end;

var
  frmEditsJobSearch: TfrmEditsJobSearch;

implementation

{$R *.dfm}

uses udmMasterCabinetFileEdits;

procedure TfrmEditsJobSearch.btnFindClick(Sender: TObject);
begin
  qryJobs.Close;
  qryJobs.ParamByName('JobNum').AsString := edtJobNum.Text;
  qryJobs.ParamByName('JobName').AsString := edtJobName.Text;
  qryJobs.ParamByName('Builder').AsString := cbBuilder.Text;
  qryJobs.ParamByName('ProjectName').AsString := edtProjectName.Text;
  qryJobs.ParamByName('LotNumber').AsString := edtLotNumber.Text;
  qryJobs.Open();
  if qryJobs.RecordCount = 0 then

end;

procedure TfrmEditsJobSearch.FormShow(Sender: TObject);
begin
  qryJobs.Close;

  qryBuilders.Close;
  qryBuilders.Open();
end;

procedure TfrmEditsJobSearch.tvResultsDblClick(Sender: TObject);
var
  iRecordID : integer;
begin
  if tvResults.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvResults.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvResults.DataController.GetValue(iRecordID, tvResultsJobID.Index)),0);
  FMasterCabinetFileID := StrToIntDef(VarToStr(tvResults.DataController.GetValue(iRecordID, tvResultsMasterCabinetFileID.Index)),0);
  Close;
end;

procedure TfrmEditsJobSearch.tvResultsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
