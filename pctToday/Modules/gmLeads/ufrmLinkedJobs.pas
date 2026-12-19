unit ufrmLinkedJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxMemo,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, System.StrUtils;

type
  TfrmLinkedJobs = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    qryLinked: TADODataSet;
    dsLinked: TDataSource;
    grdLinked: TcxGrid;
    tvLinked: TcxGridDBTableView;
    tvLinkedJobID: TcxGridDBColumn;
    tvLinkedJobNum: TcxGridDBColumn;
    tvLinkedPart: TcxGridDBColumn;
    tvLinkedContractorID: TcxGridDBColumn;
    tvLinkedCustomerJobStatus: TcxGridDBColumn;
    tvLinkedDescription: TcxGridDBColumn;
    tvLinkedJob_Location: TcxGridDBColumn;
    tvLinkedStreet_Num: TcxGridDBColumn;
    tvLinkedStreet_Name: TcxGridDBColumn;
    tvLinkedContractor: TcxGridDBColumn;
    tvLinkedArchitectID: TcxGridDBColumn;
    tvLinkedDesigner: TcxGridDBColumn;
    tvLinkedArcitect: TcxGridDBColumn;
    tvLinkedDesignerID: TcxGridDBColumn;
    tvLinkedJob_Name: TcxGridDBColumn;
    tvLinkedSales_Initial: TcxGridDBColumn;
    tvLinkedLoginDate: TcxGridDBColumn;
    tvLinkedCabBidAmount: TcxGridDBColumn;
    tvLinkedCabBidLF: TcxGridDBColumn;
    tvLinkedCabinetJobStage: TcxGridDBColumn;
    lvLinked: TcxGridLevel;
    tvLinkedParentChild: TcxGridDBColumn;
    tvLinkedLoginBy: TcxGridDBColumn;
    tvLinkedCabBidDate: TcxGridDBColumn;
    tvLinkedLinkID: TcxGridDBColumn;
    tvLinkedLinkedBy: TcxGridDBColumn;
    tvLinkedLinkedDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvLinkedCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLinkedCabinetJobStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmLinkedJobs: TfrmLinkedJobs;

implementation

{$R *.dfm}

uses udmLeads, udmAccountManager;

procedure TfrmLinkedJobs.FormShow(Sender: TObject);
begin
  qryLinked.Close;
  qryLinked.Parameters.ParamByName('JobID').Value := FJobID;
  qryLinked.Open;
end;

procedure TfrmLinkedJobs.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmLinkedJobs.tvLinkedCabinetJobStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'03') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'04') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'05') or
        ContainsText(VarToStr(ARecord.Values[AItem.Index]),'06') or
         ContainsText(VarToStr(ARecord.Values[AItem.Index]),'07') or
          ContainsText(VarToStr(ARecord.Values[AItem.Index]),'08') then
    aStyle := dmLeads.styGreen;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'09') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'10') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'11') then
    aStyle := dmLeads.styRed;
end;

procedure TfrmLinkedJobs.tvLinkedCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  aStyle := dmLeads.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmLeads.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmLeads.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmLeads.styYellow;
end;

end.
