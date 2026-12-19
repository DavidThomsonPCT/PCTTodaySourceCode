unit ufrmSelectContractAmendment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxLabel, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmSelectContractAmendment = class(TForm)
    pnlSelection: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    tvAmendments: TcxGridDBTableView;
    lvAmendments: TcxGridLevel;
    grdAmendments: TcxGrid;
    datChangeLog: TADODataSet;
    qryAmendments: TADODataSet;
    dsChangeLog: TDataSource;
    dsAmendments: TDataSource;
    tvAmendmentsID: TcxGridDBColumn;
    tvAmendmentsProjectID: TcxGridDBColumn;
    tvAmendmentsCode: TcxGridDBColumn;
    tvAmendmentsComments: TcxGridDBColumn;
    tvAmendmentsLoggedBy: TcxGridDBColumn;
    tvAmendmentsLoggedDate: TcxGridDBColumn;
    edtCode: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    datChangeLogID: TAutoIncField;
    datChangeLogContractAmendmentID: TIntegerField;
    datChangeLogJobID: TIntegerField;
    datChangeLogProjectID: TIntegerField;
    datChangeLogLoggedBy: TStringField;
    datChangeLogLoggedDate: TDateTimeField;
    datChangeLogCode: TStringField;
    procedure tvAmendmentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure tvAmendmentsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FUserID: string;
    FJobID: integer;
    FContractAmendmentID: integer;
    FFormReadOnly: boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property JobID: integer read FJobID write FJobID;
    property ContractAmendmentID: integer read FContractAmendmentID write FContractAmendmentID;
    property UserID: string read FUserID write FUserID;
    property FormReadOnly: boolean read FFormReadOnly write FFormReadOnly;
  end;

var
  frmSelectContractAmendment: TfrmSelectContractAmendment;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmSelectContractAmendment.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSelectContractAmendment.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if not(datChangeLog.FieldByName('ContractAmendmentID').IsNull) then
  begin
    FContractAmendmentID := datChangeLog.FieldByName('ContractAmendmentID').AsInteger;
//    if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
    datChangeLog.Cancel;
  end;
end;

procedure TfrmSelectContractAmendment.FormShow(Sender: TObject);
begin
  qryAmendments.Close;
  qryAmendments.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryAmendments.Open;

  pnlSelection.Visible := not(FormReadOnly);
end;

procedure TfrmSelectContractAmendment.tvAmendmentsCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: integer;
  sID: string;
begin
  if (tvAmendments.Controller.SelectedRecordCount < 1) or (FFormReadOnly) then exit;

  iRecordID := tvAmendments.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvAmendments.DataController.GetValue(iRecordID, tvAmendmentsID.Index));
  datChangeLog.Open;
  datChangeLog.Insert;
  datChangeLog.FieldByName('ContractAmendmentID').AsInteger := StrToIntDef(sID,0);
end;

procedure TfrmSelectContractAmendment.tvAmendmentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
