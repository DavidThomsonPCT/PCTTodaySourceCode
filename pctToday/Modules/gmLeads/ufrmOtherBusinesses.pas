unit ufrmOtherBusinesses;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit,
  cxDBEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB,
  cxButtonEdit;

type
  TfrmOtherBusinesses = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdOther: TcxGrid;
    tvOther: TcxGridDBTableView;
    lvOther: TcxGridLevel;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    qryLinked: TADODataSet;
    dsLinked: TDataSource;
    tvOtherID: TcxGridDBColumn;
    tvOtherName: TcxGridDBColumn;
    tvOtherOwner: TcxGridDBColumn;
    tvOtherStreet_Number: TcxGridDBColumn;
    tvOtherStreet_Name: TcxGridDBColumn;
    tvOtherCity: TcxGridDBColumn;
    tvOtherState: TcxGridDBColumn;
    tvOtherZip: TcxGridDBColumn;
    tvOtherPhone: TcxGridDBColumn;
    tvOtherAcctStatus: TcxGridDBColumn;
    tvOtherSales_Person: TcxGridDBColumn;
    tvOtherAccountManagerID: TcxGridDBColumn;
    tvOtherLicenseNumber: TcxGridDBColumn;
    Button1: TButton;
    cmdAddLink: TADOCommand;
    tvOtherUnlink: TcxGridDBColumn;
    cmdUnLink: TADOCommand;
    procedure tvOtherCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure tvOtherUnlinkPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvOtherEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FContractorID: integer;
    procedure SetContractorID(const Value: integer);
    procedure GetData;
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmOtherBusinesses: TfrmOtherBusinesses;

implementation

{$R *.dfm}

uses udmLeads, ufrmContractorList;

procedure TfrmOtherBusinesses.Button1Click(Sender: TObject);
var
  frmContractorList : TfrmContractorList;
  iLinkedID: integer;
begin
  frmContractorList := TfrmContractorList.Create(Self);
  try
    frmContractorList.ShowModal;
    iLinkedID := frmContractorList.ContractorID;
  finally
    frmContractorList.Release;
  end;
  if iLinkedID <> 0 then
  begin
    cmdAddLink.Parameters.ParamByName('ContractorID').Value := FContractorID;
    cmdAddLink.Parameters.ParamByName('LinkedID').Value := iLinkedID;
    cmdAddLink.Execute;
    GetData;
  end;
end;

procedure TfrmOtherBusinesses.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmOtherBusinesses.GetData;
begin
  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractor.Open;

  qryLinked.Close;
  qryLinked.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryLinked.Open;
end;

procedure TfrmOtherBusinesses.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmOtherBusinesses.tvOtherCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOtherBusinesses.tvOtherEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvOtherUnlink then AAllow := True;
end;

procedure TfrmOtherBusinesses.tvOtherUnlinkPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : integer;
  iLinkedID: integer;
begin
  iRecordID := tvOther.Controller.SelectedRecords[0].RecordIndex;
  iLinkedID := StrToIntDef(VarToStr(tvOther.DataController.GetValue(iRecordID, tvOtherID.Index)),0);

  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdUnLink.Parameters.ParamByName('ContractorID').Value := FContractorID;
    cmdUnLink.Parameters.ParamByName('LinkedID').Value := iLinkedID;
    cmdUnLink.Execute;
    GetData;
  end;
end;

end.
